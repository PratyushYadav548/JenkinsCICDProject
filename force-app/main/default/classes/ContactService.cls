public with sharing class ContactService {
    public Static void  ContactCreate(Hiring_Manager__c hr) 
    {
        Contact con = new Contact ();
        con.LastName = hr.Name;
        con.Email = hr.Email_Address__c;
        con.Phone = hr.Contact_Number__c;


        Insert con;

    


    }
}