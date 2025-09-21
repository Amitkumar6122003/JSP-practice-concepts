<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String name = "", phone = "", email = "";

    if (request.getParameter("update") != null) {
        // Handle form submission
        name = request.getParameter("name");
        phone = request.getParameter("phone");
        

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/tka", "root", "root");
            PreparedStatement ps = conn.prepareStatement("UPDATE contact1 SET name=?, phoneNo=?  WHERE id=?");
            ps.setString(1, name);
            ps.setString(2, phone);
           
            ps.setInt(3, Integer.parseInt(id));

            int rowsUpdated = ps.executeUpdate();
            conn.close();

            if (rowsUpdated > 0) {
                response.sendRedirect("TotalContact.jsp");
            } else {
                out.println("Update failed.");
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }

    } else {
        // Load existing data
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/tka", "root", "root");
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM contact1 WHERE id = ?");
            ps.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                name = rs.getString("name");
                phone = rs.getString("phoneNo");
                
            }

            rs.close(); conn.close();
        } catch (Exception e) {
            out.println("Error loading contact: " + e.getMessage());
        }
    }
%>

<html>
<head><title>Update Contact</title></head>
<body>
<h2>Update Contact</h2>
<form method="post">
    Name: <input type="text" name="name" value="<%= name %>"><br><br>
    Phone: <input type="text" name="phone" value="<%= phone %>"><br><br>
    
    <input type="submit" name="update" value="Update">
</form>
</body>
</html>