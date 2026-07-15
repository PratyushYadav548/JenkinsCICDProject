public with sharing class LeadAssignmentTriggerHandler {

    public static void assignVIPLead(List<Lead> leadList) {

        // Get Premium Sales Queue
        List<Group> queueList = [
            SELECT Id
            FROM Group
            WHERE Type = 'Queue'
            AND Name = 'Premium Sales Queue'
            LIMIT 1
        ];

        // Exit if Queue does not exist
        if (queueList.isEmpty()) {
            return;
        }

        Id queueId = queueList[0].Id;

        for (Lead ld : leadList) {

            if (ld.AnnualRevenue != null &&
                ld.AnnualRevenue >= 10000000) {

                ld.OwnerId = queueId;
            }
        }
    }
}