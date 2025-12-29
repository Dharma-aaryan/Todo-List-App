package com.todo_app.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
  private static final long serialVersionUID = 1L;

  private static final String DB_URL = "jdbc:mysql://localhost:3306/todo_app";
  private static final String DB_USER = "root";
  private static final String DB_PASSWORD = "";

  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    Integer userId = (Integer) request.getSession().getAttribute("userId");
    if (userId == null) {
      response.sendRedirect("login.jsp");
      return;
    }

    List<Map<String, Object>> todos = new ArrayList<>();

    String sql = "SELECT id, title, is_done FROM todos WHERE user_id = ? ORDER BY created_at DESC";

    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
      throw new ServletException(e);
    }

    try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
         PreparedStatement ps = conn.prepareStatement(sql)) {

      ps.setInt(1, userId);

      try (ResultSet rs = ps.executeQuery()) {
        while (rs.next()) {
          Map<String, Object> row = new HashMap<>();
          row.put("id", rs.getInt("id"));
          row.put("title", rs.getString("title"));
          row.put("is_done", rs.getInt("is_done") == 1);
          todos.add(row);
        }
      }

    } catch (SQLException e) {
      throw new ServletException(e);
    }

    request.setAttribute("todos", todos);
    request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
  }
}
