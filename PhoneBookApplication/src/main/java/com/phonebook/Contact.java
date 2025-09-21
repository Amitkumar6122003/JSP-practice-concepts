package com.phonebook;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Contact")
public class Contact extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		String phn = req.getParameter("phone");

		try {
			Long mob = Long.parseLong(phn);

			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/tka", "root", "root");

			String q = "INSERT INTO contact1(name, phoneNo) VALUES (?, ?)";
			PreparedStatement p = c.prepareStatement(q);

			p.setString(1, name);
			p.setLong(2, mob);

			p.executeUpdate();
			c.close();

			resp.sendRedirect("PhoneDash.jsp"); // redirect after success

		} catch (Exception e) {
			e.printStackTrace();
			resp.getWriter().write("Error: " + e.getMessage());
		}
	}
}