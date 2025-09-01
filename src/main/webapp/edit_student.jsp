<%@ page import="com.studentmvc.model.Student" %>
<%@ include file="partials/header.jsp" %>
<body>
<div class="container mt-5 col-md-6 offset-md-3">
  <h2 class="mb-4 text-center">Edit Student</h2>
  <form action="StudentController?action=update" method="post" class="border p-4 shadow rounded bg-light">
    <input type="hidden" name="id" value="<%= ((Student)request.getAttribute("student")).getId() %>" />
    <div class="mb-3">
      <label for="name" class="form-label fw-semibold">Name</label>
      <input type="text" id="name" name="name" class="form-control" 
             value="<%= ((Student)request.getAttribute("student")).getName() %>" required />
    </div>
    <div class="mb-3">
      <label for="rollNumber" class="form-label fw-semibold">Roll Number</label>
      <input type="text" id="rollNumber" name="rollNumber" class="form-control" 
             value="<%= ((Student)request.getAttribute("student")).getRollNumber() %>" required />
    </div>
    <button type="submit" class="btn btn-success w-100">Update Student</button>
  </form>
</div>
<%@ include file="partials/footer.jsp" %>
