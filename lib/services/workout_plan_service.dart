import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fit_freak/models/workout_plan.dart';

/// Stores the current generated plan at users/{uid}/plan/current.
/// Regenerating overwrites this doc — there's only ever one active plan.
class WorkoutPlanService {
  WorkoutPlanService([this._firestore]);

  final FirebaseFirestore? _firestore;

  // Local in-memory store for fallback when firestore is not initialized.
  static final Map<String, WorkoutPlan> _localPlans = {};
  static final StreamController<Map<String, WorkoutPlan>> _localStreamController =
      StreamController<Map<String, WorkoutPlan>>.broadcast();

  DocumentReference<Map<String, dynamic>>? _planRef(String uid) {
    if (_firestore == null) return null;
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('plan')
        .doc('current');
  }

  Future<WorkoutPlan?> getPlan(String uid) async {
    final ref = _planRef(uid);
    if (ref == null) {
      return _localPlans[uid];
    }
    final snapshot = await ref.get();
    if (!snapshot.exists || snapshot.data() == null) return null;
    return WorkoutPlan.fromJson(snapshot.data()!);
  }

  Stream<WorkoutPlan?> watchPlan(String uid) {
    final ref = _planRef(uid);
    if (ref == null) {
      late StreamController<WorkoutPlan?> controller;
      StreamSubscription<Map<String, WorkoutPlan>>? subscription;

      controller = StreamController<WorkoutPlan?>(
        onListen: () {
          controller.add(_localPlans[uid]);
          subscription = _localStreamController.stream.listen((plans) {
            controller.add(plans[uid]);
          });
        },
        onCancel: () {
          subscription?.cancel();
        },
      );
      return controller.stream;
    }
    return ref.snapshots().map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) return null;
      return WorkoutPlan.fromJson(snapshot.data()!);
    });
  }

  Future<void> savePlan(String uid, WorkoutPlan plan) async {
    final ref = _planRef(uid);
    if (ref == null) {
      _localPlans[uid] = plan;
      _localStreamController.add(Map.of(_localPlans));
      return;
    }
    await ref.set(plan.toJson());
  }
}
