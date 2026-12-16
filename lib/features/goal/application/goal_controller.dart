import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../notification/application/notification_controller.dart';
import '../domain/goal_models.dart';

class GoalListState {
  const GoalListState({
    required this.goals,
    required this.filterStatus,
    this.justCompletedGoalTitle,
  });

  final List<Goal> goals;
  final GoalStatus? filterStatus;
  final String? justCompletedGoalTitle;

  List<Goal> get visibleGoals {
    if (filterStatus == null) {
      return goals.where((g) => g.status != GoalStatus.diarsipkan).toList();
    }
    return goals.where((g) => g.status == filterStatus).toList();
  }
}

class GoalController extends AsyncNotifier<GoalListState> {
  GoalStatus? _filterStatus = GoalStatus.aktif;

  @override
  Future<GoalListState> build() async => _load();

  Future<GoalListState> _load({String? justCompleted}) async {
    final repo = ref.read(goalRepositoryProvider);
    final userId = ref.read(activeUserIdProvider);
    final synced = await repo.syncTrackerSourcedGoals(
      userId: userId,
      now: DateTime.now(),
    );
    final notif = ref.read(notificationServiceProvider);
    for (final g in synced) {
      await notif.scheduleForGoal(g);
    }
    final all = await repo.getAll(userId: userId);
    return GoalListState(
      goals: all,
      filterStatus: _filterStatus,
      justCompletedGoalTitle: justCompleted,
    );
  }

  void setFilter(GoalStatus? status) {
    _filterStatus = status;
    final current = state.value;
    if (current != null) {
      state = AsyncData(
        GoalListState(goals: current.goals, filterStatus: status),
      );
    }
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_load);
  }

  Future<bool> saveGoal(Goal goal) async {
    final now = DateTime.now();
    final previous = await ref.read(goalRepositoryProvider).getById(goal.id);
    final evaluated = GoalProgressCalculator.evaluateStatus(goal, now: now);
    final prepared = goal.copyWith(
      status: evaluated,
      completedAt: evaluated == GoalStatus.tercapai
          ? (goal.completedAt ?? now)
          : null,
      clearCompletedAt: evaluated != GoalStatus.tercapai,
      updatedAt: now,
    );
    await ref.read(goalRepositoryProvider).save(prepared);
    await ref.read(notificationServiceProvider).scheduleForGoal(prepared);
    final newlyCompleted =
        evaluated == GoalStatus.tercapai &&
        previous?.status != GoalStatus.tercapai;
    state = await AsyncValue.guard(
      () => _load(justCompleted: newlyCompleted ? prepared.title : null),
    );
    return newlyCompleted;
  }

  Future<bool> updateNumericProgress(Goal goal, double newValue) async {
    return saveGoal(goal.copyWith(currentValue: newValue));
  }

  Future<bool> toggleMilestone(Goal goal, String milestoneId) async {
    final now = DateTime.now();
    final updatedMilestones = goal.milestones.map((m) {
      if (m.id != milestoneId) return m;
      final nextDone = !m.isCompleted;
      return m.copyWith(
        isCompleted: nextDone,
        completedAt: nextDone ? now : null,
        clearCompletedAt: !nextDone,
      );
    }).toList();
    final doneCount = updatedMilestones
        .where((m) => m.isCompleted)
        .fold<double>(0, (sum, m) => sum + (m.value > 0 ? m.value : 1));
    return saveGoal(
      goal.copyWith(milestones: updatedMilestones, currentValue: doneCount),
    );
  }

  Future<bool> toggleHabitDate(Goal goal, DateTime date) async {
    final iso = GoalProgressCalculator.isoDay(date);
    final nextDates = goal.habitDates.toSet();
    if (!nextDates.add(iso)) {
      nextDates.remove(iso);
    }
    return saveGoal(
      goal.copyWith(
        habitDates: nextDates.toList()..sort(),
        currentValue: nextDates.length.toDouble(),
      ),
    );
  }

  Future<void> deleteGoal(String goalId) async {
    await ref.read(goalRepositoryProvider).softDelete(goalId);
    await ref.read(notificationServiceProvider).cancelForGoal(goalId);
    state = await AsyncValue.guard(_load);
  }
}

final goalControllerProvider =
    AsyncNotifierProvider<GoalController, GoalListState>(GoalController.new);
