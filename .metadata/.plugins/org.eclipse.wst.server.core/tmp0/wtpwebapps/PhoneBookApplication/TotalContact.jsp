<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Phone Book Dashboard</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background-color: #f4f4f4;
    }
    header {
      background-color: #4CAF50;
      color: white;
      padding: 1em;
      display: flex;
      justify-content: space-between;
    }
    .sidebar {
      width: 200px;
      background: #333;
      color: white;
      height: 100vh;
      padding-top: 20px;
      position: fixed;
    }
    .sidebar a {
      display: block;
      color: white;
      padding: 12px;
      text-decoration: none;
    }
    .sidebar a:hover {
      background: #575757;
    }
    .main {
      margin-left: 200px;
      padding: 10px;
    }
    .cards {
      display: flex;
      gap: 20px;
      margin-bottom: 10px;
    }
    .card {
      background: white;
      padding: 10px;
      flex: 1;
      box-shadow: 0 0 5px rgba(0,0,0,0.1);
    }
    table {
      width: 100%;
      border-collapse: collapse;
      background: white;
      box-shadow: 0 0 5px rgba(0,0,0,0.1);
    }
    th, td {
      padding: 12px;
      border: 1px solid #ddd;
      text-align: left;
    }
    th {
      background-color: #f2f2f2;
    }
    footer {
      margin-left: 200px;
      padding: 1em;
      background: #ddd;
      text-align: center;
    }
  </style>
</head>
<body>

<header>
  <div><strong>📱 MyPhoneBook</strong></div>
</header>  
 

<div class="sidebar">
  
  <a href="AddContact.jsp"> Add Contact</a>
</div>

<%
    String url = "jdbc:mysql://localhost:3306/tka";
    String username = "root";
    String password = "root";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    int totalContacts = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, username, password);

        // Count contacts
        Statement stmtCount = conn.createStatement();
        ResultSet rsCount = stmtCount.executeQuery("SELECT COUNT(*) AS total FROM contact1");
        if (rsCount.next()) {
            totalContacts = rsCount.getInt("total");
        }
        rsCount.close();
        stmtCount.close();

        // Retrieve all contacts
        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT * FROM contact1");
%>

<div class="main">
  <div class="cards">
    <div class="card">
      <strong>Total Contacts:</strong><br><%= totalContacts %>
    </div>
  </div>

  <table>
    <tr>
      <th>Name</th>
      <th>Phone Number</th>
      <th>Actions</th>
    </tr>

    <% while (rs.next()) { %>
      <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getLong("phoneNo") %></td>
        <td>
          <a href="UpdateContact.jsp?id=<%= rs.getInt("id") %>">Edit</a> |
          <a href="DeleteContact.jsp?id=<%= rs.getInt("id") %>"
             onclick="return confirm('Are you sure you want to delete this contact?');">Delete</a>
        </td>
      </tr>
    <% } %>
  </table>
</div>

<%
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (stmt != null) stmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>

</body>
</html>