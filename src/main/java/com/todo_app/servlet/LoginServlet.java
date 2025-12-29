package com.todo_app.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.todo_app.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
  private static final long serialVersionUID = 1L;

  private static final String DB_URL = "jdbc:mysql://localhost:3306/todo_app";
  private static final String DB_USER = "root";
  private static final String DB_PASSWORD = "";

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    String usernameRaw = request.getParameter("username");
    String password = request.getParameter("password");

    // Always use context path for redirects (important for /todo_app)
    String ctx = request.getContextPath(); // e.g., "/todo_app"

    System.out.println("LOGIN: reached doPost");
    System.out.println("LOGIN: usernameRaw=[" + usernameRaw + "]");
    System.out.println("LOGIN: passwordProvided=" + (password != null && !password.isBlank()));

    if (usernameRaw == null || password == null || usernameRaw.isBlank() || password.isBlank()) {
      System.out.println("LOGIN: FAIL (blank username/password) -> redirect login.jsp?error=1");
      response.sendRedirect(ctx + "/login.jsp?error=1");
      return;
    }

    String username = usernameRaw.trim();
    String inputHash = PasswordUtil.sha256(password);

    System.out.println("LOGIN: usernameTrimmed=[" + username + "]");
    System.out.println("LOGIN: inputHash=[" + inputHash + "]");

    String sql = "SELECT id, username, password_hash FROM users WHERE username = ? LIMIT 1";

    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
      e.printStackTrace();
      response.sendRedirect(ctx + "/login.jsp?error=1");
      return;
    }

    try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
         PreparedStatement ps = conn.prepareStatement(sql)) {

      ps.setString(1, username);

      try (ResultSet rs = ps.executeQuery()) {
        if (!rs.next()) {
          System.out.println("LOGIN: FAIL (user not found) -> redirect login.jsp?error=1");
          response.sendRedirect(ctx + "/login.jsp?error=1");
          return;
        }

        int userId = rs.getInt("id");
        String dbUsername = rs.getString("username");
        String storedHash = rs.getString("password_hash");

        System.out.println("LOGIN: DB user found id=" + userId + ", username=[" + dbUsername + "]");
        System.out.println("LOGIN: storedHash=[" + storedHash + "]");
        System.out.println("LOGIN: storedLen=" + (storedHash == null ? -1 : storedHash.length()));

        if (storedHash == null || !storedHash.equals(inputHash)) {
          System.out.println("LOGIN: FAIL (hash mismatch) -> redirect login.jsp?error=1");
          response.sendRedirect(ctx + "/login.jsp?error=1");
          return;
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("userId", userId);
        session.setAttribute("username", dbUsername);

        System.out.println("LOGIN: SUCCESS -> redirect dashboard.jsp");
        response.sendRedirect(ctx + "/dashboard");

      }

    } catch (Exception e) {
      e.printStackTrace();
      response.sendRedirect(ctx + "/login.jsp?error=1");
    }
  }
}
