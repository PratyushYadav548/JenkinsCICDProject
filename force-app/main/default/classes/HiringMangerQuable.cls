public class HiringMangerQuable implements Queueable
{
    private Id hiringManagerId;

    public HiringMangerQuable(Id hrRecord)
    {
        hiringManagerId = hrRecord;
    }

    public void execute(QueueableContext qc)
    {
        Hiring_Manager__c hr = [
            SELECT Id,
                   Designation__c,
                   Name,
                   Email_Address__c,
                   Contact_Number__c,
                   Employment_Type__c,
                   Location_Name__c,
                   Currernt_CTC__c
            FROM Hiring_Manager__c
            WHERE Id = :hiringManagerId
            LIMIT 1
        ];

         PostionServiceHirigManger.CreatePostion(hr);
         ContactService.ContactCreate(hr);
         SendingEmailtoHr.sendEmail(hr);
    }
}