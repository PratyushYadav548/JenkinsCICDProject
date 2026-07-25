trigger HiringMangertrigger on Hiring_Manager__c (After insert) 
{
    if(trigger.isInsert && trigger.isAfter)

    HiringMangerTriggerhandler.afterinsert(Trigger.new);
    


}