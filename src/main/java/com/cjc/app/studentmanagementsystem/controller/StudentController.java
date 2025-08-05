package com.cjc.app.studentmanagementsystem.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cjc.app.studentmanagementsystem.model.Student;
import com.cjc.app.studentmanagementsystem.service.StudentService;

@Controller
public class StudentController {

	@Autowired
	StudentService studentservice;
	
	
	
	
	@RequestMapping(value="/")
	public String studentlog() {
		
		System.out.println("in sid the Studentlog -controller");
		
		
		return"index";
	}
	
	@RequestMapping(value="/log")
	public String loginStudent() {
		System.out.println("in side login request called");
		return"login";
	}
	@RequestMapping(value="/reg")
	public String regpage() {
		System.out.println("in side the register page called");
		
		return"register";
	}
	
	@RequestMapping(value="/register")
	public String registerStudent(@ModelAttribute Student student) {
		System.out.println("in side the register submit");
		
		studentservice.saveStudent(student);
		System.out.println(student);
		return"index";
	}
	
	@RequestMapping(value="/login")
	public String adminLogin(@RequestParam String username,@RequestParam String password,Model model) {
	System.out.println("Admin Login Page Call");
	System.out.println(username +":"+password);
	boolean logincheck=studentservice.logincheck(username, password);
	if(logincheck) {
	 List<Student> student=studentservice.getStudents();
		model.addAttribute("data", student);
		return "succses";
	}
	return "index";
	}
	@RequestMapping(value="/delete")
	public String delelteStudent(@RequestParam int rollno,Model model) {
		System.out.println("delete data Called ");
		List<Student>stulist=studentservice.deleteStudent(rollno);
		model.addAttribute("data", stulist);
		
		return"succses";
	}
	@RequestMapping(value="/update")
	public String updateStudent(@RequestParam int rollno,Model model) {
		System.out.println("update Data called");
	Student student	=studentservice.getstudent(rollno);
		model.addAttribute("stu", student);
		
		return"update";
	}
	@RequestMapping(value="/edit")
	public String editStudent(@ModelAttribute Student student,Model model) {
		
	List<Student> students=studentservice.editStudent(student);
		model.addAttribute("data", students);
		return"succses";
	}
	
}
