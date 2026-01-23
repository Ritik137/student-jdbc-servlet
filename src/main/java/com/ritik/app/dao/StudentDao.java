package com.ritik.app.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import com.ritik.app.model.Student;
import com.ritik.app.util.DBUtil;

public class StudentDao {

    public void createTableIfNotExists() {
        String sql = """
            CREATE TABLE IF NOT EXISTS students (
              id INT PRIMARY KEY AUTO_INCREMENT,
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

        if (s.getName() == null || s.getName().trim().isEmpty()) {
            throw new IllegalArgumentException("Name is required");
        }

        String sql = """
            INSERT INTO students (name, email, password, phone, address, dob)
            VALUES (?, ?, ?, ?, ?, ?)
            """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps =
                 con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getPassword());
            ps.setString(4, s.getPhone());
            ps.setString(5, s.getAddress());
            ps.setString(6, s.getDob());

            ps.executeUpdate();

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1); // generated ID
            }
            return 0;

        } catch (Exception e) {
            throw new RuntimeException("Insert failed", e);
        }
    }
}
