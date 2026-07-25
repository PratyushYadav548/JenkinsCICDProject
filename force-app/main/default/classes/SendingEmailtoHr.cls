public  class SendingEmailtoHr {
    public static void sendEmail(Hiring_Manager__c hr)
    {
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();

        String[] toAddresshr = new String[]{hr.Email_Address__c};
        email.setToAddresses(toAddresshr);
        email.setReplyTo(hr.Email_Address__c);
        email.setSenderDisplayName(hr.Name);
        email.setSubject('Tesla Recruitment - Position Created');

        String body =
            'Hello ' + hr.Name + ',\n\n' +
            'Your position has been created successfully.\n\n' +
            'Designation : ' + hr.Designation__c + '\n' +
            'Location : ' + hr.Location_Name__c + '\n' +
            'Employment Type : ' + hr.Employment_Type__c + '\n\n' +
            'Thank you,\nTesla HR Team';

        email.setPlainTextBody(body);

        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});
    }

}