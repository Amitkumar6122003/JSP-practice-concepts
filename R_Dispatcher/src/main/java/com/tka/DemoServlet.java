package com.tka;
import java.io.IOException;
import java.io.PrintWriter;


import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/Login")

public class DemoServlet extends HttpServlet {
	
@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		String uname = req.getParameter("username");
		String pass = req.getParameter("password");
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

		if(uname.equals("ram@gmail.com")&& pass.contentEquals("Ram@123"))
		{
			out.print("<h1>"+"Succesfully Login...."+"</h1>");
			RequestDispatcher rd= req.getRequestDispatcher("profile.jsp");
			rd.include(req, resp);
		}
		else
		{
			out.print("<h1>"+"Login unsuccesfully...."+"</h1>");
			RequestDispatcher rd= req.getRequestDispatcher("Register.html");
			rd.include(req, resp);

		}
	}
}
