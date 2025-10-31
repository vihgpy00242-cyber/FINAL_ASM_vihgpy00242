package ABC_news.Servlet.admin;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.util.List;
import java.util.Properties;

import ABC_news.DAO.NewsDAO;
import ABC_news.DAO.NewsDAOImpl;
import ABC_news.DAO.UserDAO;
import ABC_news.DAO.UserDAOImpl;
import ABC_news.DAO.NewsletterDAO;
import ABC_news.DAO.NewsletterDAOImpl;
import ABC_news.Entity.News;
import ABC_news.Entity.User;
import jakarta.mail.*;
import jakarta.mail.internet.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({
    "/admin", 
    "/admin/approve_news", 
    "/admin/send_email",
    "/admin/feature_news"  
})
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = -6648198833666331649L;
    private NewsDAO newsDAO;
    private UserDAO userDAO;
    private NewsletterDAO newsletterDAO;

    @Override
    public void init() throws ServletException {
        newsDAO = new NewsDAOImpl();
        userDAO = new UserDAOImpl();
        newsletterDAO = new NewsletterDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String uri = request.getRequestURI();

        if (uri.endsWith("/admin")) {
            showAdminDashboard(request, response);
        } 
        else if (uri.endsWith("/approve_news")) {
            approveNews(request, response);
        } 
        else if (uri.endsWith("/send_email")) {
            sendEmail(request, response);
        } 
        else if (uri.endsWith("/feature_news")) {
            featureNews(request, response);
        }
    }

    private void showAdminDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<User> users = userDAO.findAll();
        request.setAttribute("users", users);

        List<News> homeLeft = newsDAO.findHomeByPosition(1);
        List<News> homeCenter = newsDAO.findHomeByPosition(2);

        request.setAttribute("homeLeft", homeLeft);
        request.setAttribute("homeCenter", homeCenter);

        request.getRequestDispatcher("/admin/admin.jsp").forward(request, response);
    }

    // FIX: Duyệt tin tức
    private void approveNews(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String id = request.getParameter("id");
        
        // Validate ID
        if (id == null || id.trim().isEmpty()) {
            System.err.println(">>> [ERROR] approveNews: Missing news ID");
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=missing_id");
            return;
        }

        try {
            // Lấy thông tin tin tức hiện tại
            News news = newsDAO.findById(id);
            
            if (news == null) {
                System.err.println(">>> [ERROR] approveNews: News not found - ID: " + id);
                response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=not_found");
                return;
            }

            // Cập nhật trạng thái
            news.setStatus("Đã duyệt");
            
            // Cập nhật vào database
            boolean updated = newsDAO.update(news);
            
            if (updated) {
                System.out.println(">>> [SUCCESS] Approved news: " + id);
                
                // Cập nhật cờ isApproved nếu cần
                try {
                    newsDAO.updateApproved(id, true);
                } catch (Exception e) {
                    System.out.println(">>> [WARNING] Could not update isApproved flag: " + e.getMessage());
                }
                
                response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?success=approved");
            } else {
                System.err.println(">>> [ERROR] approveNews: Update failed for ID: " + id);
                response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=update_failed");
            }

        } catch (Exception e) {
            System.err.println(">>> [EXCEPTION] approveNews: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=exception");
        }
    }

    private void sendEmail(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String newsId = request.getParameter("id");
        if (newsId == null || newsId.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=missing_id");
            return;
        }

        News news = newsDAO.getById(newsId);
        if (news == null) {
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=not_found");
            return;
        }

        if (!"Đã duyệt".equalsIgnoreCase(news.getStatus())) {
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=not_approved");
            return;
        }

        List<String> recipients = newsletterDAO.getActiveEmails();
        if (recipients == null || recipients.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?msg=no_subscribers");
            return;
        }

        try {
            sendBulkEmail(recipients, news.getTitle(), news.getContent());
            newsDAO.updateEmailed(newsId, true);
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?success=email_sent");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=email_failed");
        }
    }

    // FIX: Đặt tin nổi bật
    private void featureNews(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String id = request.getParameter("id");
        
        // Validate ID
        if (id == null || id.trim().isEmpty()) {
            System.err.println(">>> [ERROR] featureNews: Missing news ID");
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=missing_id");
            return;
        }

        News news = newsDAO.getNewsById(id);
        if (news == null) {
            System.err.println(">>> [ERROR] featureNews: News not found - ID: " + id);
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=not_found");
            return;
        }

        if (!"Đã duyệt".equalsIgnoreCase(news.getStatus())) {
            System.err.println(">>> [ERROR] featureNews: News not approved - ID: " + id);
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=not_approved");
            return;
        }

        try {
            // Đặt tin lên trang chủ
            news.setHome(true);
            
            // Nếu chưa có vị trí, đặt mặc định là 2 (giữa)
            if (news.getPosition() == null || news.getPosition() == 0) {
                news.setPosition(2);
            }
            
            boolean updated = newsDAO.update(news);
            
            if (updated) {
                System.out.println(">>> [SUCCESS] Featured news: " + id);
                
                try {
                    newsDAO.updateFeature(id, true);
                } catch (Exception e) {
                    System.out.println(">>> [WARNING] Could not update isFeatured flag: " + e.getMessage());
                }
                
                response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?success=featured");
            } else {
                System.err.println(">>> [ERROR] featureNews: Update failed for ID: " + id);
                response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=update_failed");
            }
            
        } catch (Exception e) {
            System.err.println(">>> [EXCEPTION] featureNews: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/manage_all_news?error=exception");
        }
    }

    private void sendBulkEmail(List<String> toList, String subject, String content)
            throws MessagingException, UnsupportedEncodingException {

        final String FROM_EMAIL = "nghiadvpy00194@gmail.com";
        final String APP_PASSWORD = "kmgd lwlf hjxj roqt";

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        }); 

        for (String to : toList) {
            try {
                Message message = new MimeMessage(session);
                message.setFrom(new InternetAddress(FROM_EMAIL, "ABC News", "UTF-8"));
                message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
                message.setSubject("[ABC News] " + subject);
                message.setContent(
                        "<h2>" + subject + "</h2>" +
                                "<p>" + content + "</p>" +
                                "<hr><small>Cảm ơn bạn đã theo dõi bản tin của <b>ABC News</b>.</small>",
                        "text/html; charset=UTF-8"
                );
                Transport.send(message);
                System.out.println(">>> Email sent to: " + to);
            } catch (Exception e) {
                System.err.println(">>> Failed to send email to: " + to + " - " + e.getMessage());
            }
        }
    }
}