Global class StatemanagementApex implements Database.Batchable<SObject>,Database.Stateful {
    Global Decimal totalAccountRevenue = 0.0;
    
   Global Database.QueryLocator start(Database.BatchableContext bcontext)
   {
    String AccountQuery = 'Select ID,Name,Rating,Industry,AnnualRevenue from Account where AnnualRevenue != Null';
    return Database.getQueryLocator(AccountQuery);
   }
   Global void execute(Database.BatchableContext bcontext , List<SObject>batchRecords)
   {
    if(!batchRecords.isEmpty())
    {
        for(SObject AnnObjRecCCord :batchRecords )
        {
            //this is Genric type Converting it in to Account type
            Account StaAccount = (Account)AnnObjRecCCord;
            //Collect the Value
            totalAccountRevenue += StaAccount.AnnualRevenue;

        }
    }
   }
   Global void finish(Database.BatchableContext bcontext )
   {
   
    System.debug('Batch job ID is____'+ bcontext.getJobId());
    AsyncApexJob jobDetails =[Select ID,status,totalJobItems,JobItemsProcessed,NumberOfErrors,createdby.Email FROM AsyncApexJob WHERE ID=:bcontext.getJobID()];

    StatemanagementApexSendEmailAlert.SendBatchjobstatusAlert(jobDetails,'StatemanagementApex',totalAccountRevenue);
   }
   
}