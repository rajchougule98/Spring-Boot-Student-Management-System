package com.cjc.app.studentmanagementsystem.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cjc.app.studentmanagementsystem.model.Student;

@Service
public interface StudentService {

	public void saveStudent(Student student);
	public boolean logincheck(String username, String password);
	public List<Student> getStudents();
	public List<Student> deleteStudent(int rollno);
	public Student getstudent(int rollno);
	public List<Student> editStudent(Student student);
	







}
