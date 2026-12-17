
public class IntelliCareCaseHandler {

    public static void handleCriticalCases(List<Case> casesToProcess) {

        for (Case cs : casesToProcess) {

            if (cs.Severity__c == 'Critical') {
                cs.Priority = 'High';
                cs.IsEscalated = true;
            }

        }
    }
}
