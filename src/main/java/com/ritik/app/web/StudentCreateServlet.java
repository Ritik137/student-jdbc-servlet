package com.ritik.app.web;

import java.io.IOException;

import com.ritik.app.dao.StudentDao;
import com.ritik.app.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/student/create")    // URL mapping yahi se ho gyi
public class StudentCreateServlet extends HttpServlet {

    private final StudentDao dao = new StudentDao();

    @Override
    public void init() {
        dao.createTableIfNotExists();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

//        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String dob = req.getParameter("dob");

        Student student = new Student();
//        student.setId(id);
        student.setName(name);
        student.setEmail(email);
        student.setPassword(password);
        student.setPhone(phone);
        student.setAddress(address);
        student.setDob(dob);

        try {
            int rows = dao.insert(student);
            req.setAttribute("rows", rows);
            req.getRequestDispatcher("/success.jsp").forward(req, resp);

        } catch (Exception e) {
        	e.printStackTrace();
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }

    }
}
