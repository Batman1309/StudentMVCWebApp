<%@ include file="partials/header.jsp" %>
<body>
<div class="container-fluid bg-primary text-white py-5" style="background: linear-gradient(45deg, #007bff, #0056b3);">
  <div class="container text-center">
    <h1 class="display-3 fw-bold mb-3">Student Information Management</h1>
    <p class="lead mb-5">Manage student records efficiently and effortlessly</p>
    <a href="StudentController?action=addForm" class="btn btn-light btn-lg mx-2">
      <i class="bi bi-person-plus-fill"></i> Add Student
    </a>
    <a href="StudentController?action=viewAll" class="btn btn-light btn-lg mx-2">
      <i class="bi bi-people-fill"></i> View All Students
    </a>
  </div>
</div>
<%@ include file="partials/footer.jsp" %>
