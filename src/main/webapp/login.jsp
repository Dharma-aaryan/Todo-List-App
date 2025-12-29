<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  // Optional: show success message after registration
  String registered = request.getParameter("registered");

  // Existing: login error flag
  String error = request.getParameter("error");

  // Optional: prefill username after registration (or if passed in)
  String u = request.getParameter("u");
%>
<!DOCTYPE html>
<html>
<head>
  <title>Login | Todo App</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <div class="card">
    <h1>Welcome back</h1>
    <p class="subtitle">Log in to manage your tasks.</p>

    <% if ("1".equals(registered)) { %>
      <div class="alert alert-success">
        Account created successfully. Please log in.
      </div>
    <% } %>

    <% if (error != null) { %>
      <div class="alert alert-error">
        Invalid username or password. Please try again.
      </div>
    <% } %>

    <form method="post" action="login">
      <div class="form-group">
        <label for="username">Username</label>
        <input
          id="username"
          name="username"
          type="text"
          placeholder="Enter your username"
          required
          value="<%= (u != null ? u : "") %>"
        />
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <input
          id="password"
          name="password"
          type="password"
          placeholder="Enter your password"
          required
        />
      </div>

      <button class="btn" type="submit">Log In</button>

      <div class="row">
        <a class="link" href="register.jsp">Create an account</a>
        <a class="link" href="index.jsp">Back to home</a>
      </div>
    </form>
  </div>
</body>
</html>
