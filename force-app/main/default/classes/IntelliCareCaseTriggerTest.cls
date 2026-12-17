
@IsTest
private class IntelliCareCaseTriggerTest {

    @IsTest
    static void testCriticalCase() {

        Case cs = new Case(
            Subject = 'Critical Payment Complaint',
            Status = 'New',
            Origin = 'Phone',
            Severity__c = 'Critical',
            Priority = 'Low'
        );

        insert cs;

        Case result = [
            SELECT Priority, IsEscalated
            FROM Case
            WHERE Id = :cs.Id
        ];

        System.assertEquals('High', result.Priority);
        System.assertEquals(true, result.IsEscalated);
    }

    @IsTest
    static void testNonCriticalCase() {

        Case cs = new Case(
            Subject = 'Normal Account Inquiry',
            Status = 'New',
            Origin = 'Phone',
            Severity__c = 'Low',
            Priority = 'Low'
        );

        insert cs;

        Case result = [
            SELECT Priority, IsEscalated
            FROM Case
            WHERE Id = :cs.Id
        ];

        System.assertEquals('Low', result.Priority);
        System.assertEquals(false, result.IsEscalated);
    }

    @IsTest
    static void testBulkCriticalCases() {

        List<Case> casesToInsert = new List<Case>();

        for (Integer i = 0; i < 200; i++) {
            casesToInsert.add(new Case(
                Subject = 'Bulk Critical Case ' + i,
                Status = 'New',
                Origin = 'Phone',
                Severity__c = 'Critical'
            ));
        }

        Test.startTest();
        insert casesToInsert;
        Test.stopTest();

        List<Case> results = [
            SELECT Priority, IsEscalated
            FROM Case
            WHERE Id IN :casesToInsert
        ];

        System.assertEquals(200, results.size());

        for (Case result : results) {
            System.assertEquals('High', result.Priority);
            System.assertEquals(true, result.IsEscalated);
        }
    }
}
