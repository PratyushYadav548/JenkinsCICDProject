public with sharing class PostionServiceHirigManger
 {
    Public static void CreatePostion(Hiring_Manager__c hr)
    {
        TeslaPostion__c Position = new TeslaPostion__c();
        
        Position.Name =  hr.Designation__c;
        Position.HR_Email__c = hr.Email_Address__c;
        Position.Location__c = hr.Location_Name__c;
        Position.Employment_Type__c = hr.Employment_Type__c;
        Position.Hiring_Manager__c = hr.id;
        Position.Minimum_Pay__c = hr.Currernt_CTC__c;
        Position.Max_Budgect__c = hr.Currernt_CTC__c+500000;
        
        insert Position;




    }
}