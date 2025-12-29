<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>

<%
  // Auth check
  Object usernameObj = session.getAttribute("username");
  Object userIdObj = session.getAttribute("userId");

  if (usernameObj == null || userIdObj == null) {
    response.sendRedirect("login.jsp");
    return;
  }

  String username = String.valueOf(usernameObj);
  int userId = (int) userIdObj;

  String ctx = request.getContextPath(); // "/todo_app"

  // DB config
  final String DB_URL = "jdbc:mysql://localhost:3306/todo_app";
  final String DB_USER = "root";
  final String DB_PASSWORD = "";

  boolean loadOk = true;
  String loadErrorMsg = null;

  Connection conn = null;
  PreparedStatement ps = null;
  ResultSet rs = null;

  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

    ps = conn.prepareStatement(
      "SELECT id, title, is_done, created_at " +
      "FROM todos " +
      "WHERE user_id = ? " +
      "ORDER BY is_done ASC, created_at DESC"
    );
    ps.setInt(1, userId);
    rs = ps.executeQuery();

  } catch (Exception e) {
    loadOk = false;
    loadErrorMsg = e.getMessage();
    e.printStackTrace();
  }
%>

<!DOCTYPE html>
<html>
<head>
  <title>Dashboard | Todo App</title>
  <link rel="stylesheet" href="css/styles.css">
  <style>
    /* Dashboard layout (scoped to this page) */
    .page-shell{
      max-width: 1100px;
      margin: 0 auto;
      padding: 28px 18px 60px;
    }

    .topbar{
      display:flex;
      align-items:center;
      justify-content:space-between;
      gap: 16px;
      margin-bottom: 18px;
      padding-bottom: 16px;
      border-bottom: 1px solid rgba(255,255,255,0.12);
    }

    .brand{
      display:flex;
      flex-direction:column;
      gap: 4px;
      min-width: 0;
    }

    .brand h1{
      margin: 0;
      font-size: 28px;
      line-height: 1.15;
    }

    .brand .sub{
      margin: 0;
      opacity: 0.85;
      font-size: 14px;
      line-height: 1.4;
    }

    .actions{
      display:flex;
      align-items:center;
      gap: 10px;
      flex-wrap: wrap;
    }

    .actions a{
      text-decoration:none;
    }

    .grid{
      display:grid;
      grid-template-columns: 360px 1fr;
      gap: 18px;
      align-items:start;
      margin-top: 18px;
    }

    .panel{
      background: rgba(255,255,255,0.06);
      border: 1px solid rgba(255,255,255,0.10);
      border-radius: 16px;
      padding: 16px;
    }

    .panel h2{
      margin: 0 0 10px 0;
      font-size: 16px;
      letter-spacing: 0.2px;
    }

    .muted{
      opacity: 0.8;
      font-size: 13px;
      line-height: 1.4;
      margin: 0 0 12px 0;
    }

    .todo-list{
      display:flex;
      flex-direction:column;
      gap: 10px;
    }

    .todo-item{
      display:flex;
      justify-content:space-between;
      align-items:flex-start;
      gap: 12px;
      padding: 12px;
      border-radius: 14px;
      border: 1px solid rgba(255,255,255,0.10);
      background: rgba(255,255,255,0.04);
    }

    .todo-title{
      font-weight: 600;
      margin: 0;
    }

    .todo-meta{
      margin-top: 6px;
      font-size: 12px;
      opacity: 0.75;
    }

    .todo-actions{
      display:flex;
      gap: 8px;
      flex-wrap: wrap;
      justify-content:flex-end;
      min-width: 180px;
    }

    .btn-secondary{
      background: transparent;
      border: 1px solid rgba(255,255,255,0.18);
    }

    .btn-danger{
      background: transparent;
      border: 1px solid rgba(255,0,0,0.35);
    }

    .pill{
      display:inline-flex;
      align-items:center;
      gap: 6px;
      padding: 6px 10px;
      border-radius: 999px;
      border: 1px solid rgba(255,255,255,0.12);
      background: rgba(255,255,255,0.05);
      font-size: 12px;
      opacity: 0.9;
      white-space: nowrap;
    }

    .pill-dot{
      width: 8px;
      height: 8px;
      border-radius: 99px;
      background: rgba(0,191,255,0.9); /* matches your accent-ish */
    }

    .empty{
      padding: 14px;
      border-radius: 14px;
      border: 1px dashed rgba(255,255,255,0.20);
      opacity: 0.85;
    }

    @media (max-width: 900px){
      .grid{
        grid-template-columns: 1fr;
      }
      .todo-actions{
        min-width: 0;
        justify-content:flex-start;
      }
    }
  </style>
</head>
<body>

  <div class="page-shell">

    <!-- Top Bar -->
    <div class="topbar">
      <div class="brand">
        <h1>Todo Dashboard</h1>
        <p class="sub">Welcome, <strong><%= username %></strong>. Manage your tasks and stay on track.</p>
      </div>

      <div class="actions">
        <span class="pill">
          <span class="pill-dot"></span>
          Logged in
        </span>
        <a class="link" href="index.jsp">Home</a>
        <a class="link" href="logout.jsp">Logout</a>
      </div>
    </div>

    <%
      if (!loadOk) {
    %>
      <div class="alert alert-error">
        Something went wrong loading your todos. Please check server logs.
        <div style="margin-top:8px; font-size:12px; opacity:0.85;">
          Error: <%= (loadErrorMsg == null ? "Unknown error" : loadErrorMsg) %>
        </div>
      </div>
    <%
      }
    %>

    <!-- Main Grid -->
    <div class="grid">

      <!-- Left: Add Todo -->
      <div class="panel">
        <h2>Add a new todo</h2>
        <p class="muted">Create a task and track completion. Keep titles short and actionable.</p>

        <form method="post" action="<%= ctx %>/todos/add">
          <div class="form-group">
            <label for="title">Todo Title</label>
            <input
              id="title"
              name="title"
              type="text"
              placeholder="e.g., Submit rent, Call mom, Gym at 6"
              required
            />
          </div>

          <button class="btn" type="submit" style="width:100%;">Add Todo</button>
        </form>
      </div>

      <!-- Right: Todo List -->
      <div class="panel">
        <h2>Your todos</h2>
        <p class="muted">Toggle status or delete tasks when you no longer need them.</p>

        <div class="todo-list">
          <%
            if (loadOk) {
              boolean hasAny = false;

              while (rs != null && rs.next()) {
                hasAny = true;

                int todoId = rs.getInt("id");
                String title = rs.getString("title");
                boolean isDone = rs.getInt("is_done") == 1;
          %>

            <div class="todo-item">
              <div style="flex:1;">
                <p class="todo-title" style="<%= isDone ? "text-decoration:line-through; opacity:0.75;" : "" %>">
                  <%= title %>
                </p>
                <div class="todo-meta">
                  Status: <strong><%= isDone ? "Done" : "Open" %></strong>
                </div>
              </div>

              <div class="todo-actions">
                <form method="post" action="<%= ctx %>/todos/toggle" style="margin:0;">
                  <input type="hidden" name="id" value="<%= todoId %>" />
                  <button class="btn btn-secondary" type="submit">
                    <%= isDone ? "Mark Open" : "Mark Done" %>
                  </button>
                </form>

                <form method="post" action="<%= ctx %>/todos/delete" style="margin:0;"
                      onsubmit="return confirm('Delete this todo?');">
                  <input type="hidden" name="id" value="<%= todoId %>" />
                  <button class="btn btn-danger" type="submit">Delete</button>
                </form>
              </div>
            </div>

          <%
              } // end while

              if (!hasAny) {
          %>
                <div class="empty">No todos yet. Add your first task.</div>
          <%
              }
            } // end loadOk
          %>
        </div>
      </div>

    </div>
  </div>

</body>
</html>

<%
  // Close resources
  try { if (rs != null) rs.close(); } catch (Exception ignored) {}
  try { if (ps != null) ps.close(); } catch (Exception ignored) {}
  try { if (conn != null) conn.close(); } catch (Exception ignored) {}
%>
