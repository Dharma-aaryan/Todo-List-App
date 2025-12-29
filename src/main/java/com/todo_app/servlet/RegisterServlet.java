package com.todo_app.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.todo_app.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
  private static final long serialVersionUID = 1L;

  private static final String DB_URL = "jdbc:mysql://localhost:3306/todo_app";
  private static final String DB_USER = "root";
  private static final String DB_PASSWORD = "";

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String confirm = request.getParameter("confirm_password");

    if (username == null || password == null || confirm == null ||
        username.isBlank() || password.isBlank() || confirm.isBlank()) {
      response.sendRedirect(request.getContextPath() + "/register.jsp?error=1");
      return;
    }

    username = username.trim();

    // Basic confirm check
    if (!password.equals(confirm)) {
      response.sendRedirect(request.getContextPath() + "/register.jsp?error=1&u=" + urlEncode(username));
      return;
    }

    // Load driver
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
      e.printStackTrace();
      response.sendRedirect(request.getContextPath() + "/register.jsp?error=3");
      return;
    }

    String checkSql = "SELECT id FROM users WHERE username = ? LIMIT 1";
    String insertSql = "INSERT INTO users (username, password_hash) VALUES (?, ?)";

    try (Connection conn = java.sql.DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {

      // 1) Check if username exists
      try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
        ps.setString(1, username);
        try (ResultSet rs = ps.executeQuery()) {
          if (rs.next()) {
            response.sendRedirect(request.getContextPath() + "/register.jsp?error=2&u=" + urlEncode(username));
            return;
          }
        }
      }

      // 2) Insert user
      String hash = PasswordUtil.sha256(password);

      try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
        ps.setString(1, username);
        ps.setString(2, hash);
        ps.executeUpdate();
      }
      
      response.sendRedirect(request.getContextPath() + "/login.jsp?registered=1&u=" + urlEncode(username));

    } catch (Exception e) {
      e.printStackTrace();
      response.sendRedirect(request.getContextPath() + "/register.jsp?error=3");
    }
  }

  private String urlEncode(String s) {
    try {
      return java.net.URLEncoder.encode(s, "UTF-8");
    } catch (Exception e) {
      return "";
    }
  }
}
