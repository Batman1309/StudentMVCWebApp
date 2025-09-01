package com.studentmvc.model;

import javax.persistence.*;

@Entity
@Table(name = "students")
public class Student {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private int id;

  @Column(name = "name")
  private String name;

  @Column(name = "rollNumber")
  private String rollNumber;

  public Student() {}

  public Student(String name, String rollNumber) {
    this.name = name;
    this.rollNumber = rollNumber;
  }

  public int getId() { return id; }
  public String getName() { return name; }
  public String getRollNumber() { return rollNumber; }
  public void setId(int id) { this.id = id; }
  public void setName(String name) { this.name = name; }
  public void setRollNumber(String rollNumber) { this.rollNumber = rollNumber; }
}
