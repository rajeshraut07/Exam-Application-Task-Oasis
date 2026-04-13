package controller;


import java.io.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.http.*;

public class SubmitServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int score = 0;

        Map<String, String[]> params = req.getParameterMap();

        for (String key : params.keySet()) {
            String userAns = req.getParameter(key);
            String correctAns = req.getParameter("correct_" + key);

            if (userAns != null && userAns.equals(correctAns)) {
                score++;
            }
        }

        req.setAttribute("score", score);
        RequestDispatcher rd = req.getRequestDispatcher("result.jsp");
        rd.forward(req, res);
    }
}