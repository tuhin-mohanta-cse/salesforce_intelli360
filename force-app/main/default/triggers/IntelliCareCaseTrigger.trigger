
trigger IntelliCareCaseTrigger on Case (before insert, before update) {

    if (Trigger.isBefore) {
        IntelliCareCaseHandler.handleCriticalCases(Trigger.new);
    }

}
