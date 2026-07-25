public class HiringMangerTriggerhandler 
{
 Public Static void afterinsert(List<Hiring_Manager__c> hiringManger)
 {
    for(Hiring_Manager__c hr :hiringManger)
    {
        System.enqueueJob(new HiringMangerQuable(hr.id));
    }
 }   
}