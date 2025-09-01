<%@ page import="java.util.List" %>
<%@ page import="com.studentmvc.model.Student" %>
<%@ include file="partials/header.jsp" %>
<body>
<div class="container mt-5">
  <h2 class="mb-4 text-center">All Students</h2>
  <table class="table table-bordered table-hover table-responsive rounded shadow-sm bg-light">
    <thead class="table-primary">
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Roll Number</th>
        <th style="width: 130px;">Actions</th>
      </tr>
    </thead>
    <tbody>
      <%
        List<Student> students = (List<Student>) request.getAttribute("students");
        if (students != null && !students.isEmpty()) {
          for (Student s : students) {
      %>
      <tr>
        <td><%= s.getId() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getRollNumber() %></td>
        <td>
          <a href="StudentController?action=editForm&id=<%= s.getId() %>" class="btn btn-sm btn-outline-primary me-2" title="Edit">
            <i class="bi bi-pencil-square"></i>
          </a>
          <a href="StudentController?action=delete&id=<%= s.getId() %>" 
             class="btn btn-sm btn-outline-danger" title="Delete"
             onclick="return confirm('Are you sure you want to delete this student?');">
            <i class="bi bi-trash"></i>
          </a>
        </td>
      </tr>
      <% } } else { %>
      <tr>
        <td colspan="4" class="text-center fst-italic">No students found.</td>
      </tr>
      <% } %>
    </tbody>
  </table>
</div>
<%@ include file="partials/footer.jsp" %>
