package com.ritik.app.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;

import com.ritik.app.model.Student;
import com.ritik.app.util.DBUtil;

public class StudentDao {

    public void createTableIfNotExists() {
        String sql = """
            CREATE TABLE IF NOT EXISTS students (
              id INT PRIMARY KEY,
              name VARCHAR(100) NOT NULL,
              email VARCHAR(120) NOT NULL UNIQUE,
              password VARCHAR(200) NOT NULL,
              phone VARCHAR(20),
              address VARCHAR(255),
              dob VARCHAR(20)
            )
            """;

        try (Connection con = DBUtil.getConnection();
             Statement st = con.createStatement()) {

            st.execute(sql);

        } catch (Exception e) {
            throw new RuntimeException("Table create failed", e);
        }
    }

    public int insert(Student s) {
        String sql = """
            INSERT INTO students (id, name, email, password, phone, address, dob)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, s.getId());
            ps.setString(2, s.getName());
            ps.setString(3, s.getEmail());
            ps.setString(4, s.getPassword());
            ps.setString(5, s.getPhone());
            ps.setString(6, s.getAddress());
            ps.setString(7, s.getDob());

            return ps.executeUpdate();

        } catch (Exception e) {
            throw new RuntimeException("Insert failed", e);
        }
    }
}
