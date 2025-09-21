<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
 
 <div class="container">
    <h2>PhoneBook</h2>
    <input type="text" id="name" placeholder="Enter name"><br><br>
    <input type="tel" id="phone" placeholder="Enter phone number"><br><br>
    <div>
      <button onclick="addContact()">Add Contact</button><br><br>
      <button onclick="searchContact()">Search</button>
    </div>

    <table id="contactTable">
      <tr>
        <th>Name</th>
        <th>Phone</th>
      </tr>
    </table>
  </div>

  



</body>
</html>