package com.todo_app.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/todos/toggle")
public class TodoToggleServlet extends HttpServlet {
  private static final long serialVersionUID = 1L;

  private static final String DB_URL = "jdbc:mysql://localhost:3306/todo_app";
  private static final String DB_USER = "root";
  private static final String DB_PASSWORD = "";

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    String ctx = request.getContextPath();
    HttpSession session = request.getSession(false);

    if (session == null || session.getAttribute("userId") == null) {
      response.sendRedirect(ctx + "/login.jsp");
      return;
    }

    int userId = (int) session.getAttribute("userId");
    String idRaw = request.getParameter("id");

    if (idRaw == null || idRaw.isBlank()) {
      response.sendRedirect(ctx + "/dashboard?error=badid");
      return;
    }

    int todoId;
    try {
      todoId = Integer.parseInt(idRaw.trim());
    } catch (NumberFormatException nfe) {
      response.sendRedirect(ctx + "/dashboard?error=badid");
      return;
    }

    
    String sql = "UPDATE todos "
               + "SET is_done = CASE WHEN is_done = 1 THEN 0 ELSE 1 END "
               + "WHERE id = ? AND user_id = ?";

    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
      e.printStackTrace();
      response.sendRedirect(ctx + "/dashboard?error=dbdriver");
      return;
    }

    try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
         PreparedStatement ps = conn.prepareStatement(sql)) {

      ps.setInt(1, todoId);
      ps.setInt(2, userId);
      ps.executeUpdate();

      response.sendRedirect(ctx + "/dashboard");

    } catch (Exception e) {
      e.printStackTrace();
      response.sendRedirect(ctx + "/dashboard?error=dberror");
    }
  }
}
