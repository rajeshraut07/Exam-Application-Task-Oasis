package controller;   // or com.exam.controller (based on your project)

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session != null) {
            session.invalidate();   // destroy session
        }

        res.sendRedirect("login.jsp");  // redirect to login
    }
}