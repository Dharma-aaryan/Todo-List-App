<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String ctx = request.getContextPath(); // "/todo_app"
%>

<!DOCTYPE html>
<html>
<head>
  <title>Todo App | Home</title>
  <link rel="stylesheet" href="css/styles.css">

  <style>
    /* Page layout */
    .page {
      max-width: 1100px;
      margin: 34px auto 60px;
      padding: 0 20px;
    }

    /* Top nav */
    .topbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 16px;
    }
    .topbar .login-btn {
	  display: inline-flex;
	  align-items: center;
	  justify-content: center;
	  padding: 10px 18px;
	  border-radius: 12px;
	  font-weight: 600;
	  font-size: 14px;
	  text-decoration: none;
	  white-space: nowrap;

	  width: auto !important;
	  min-width: unset !important;
}
    .brand {
      display: flex;
      flex-direction: column;
      gap: 2px;
    }
    .brand-title {
      font-size: 20px;
      font-weight: 800;
      letter-spacing: 0.2px;
      margin: 0;
    }
    .brand-subtitle {
      margin: 0;
      opacity: 0.75;
      font-size: 13px;
    }

    /* Hero */
    .hero {
      display: grid;
      grid-template-columns: 1.2fr 0.8fr;
      gap: 16px;
      padding: 22px;
      border: 1px solid rgba(255,255,255,0.12);
      border-radius: 18px;
      background: rgba(255,255,255,0.04);
    }
    .hero h1 {
      margin: 0 0 8px 0;
      font-size: 30px;
      line-height: 1.15;
    }
    .hero p {
      margin: 0;
      opacity: 0.86;
      line-height: 1.55;
    }
    .hero-right {
      padding: 16px;
      border: 1px solid rgba(255,255,255,0.10);
      border-radius: 16px;
      background: rgba(255,255,255,0.03);
    }
    .hero-right h3 {
      margin: 0 0 10px 0;
      font-size: 15px;
    }
    .pill {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 8px 10px;
      border-radius: 999px;
      border: 1px solid rgba(255,255,255,0.12);
      background: rgba(255,255,255,0.02);
      margin: 6px 6px 0 0;
      font-size: 12px;
      opacity: 0.92;
    }

    /* Sections */
    .section {
      margin-top: 18px;
      padding: 18px;
      border: 1px solid rgba(255,255,255,0.10);
      border-radius: 18px;
      background: rgba(255,255,255,0.03);
    }
    .section h2 {
      margin: 0 0 10px 0;
      font-size: 16px;
    }
    .section p {
      margin: 0;
      opacity: 0.85;
      line-height: 1.55;
    }

    /* Feature grid */
    .grid {
      margin-top: 12px;
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 12px;
    }
    .card2 {
      padding: 16px;
      border: 1px solid rgba(255,255,255,0.12);
      border-radius: 16px;
      background: rgba(255,255,255,0.03);
    }
    .card2 h3 {
      margin: 0 0 8px 0;
      font-size: 14px;
    }
    .card2 ul {
      margin: 0;
      padding-left: 18px;
      opacity: 0.86;
      line-height: 1.55;
      font-size: 13px;
    }
    .card2 li { margin: 6px 0; }

    /* Steps */
    .steps {
      margin-top: 10px;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
    }
    .step {
      padding: 14px;
      border: 1px dashed rgba(255,255,255,0.18);
      border-radius: 16px;
      background: rgba(255,255,255,0.02);
    }
    .step-title {
      font-weight: 700;
      margin-bottom: 6px;
      font-size: 13px;
    }
    .mono {
      font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;
      font-size: 12px;
      opacity: 0.9;
      line-height: 1.5;
      background: rgba(0,0,0,0.18);
      border: 1px solid rgba(255,255,255,0.10);
      padding: 10px;
      border-radius: 14px;
      overflow-x: auto;
      margin-top: 8px;
      white-space: pre;
    }

    /* Responsiveness */
    @media (max-width: 900px) {
      .hero { grid-template-columns: 1fr; }
      .grid { grid-template-columns: 1fr; }
      .steps { grid-template-columns: 1fr; }
    }
  </style>
</head>

<body>
  <div class="page">

    <!-- Topbar -->
    <div class="topbar">
      <div class="brand">
        <p class="brand-title">Todo App</p>
        <p class="brand-subtitle">JSP • Servlets • Tomcat • MySQL • JDBC</p>
      </div>

      <!-- Only Login button at top right -->
      <a class="btn login-btn" href="<%= ctx %>/login.jsp">Login</a>
    </div>

    <!-- Hero -->
    <div class="hero">
      <div>
        <h1>Task management built on a simple, production-style web workflow</h1>
        <p>
          This is a minimal end-to-end Todo application where users authenticate, create tasks,
          update task status, and manage their work — with all data stored in a relational database.
          The project is intentionally built using core Java web fundamentals (JSP + Servlets) to
          closely mirror real-world enterprise patterns: session-based auth, server-side rendering,
          and clean CRUD endpoints.
        </p>

        <div style="margin-top: 12px;">
          <span class="pill">Login → Session created</span>
          <span class="pill">Todos scoped by user_id</span>
          <span class="pill">Servlet CRUD routes</span>
          <span class="pill">MySQL persistence</span>
        </div>
      </div>

      <div class="hero-right">
        <h3>Core Tech Stack</h3>
        <div class="pill">Frontend: JSP + CSS</div>
        <div class="pill">Backend: Jakarta Servlets</div>
        <div class="pill">Server: Apache Tomcat 10</div>
        <div class="pill">Database: MySQL (todo_app)</div>
        <div class="pill">Data Access: JDBC + PreparedStatement</div>
        <div class="pill">Auth: HttpSession</div>

        <div style="margin-top: 12px; opacity:0.85; font-size: 13px; line-height:1.5;">
          Workflow: login/register → dashboard loads todos → add/toggle/delete via servlets → DB updates.
        </div>
      </div>
    </div>

    <!-- Features -->
    <div class="section">
      <h2>What this app does</h2>
      <div class="grid">
        <div class="card2">
          <h3>Authentication + Session Management</h3>
          <ul>
            <li>Users log in using username + password.</li>
            <li>Successful login sets <span class="mono" style="display:inline; padding:2px 6px;">userId</span> and <span class="mono" style="display:inline; padding:2px 6px;">username</span> in session.</li>
            <li>Dashboard access is protected via session checks.</li>
          </ul>
        </div>

        <div class="card2">
          <h3>CRUD for Todos</h3>
          <ul>
            <li>Add a todo (stored with user_id).</li>
            <li>Toggle completion status (open ↔ done).</li>
            <li>Delete a todo, scoped to the logged-in user.</li>
          </ul>
        </div>

        <div class="card2">
          <h3>Relational Data Design</h3>
          <ul>
            <li><b>users</b> table stores credentials + timestamps.</li>
            <li><b>todos</b> table stores tasks linked via <b>user_id</b>.</li>
            <li>SQL is parameterized to prevent injection.</li>
          </ul>
        </div>
      </div>
    </div>

    <!-- Workflow -->
    <div class="section">
      <h2>End-to-end workflow (how data moves)</h2>
      <div class="steps">
        <div class="step">
          <div class="step-title">1) Login</div>
          <p>
            User submits login form → LoginServlet validates credentials using MySQL →
            session is created → user is redirected to dashboard.
          </p>
        </div>

        <div class="step">
          <div class="step-title">2) Dashboard (Read)</div>
          <p>
            Dashboard reads the logged-in <b>userId</b> from session → queries todos →
            renders the list server-side using JSP.
          </p>
        </div>

        <div class="step">
          <div class="step-title">3) Todo Actions (Write)</div>
          <p>
            Add/Toggle/Delete actions post to servlets (e.g., <b>/todos/add</b>) →
            servlet performs DB write → redirects back to dashboard.
          </p>
        </div>

        <div class="step">
          <div class="step-title">4) Data Integrity</div>
          <p>
            All todo actions are scoped by <b>user_id</b> so users can only modify their own tasks.
            Each servlet verifies session before executing updates.
          </p>
        </div>
      </div>
    </div>

    <!-- GitHub / Setup -->
    <div class="section">
      <h2>Pull from GitHub and run locally (setup guide)</h2>
      <p>
        Once this project is pushed to GitHub, you can run it locally by cloning the repository,
        importing into Eclipse, configuring Tomcat, and creating the database schema. The steps below
        assume you already have Java 22, MySQL, and Tomcat installed.
      </p>

      <div class="mono" style="margin-top: 12px;">
1) Clone the repo
   git clone &lt;YOUR_GITHUB_REPO_URL&gt;
   cd &lt;repo-folder&gt;

2) Import into Eclipse
   File → Import → Existing Projects into Workspace
   Select the cloned repo folder → Finish

3) Add MySQL JDBC driver JAR to Build Path
   - Download mysql-connector-j-9.1.0.jar (or keep yours)
   - In Eclipse: Right-click project → Properties → Java Build Path → Libraries
     → Add External JARs → select mysql-connector-j-9.1.0.jar

4) Configure Tomcat in Eclipse
   Window → Preferences → Server → Runtime Environments → Add → Apache Tomcat v10
   Point to your Tomcat folder → Apply

5) Create the database + tables in MySQL
   CREATE DATABASE todo_app;
   USE todo_app;

   -- users table
   CREATE TABLE users (
     id INT AUTO_INCREMENT PRIMARY KEY,
     username VARCHAR(50) NOT NULL UNIQUE,
     password_hash VARCHAR(255) NOT NULL,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );

   -- todos table
   CREATE TABLE todos (
     id INT AUTO_INCREMENT PRIMARY KEY,
     user_id INT NOT NULL,
     title VARCHAR(255) NOT NULL,
     is_done TINYINT(1) NOT NULL DEFAULT 0,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
     INDEX (user_id)
   );

6) Run the project
   Start Tomcat from the Servers tab → Visit:
   http://localhost:8080/todo_app/
      </div>

      <p style="margin-top:12px;">
        Notes: If your MySQL root password is not blank, update the DB credentials inside your servlets (and/or centralize them later).
        Also ensure your servlet routes match <b>todo_app</b> context path.
      </p>
    </div>

  </div>
</body>
</html>
