package com.studentmvc.controller;

import com.studentmvc.dao.StudentDAO;
import com.studentmvc.model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class StudentController extends HttpServlet {
  private static final long serialVersionUID = 1L;
  private StudentDAO dao = new StudentDAO();

  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    String action = request.getParameter("action");
    if ("addForm".equals(action)) {
      request.getRequestDispatcher("add_student.jsp").forward(request, response);
    } else if ("viewAll".equals(action)) {
      List<Student> students = dao.getAllStudents();
      request.setAttribute("students", students);
      request.getRequestDispatcher("view_student.jsp").forward(request, response);
    } else if ("editForm".equals(action)) {
      int id = Integer.parseInt(request.getParameter("id"));
      Student s = dao.getStudent(id);
      request.setAttribute("student", s);
      request.getRequestDispatcher("edit_student.jsp").forward(request, response);
    } else if ("delete".equals(action)) {
      int id = Integer.parseInt(request.getParameter("id"));
      dao.deleteStudent(id);
      response.sendRedirect("StudentController?action=viewAll");
    } else {
      request.getRequestDispatcher("index.jsp").forward(request, response);
    }
  }

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    String action = request.getParameter("action");
    if ("add".equals(action)) {
      String name = request.getParameter("name");
      String rollNumber = request.getParameter("rollNumber");
      dao.addStudent(new Student(name, rollNumber));
      response.sendRedirect("StudentController?action=viewAll");
    } else if ("update".equals(action)) {
      int id = Integer.parseInt(request.getParameter("id"));
      String name = request.getParameter("name");
      String rollNumber = request.getParameter("rollNumber");
      Student student = dao.getStudent(id);
      student.setName(name);
      student.setRollNumber(rollNumber);
      dao.updateStudent(student);
      response.sendRedirect("StudentController?action=viewAll");
    }
  }
}
