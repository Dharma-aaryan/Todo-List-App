<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String error = request.getParameter("error");
  String u = request.getParameter("u"); // optional prefill
%>
<!DOCTYPE html>
<html>
<head>
  <title>Register | Todo App</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <div class="card">
    <h1>Create Account</h1>

    <% if ("1".equals(error)) { %>
      <p class="error">Please fill all fields.</p>
    <% } else if ("2".equals(error)) { %>
      <p class="error">Username already exists. Try a different one.</p>
    <% } else if ("3".equals(error)) { %>
      <p class="error">Something went wrong. Please try again.</p>
    <% } %>

    <form method="post" action="<%= request.getContextPath() %>/register">
      <label>Username</label>
      <input type="text" name="username" maxlength="50" required value="<%= (u != null ? u : "") %>"/>

      <label>Password</label>
      <input type="password" name="password" required />

      <label>Confirm Password</label>
      <input type="password" name="confirm_password" required />

      <button type="submit" class="btn">Create Account</button>
    </form>

    <div class="row" style="margin-top: 12px;">
      <a class="link" href="<%= request.getContextPath() %>/login.jsp">Already have an account?</a>
    </div>
  </div>
</body>
</html>
