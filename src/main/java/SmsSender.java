import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;
import Project.ConnectionProvider;

public class SmsSender {

    // 🔹 Common SMS Sending Logic
    private static void sendSms(String mobile, String messageText) {
        try {
            String authKey = "535776AxnxiUxG6a33e580P1"; // replace with your MSG91 AuthKey
            String senderId = "BDONOR";       // your Sender ID
            String route = "4";               // transactional route

            String encodedMessage = URLEncoder.encode(messageText, "UTF-8");

            String urlStr = "https://api.msg91.com/api/sendhttp.php?authkey=" + authKey
                    + "&mobiles=" + mobile
                    + "&message=" + encodedMessage
                    + "&sender=" + senderId
                    + "&route=" + route
                    + "&country=91";

            URL url = new URL(urlStr);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            int responseCode = conn.getResponseCode();
            System.out.println("✓ SMS sent to: " + mobile + " | Response: " + responseCode);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 🔹 Log SMS into sms_history (except OTP)
    private static void logSmsHistory(int donorId, String smsType, String message, String status) {
        try {
            Connection con = ConnectionProvider.getCon();
            PreparedStatement ps = con.prepareStatement(
"INSERT INTO sms_history(donor_id,sms_type,message,status,sent_date) VALUES(?,?,?,?,NOW())"
);

ps.setInt(1, donorId);
ps.setString(2, smsType);
ps.setString(3, message);
ps.setString(4, status);

int row = ps.executeUpdate();

System.out.println("Donor ID = " + donorId);

System.out.println("Inserted SMS History = " + row);

ps.close();
con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 🔹 Method 1 – Registration Confirmation SMS
    public static void sendRegistrationSms(int donorId, String donorMobile, String donorName) {
        String message = "Dear " + donorName + ", Thank you for registering as a blood donor. "
                + "Your support can save lives!\n\nRegards,\nBlood Donor Management System";
        sendSms(donorMobile, message);
        logSmsHistory(donorId, "Registration Confirmation", message, "Sent");
    }

    // 🔹 Method 2 – Blood Requirement SMS
    public static void sendBloodRequirementSms(int donorId, String donorMobile, String donorName, String requirementMessage) {
        String message = "Dear " + donorName + ",\n\n" + requirementMessage
                + "\n\nRegards,\nBlood Donor Management System";
        sendSms(donorMobile, message);
        logSmsHistory(donorId, "Blood Requirement Alert", message, "Sent");
    }

    // 🔹 Method 3 – Camp Alert SMS
    public static void sendCampAlertSms(int donorId, String donorMobile, String donorName, String campMessage) {
        String message = "Dear " + donorName + ",\n\n" + campMessage
                + "\n\nRegards,\nBlood Donor Management System";
        sendSms(donorMobile, message);
        logSmsHistory(donorId, "Camp Alert", message, "Sent");
    }

    // 🔹 Method 4 – OTP SMS (Admin login only) → ❌ Not logged
    public static void sendOtpSms(String mobile, String otp) {
        String message = "Your OTP is: " + otp + "\n\nThis OTP will expire in 5 minutes.\n\nRegards,\nAdministrative System";
        sendSms(mobile, message);
        // No log for OTP
    }
}
