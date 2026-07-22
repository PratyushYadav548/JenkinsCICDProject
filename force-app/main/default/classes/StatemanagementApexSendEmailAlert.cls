public class StatemanagementApexSendEmailAlert {

    public static void SendBatchjobstatusAlert(
        AsyncApexJob jobDetails,
        String jobName,
        Decimal totalRevenue
    ) {

        if (jobDetails != null) {

            Messaging.SingleEmailMessage semail =
                new Messaging.SingleEmailMessage();

            // To Addresses
            String[] toAddresses = new String[] {
                jobDetails.CreatedBy.Email,
                'Pratyushmsam07@gmail.com'
            };
            semail.setToAddresses(toAddresses);

            // CC Addresses
            List<String> ccAddresses = new List<String>{
                'pratyushyadavsfdc@outlook.com'
            };
            semail.setCcAddresses(ccAddresses);

            // BCC Addresses
            String[] bccAddresses = new String[]{
                'Pratyushsam06@gmail.com'
            };
            semail.setBccAddresses(bccAddresses);

            // Subject
            String emailSubject =
                'Account Total Revenue Report - ' + jobName;

            semail.setSubject(emailSubject);

            semail.setReplyTo('pratyushyadavsfdc@outlook.com');

            semail.setSenderDisplayName(
                'Total Account Revenue Report'
            );

            // Email Body
            String emailContent =
                'Dear Hotel Owner,<br/><br/>' +

                'The Batch Apex job has completed successfully.<br/><br/>' +

                '<b>Batch Job Details</b><br/><br/>' +

                'Batch Job Name : ' + jobName + '<br/>' +
                'Batch Job Id : ' + jobDetails.Id + '<br/>' +
                'Batch Status : ' + jobDetails.Status + '<br/>' +
                'Total Batch Chunks : ' + jobDetails.TotalJobItems + '<br/>' +
                'Processed Chunks : ' + jobDetails.JobItemsProcessed + '<br/>' +
                'Failed Chunks : ' + jobDetails.NumberOfErrors + '<br/>' +
                'Batch Owner : ' + jobDetails.CreatedBy.Email + '<br/><br/>' +

                '<b>Total Account Revenue : ₹ ' +
                totalRevenue +
                '</b><br/><br/>' +

                'This is a system generated email. Please do not reply.';

            semail.setHtmlBody(emailContent);

            // Send Email
            Messaging.sendEmail(
                new List<Messaging.SingleEmailMessage>{ semail }
            );
        }
    }
}