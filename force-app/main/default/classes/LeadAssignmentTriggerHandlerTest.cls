@isTest
public class LeadAssignmentTriggerHandlerTest {

    @isTest
    static void testVIPLeadAssignment() {

        // Get Queue
        List<Group> queueList = [
            SELECT Id
            FROM Group
            WHERE Type = 'Queue'
            AND Name = 'Premium Sales Queue'
            LIMIT 1
        ];

        System.assert(
            !queueList.isEmpty(),
            'Premium Sales Queue must exist in the org.'
        );

        Id queueId = queueList[0].Id;

        // Create Lead
        Lead testLead = new Lead(
            LastName = 'Yadav',
            Company = 'HCL Technologies',
            AnnualRevenue = 12000000
        );

        Test.startTest();
            insert testLead;
        Test.stopTest();

        // Verify Owner
        Lead result = [
            SELECT OwnerId
            FROM Lead
            WHERE Id = :testLead.Id
        ];

        System.assertEquals(
            queueId,
            result.OwnerId,
            'Lead should be assigned to Premium Sales Queue.'
        );
    }

    @isTest
    static void testNormalLeadAssignment() {

        Lead testLead = new Lead(
            LastName = 'Sharma',
            Company = 'ABC Pvt Ltd',
            AnnualRevenue = 5000000
        );

        Test.startTest();
            insert testLead;
        Test.stopTest();

        Lead result = [
            SELECT OwnerId
            FROM Lead
            WHERE Id = :testLead.Id
        ];

        System.assertNotEquals(
            null,
            result.OwnerId,
            'Owner should not be null.'
        );
    }
}