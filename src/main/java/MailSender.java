import Project.ConnectionProvider;
import java.sql.Connection;
import java.sql.Statement;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class MailSender {

    // Gmail credentials (replace with your own Gmail + App Password)
    private static final String fromEmail = "vaishnavimanju023@gmail.com";
    private static final String password  = "ebrm sqvc snmw veis";

    // 🔹 Method 1 – Registration Confirmation Mail
    public static void sendRegistrationMail(int donorId, String recipientEmail, String donorName) {
        String mailType = "Registration Confirmation";
        String subject = "Blood Donation Registration Confirmation";
        String messageText = "Dear " + donorName + ",\n\n"
                           + "Thank you for registering as a blood donor.\n"
                           + "Your support can save lives!\n\n"
                           + "Regards,\nBlood Donor Management System";

        sendMail(donorId, recipientEmail, mailType, subject, messageText);
    }

    // 🔹 Method 2 – Requirement / Camp Alert Mail
    public static void sendRequirementMail(int donorId, String recipientEmail, String donorName, String campMessage) {
        String mailType = "Camp Alert";
        String subject = "Blood Donation Camp Alert – " + donorName;
        String messageText = "Dear " + donorName + ",\n\n"
                           + campMessage + "\n\n"
                           + "Regards,\nBlood Donor Management System";

        sendMail(donorId, recipientEmail, mailType, subject, messageText);
    }

    // 🔹 Common Mail Sending + Logging Logic
    private static void sendMail(int donorId, String recipientEmail, String mailType, String subject, String messageText) {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        try {
            Message msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(fromEmail));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            msg.setSubject(subject);
            msg.setText(messageText);

            Transport.send(msg);   // ✅ Mail sent

            // 👉 Log mail into mail_history
            try {
                Connection con = ConnectionProvider.getCon();
                Statement st = con.createStatement();

                String sql = "INSERT INTO mail_history (donor_id, mail_type, subject, message, status) "
                           + "VALUES ('" + donorId + "', '" + mailType + "', '" + subject + "', '" + messageText + "', 'Sent')";

                st.executeUpdate(sql);
            } catch (Exception e) {
                e.printStackTrace();
            }

            System.out.println("✓ Mail sent to: " + recipientEmail);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
