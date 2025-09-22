package com.tka;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.Properties;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/submitform")

public class Student extends HttpServlet {
  
	   @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
	
	String fname=req.getParameter("fname");
	String lname=req.getParameter("lname");
	String email=req.getParameter("email");
	String password=req.getParameter("password");

	System.out.println(fname);
	System.out.println(lname);
	System.out.println(email);
	System.out.println(password);
	
	PrintWriter out = resp.getWriter();
	out.println("<h1>"+fname+"</h1>");
	out.println("<h1>"+lname+"</h1>");
	out.println("<h1>"+email+"</h1>");
	out.println("<h1>"+password+"</h1>");
	
	try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	
	Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/tka","root","root");
	PreparedStatement ps = c.prepareStatement("INSERT INTO studentinfo(sname, lname, email, password) VALUES (?, ?, ?, ?)");
	ps.setString(1,fname);
	ps.setString(2,lname);
	ps.setString(3,email);
	ps.setString(4,password);
	
	ps.executeUpdate();
	
	c.close();
	}
	
	catch(Exception e)
	{
		e.printStackTrace();
    }
	
	   }
}

	
	
	
	