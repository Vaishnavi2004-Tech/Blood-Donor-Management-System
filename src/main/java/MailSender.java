import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class MailSender {

    // ✅ Registration Confirmation Mail
    public static void sendRegistrationMail(String recipientEmail, String donorName) {
        final String fromEmail = "vaishnavimanju023@gmail.com";   
        final String password = "ebrm sqvc snmw veis";       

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
            msg.setSubject("Registration Confirmation - Blood Donor");

            String body = "Dear " + donorName + ",\n\n"
                        + "Thank you for registering as a blood donor with us.\n"
                        + "Your support can help save many lives.\n\n"
                        + "Welcome to our Blood Donor Community!\n\n"
                        + "Regards,\nBlood Donor Management System";

            msg.setText(body);
            Transport.send(msg);

            System.out.println("Confirmation mail sent successfully!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ Blood Requirement Alert Mail
    public static void sendRequirementMail(String recipientEmail, String donorName, String messageText) {
        final String fromEmail = "vaishnavimanju023@gmail.com";   
        final String password = "ebrm sqvc snmw veis";       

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
            msg.setSubject("Blood Requirement Alert – " + donorName);
            msg.setText(messageText);

            Transport.send(msg);
            System.out.println("Alert mail sent successfully to " + recipientEmail);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
