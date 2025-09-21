<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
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
      padding: 20px;
    }
    .cards {
      display: flex;
      gap: 20px;
      margin-bottom: 20px;
    }
    .card {
      background: white;
      padding: 20px;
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
<form action="" method="get">
  <header>
    <div><strong>📱 MyPhoneBook</strong></div>
    <div>User Name | <a href="#" style="color:white;">Logout</a></div>
  </header>

  <div class="sidebar">
    <a href="TotalContact.jsp">📇 Contacts</a>
    <a href="AddContact.jsp">➕ Add Contacts</a>
    
   
  </div>
  </div>
<center>
<h1 >WELCOME TO PHONEBOOK</h1>
    
   
  </div>
  </center>

  </form>
</body>
</html>