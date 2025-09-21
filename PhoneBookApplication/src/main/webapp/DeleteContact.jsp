<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");

    if (id != null) {
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/tka", "root", "root");
            String sql = "DELETE FROM contact1 WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));

            int rowsDeleted = ps.executeUpdate();
            if (rowsDeleted > 0) {
                response.sendRedirect("TotalContact.jsp"); // Refresh list
            } else {
                out.println("Delete failed.");
            }

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    } else {
        out.println("Invalid request: ID is missing.");
    }
%>