<%@ include file="partials/header.jsp" %>
<body>
<div class="container mt-5 col-md-6 offset-md-3">
  <h2 class="mb-4 text-center">Add New Student</h2>
  <form action="StudentController?action=add" method="post" class="border p-4 shadow rounded bg-light">
    <div class="mb-3">
      <label for="name" class="form-label fw-semibold">Name</label>
      <input type="text" id="name" name="name" class="form-control" placeholder="Enter student name" required />
    </div>
    <div class="mb-3">
      <label for="rollNumber" class="form-label fw-semibold">Roll Number</label>
      <input type="text" id="rollNumber" name="rollNumber" class="form-control" placeholder="Enter roll number" required />
    </div>
    <button type="submit" class="btn btn-primary w-100">Add Student</button>
  </form>
</div>
<%@ include file="partials/footer.jsp" %>
