package com.ritik.app.web;

import java.io.IOException;
import com.ritik.app.dao.StudentDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/setup")
public class SetupServlet extends HttpServlet {

    private final StudentDao dao = new StudentDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        dao.createTableIfNotExists();
        resp.setContentType("text/plain");
        resp.getWriter().println("✅ Table 'students' ready!");
    }
}
