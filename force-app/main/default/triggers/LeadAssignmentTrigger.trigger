trigger LeadAssignmentTrigger on Lead (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        LeadAssignmentTriggerHandler.assignVIPLead(Trigger.new);
    }
}