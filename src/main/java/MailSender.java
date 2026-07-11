

import Project.ConnectionProvider;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class MailSender {

    // Gmail credentials (replace with your own Gmail + App Password)
    private static final String fromEmail = "vaishnavimanju023@gmail.com";
    private static final String password  = "ebrm sqvc snmw veis";

    // 🔹 Method 1 – Registration Confirmation Mail (Donor)
    public static void sendRegistrationMail(int donorId, String recipientEmail, String donorName) {
        String mailType = "Registration Mail";
        String subject = "Blood Donation Registration Confirmation";
        String messageText = "Dear " + donorName + ",\n\n"
                           + "Thank you for registering as a blood donor.\n"
                           + "Your support can save lives!\n\n"
                           + "Regards,\nBlood Donor Management System";

        sendMail(donorId, recipientEmail, mailType, subject, messageText);
    }

    // 🔹 Method 2 – Blood Requirement Mail (Donor)
    public static void sendBloodRequirementMail(int donorId, String recipientEmail, String donorName, String requirementMessage) {
        String mailType = "Blood Requirement Mail";
        String subject = "Urgent Blood Requirement – " + donorName;
        String messageText = "Dear " + donorName + ",\n\n"
                           + requirementMessage + "\n\n"
                           + "Regards,\nBlood Donor Management System";

        sendMail(donorId, recipientEmail, mailType, subject, messageText);
    }

    // 🔹 Method 3 – Camp Alert Mail (Donor)
    public static void sendCampAlertMail(int donorId, String recipientEmail, String donorName, String campMessage) {
        String mailType = "Camp Alert Mail";
        String subject = "Blood Donation Camp Alert – " + donorName;
        String messageText = "Dear " + donorName + ",\n\n"
                           + campMessage + "\n\n"
                           + "Regards,\nBlood Donor Management System";

        sendMail(donorId, recipientEmail, mailType, subject, messageText);
    }

    // 🔹 Method 4 – OTP Mail (Admin login only, no donorId)
    public static void sendOtpMail(String recipientEmail, String otp) {
        String subject = "Password Reset OTP";
        String messageText = "Your OTP is: " + otp + "\n\n"
                           + "This OTP will expire in 5 minutes.\n\n"
                           + "Regards,\nAdministrative System";

        sendMailForAdmin(recipientEmail, subject, messageText);
    }

    // 🔹 Common Mail Sending + Logging Logic (Donor mails)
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

            Transport.send(msg);   
            // ✅ Mail sent

            // 👉 Log donor mails into mail_history
            try {
                Connection con = ConnectionProvider.getCon();

PreparedStatement ps = con.prepareStatement(
"INSERT INTO mail_history(donor_id,mail_type,subject,message,status,sent_date) VALUES(?,?,?,?,?,NOW())"
);

ps.setInt(1, donorId);
ps.setString(2, mailType);
ps.setString(3, subject);
ps.setString(4, messageText);
ps.setString(5, "Sent");

int row = ps.executeUpdate();

System.out.println("Inserted Mail History = " + row);

ps.close();
con.close();

            } catch (Exception e) {
                e.printStackTrace();
            }

            System.out.println("✓ Mail sent to: " + recipientEmail + " | Type: " + mailType);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 🔹 Separate Mail Sending Logic (Admin OTP mails, no donorId, no mail_history)
    private static void sendMailForAdmin(String recipientEmail, String subject, String messageText) {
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

            Transport.send(msg);
            System.out.println("✓ OTP Mail sent to: " + recipientEmail);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
