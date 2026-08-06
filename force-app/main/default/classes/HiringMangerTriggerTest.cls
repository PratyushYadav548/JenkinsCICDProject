@isTest
public class HiringMangerTriggerTest
{
    @isTest
    static void testHiringManagerTrigger()
    {
        // Create Test Hiring Manager
        Hiring_Manager__c hr = new Hiring_Manager__c(
            Name = 'John Smith',
            Contact_Number__c = '9876543210',
            Email_Address__c = 'john@test.com',
            Employment_Type__c = 'Permanent',
            Designation__c = 'Java Developer',
            Location_Name__c = 'Noida',
            Currernt_CTC__c = 500000
        );

        Test.startTest();

        // This fires the Trigger -> Handler -> Queueable
        insert hr;

        // Executes Queueable Apex
        Test.stopTest();

        // Verify Contact Created
        List<Contact> contactList = [
            SELECT Id, LastName, Email, Phone
            FROM Contact
            WHERE Email = 'john@test.com'
        ];

        System.assertEquals(1, contactList.size());
        System.assertEquals('John Smith', contactList[0].LastName);
        System.assertEquals('9876543210', contactList[0].Phone);

        // Verify Position Created
        List<TeslaPostion__c> positionList = [
            SELECT Id,
                   Name,
                   HR_Email__c,
                   Hiring_Manager__c,
                   Employment_Type__c,
                   Location__c,
                   Minimum_Pay__c,
                   Max_Budgect__c
            FROM TeslaPostion__c
            WHERE Hiring_Manager__c = :hr.Id
        ];

        System.assertEquals(1, positionList.size());
        System.assertEquals('Java Developer', positionList[0].Name);
        System.assertEquals('john@test.com', positionList[0].HR_Email__c);
        System.assertEquals('Permanent', positionList[0].Employment_Type__c);
        System.assertEquals('Noida', positionList[0].Location__c);
        System.assertEquals(500000, positionList[0].Minimum_Pay__c);
        System.assertEquals(1000000, positionList[0].Max_Budgect__c);
    }
}