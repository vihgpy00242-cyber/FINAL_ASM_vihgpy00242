package ABC_news.Servlet.admin;

import ABC_news.DAO.CategoryDAOImpl;
import ABC_news.Entity.Category;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet({
    "/admin/manage_categories",
    "/admin/add_category",
    "/admin/edit_category",
    "/admin/delete_category"
})
public class ManageCategoriesServlet extends HttpServlet {

    private static final long serialVersionUID = -521503356742847205L;
	private CategoryDAOImpl categoryDAO;

    @Override
    public void init() throws ServletException {
        categoryDAO = new CategoryDAOImpl();
    }

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();

        switch (path) {
            case "/admin/manage_categories":
                showCategoryList(req, resp);
                break;

            case "/admin/add_category":
                addCategory(req, resp);
                break;

            case "/admin/edit_category":
                editCategory(req, resp);
                break;

            case "/admin/delete_category":
                deleteCategory(req, resp);
                break;

            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                break;
        }
    }

    private void showCategoryList(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Category> list = categoryDAO.findAll();
        req.setAttribute("categories", list);

        HttpSession session = req.getSession();
        String message = (String) session.getAttribute("message");
        if (message != null) {
            req.setAttribute("message", message);
            session.removeAttribute("message");
        }

        req.getRequestDispatcher("/admin/manage_categories.jsp").forward(req, resp);
    }

 // FIX: Trong ManageCategoriesServlet.java

    private void addCategory(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        
        req.setCharacterEncoding("UTF-8");
        
        String name = req.getParameter("categoryName");
        
        // Validate tên chuyên mục
        if (name == null || name.trim().isEmpty()) {
            req.getSession().setAttribute("message", "Tên chuyên mục không được để trống!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        if (name.trim().length() < 2) {
            req.getSession().setAttribute("message", "Tên chuyên mục phải có ít nhất 2 ký tự!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        // Kiểm tra tên đã tồn tại
        List<Category> existingCategories = categoryDAO.findAll();
        for (Category cat : existingCategories) {
            if (cat.getName().trim().equalsIgnoreCase(name.trim())) {
                req.getSession().setAttribute("message", "Tên chuyên mục đã tồn tại!");
                resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
                return;
            }
        }

        try {
            // Tạo ID duy nhất
            String id = generateUniqueId(existingCategories);
            
            Category c = new Category(id, name.trim());
            boolean success = categoryDAO.insert(c);

            if (success) {
                System.out.println(">>> Category added successfully: " + id + " - " + name);
                req.getSession().setAttribute("message", "Thêm loại tin thành công!");
            } else {
                System.err.println(">>> Failed to add category: " + id);
                req.getSession().setAttribute("message", "Thêm loại tin thất bại!");
            }
            
        } catch (Exception e) {
            System.err.println(">>> Exception adding category: " + e.getMessage());
            e.printStackTrace();
            req.getSession().setAttribute("message", "Lỗi hệ thống: " + e.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
    }

    // Helper method: Tạo ID duy nhất cho category
    private String generateUniqueId(List<Category> existingCategories) {
        String id;
        int attempts = 0;
        int maxAttempts = 100;
        
        do {
            int randomNum = (int) (Math.random() * 90 + 10);
            id = "C" + String.format("%02d", randomNum);
            attempts++;
            
            // Check if ID already exists
            boolean idExists = false;
            for (Category cat : existingCategories) {
                if (cat.getId().equals(id)) {
                    idExists = true;
                    break;
                }
            }
            
            if (!idExists) {
                break;
            }
            
            if (attempts >= maxAttempts) {
                // If we can't generate unique ID, use timestamp
                id = "C" + System.currentTimeMillis() % 10000;
                break;
            }
            
        } while (true);
        
        return id;
    }

    // FIX: Trong ManageCategoriesServlet.java - editCategory()
    private void editCategory(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        
        req.setCharacterEncoding("UTF-8");
        
        String id = req.getParameter("categoryId");
        String name = req.getParameter("categoryName");

        // Validate ID
        if (id == null || id.trim().isEmpty()) {
            req.getSession().setAttribute("message", "ID chuyên mục không hợp lệ!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        // Validate tên
        if (name == null || name.trim().isEmpty()) {
            req.getSession().setAttribute("message", "Tên chuyên mục không được để trống!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        if (name.trim().length() < 2) {
            req.getSession().setAttribute("message", "Tên chuyên mục phải có ít nhất 2 ký tự!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        // Kiểm tra category tồn tại
        Category existingCategory = categoryDAO.findById(id);
        if (existingCategory == null) {
            req.getSession().setAttribute("message", "Không tìm thấy chuyên mục!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        // Kiểm tra tên đã tồn tại (trừ chính nó)
        List<Category> allCategories = categoryDAO.findAll();
        for (Category cat : allCategories) {
            if (!cat.getId().equals(id) && cat.getName().trim().equalsIgnoreCase(name.trim())) {
                req.getSession().setAttribute("message", "Tên chuyên mục đã tồn tại!");
                resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
                return;
            }
        }

        try {
            Category c = new Category(id, name.trim());
            boolean success = categoryDAO.update(c);

            if (success) {
                System.out.println(">>> Category updated successfully: " + id);
                req.getSession().setAttribute("message", "Cập nhật loại tin thành công!");
            } else {
                System.err.println(">>> Failed to update category: " + id);
                req.getSession().setAttribute("message", "Cập nhật loại tin thất bại!");
            }
            
        } catch (Exception e) {
            System.err.println(">>> Exception updating category: " + e.getMessage());
            e.printStackTrace();
            req.getSession().setAttribute("message", "Lỗi hệ thống: " + e.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
    }

    // FIX: Trong ManageCategoriesServlet.java - deleteCategory()
    private void deleteCategory(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        
        String id = req.getParameter("id");

        if (id == null || id.trim().isEmpty()) {
            req.getSession().setAttribute("message", "Mã loại tin không hợp lệ!");
            resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
            return;
        }

        try {
            boolean deleted = categoryDAO.delete(id);

            if (deleted) {
                System.out.println(">>> Category deleted successfully: " + id);
                req.getSession().setAttribute("message", "Xóa loại tin thành công!");
            } else {
                System.err.println(">>> Failed to delete category: " + id);
                req.getSession().setAttribute("message", "Không thể xóa loại tin (đang được sử dụng hoặc không tồn tại)!");
            }
            
        } catch (Exception e) {
            System.err.println(">>> Exception deleting category: " + e.getMessage());
            e.printStackTrace();
            
            // Check if it's foreign key constraint error
            if (e.getMessage() != null && e.getMessage().toLowerCase().contains("foreign key")) {
                req.getSession().setAttribute("message", "Không thể xóa chuyên mục đang có tin tức!");
            } else {
                req.getSession().setAttribute("message", "Lỗi hệ thống: " + e.getMessage());
            }
        }

        resp.sendRedirect(req.getContextPath() + "/admin/manage_categories");
    }
}
