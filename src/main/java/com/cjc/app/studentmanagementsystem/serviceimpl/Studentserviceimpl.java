package com.cjc.app.studentmanagementsystem.serviceimpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cjc.app.studentmanagementsystem.LoginPasswordset.LoginCradation;
import com.cjc.app.studentmanagementsystem.model.Student;
import com.cjc.app.studentmanagementsystem.repositary.StudentRepositary;
import com.cjc.app.studentmanagementsystem.service.StudentService;

@Service
public class Studentserviceimpl implements StudentService{

	@Autowired
	StudentRepositary studentrepositary;
	
	
	@Override
	public void saveStudent(Student student) {
		System.out.println("in side the service layer");
	studentrepositary.save(student);
		System.out.println(student);
	
	}


	@Override
	public boolean logincheck(String username, String password) {
		
		//Logic raid
		if(LoginCradation.USSER.equalsIgnoreCase(username)&& LoginCradation.PASS.equals(password))
		{
			return true;
		}
		return false;
	}


	@Override
	public List<Student> getStudents() {
		List<Student>students=(List<Student>)studentrepositary.findAll();
		
		return students;
	}


	@Override
	public List<Student> deleteStudent(int rollno) {
		
         studentrepositary.deleteById(rollno);
		return getStudents();
	}


	@Override
	public Student getstudent(int rollno) {
		
	Student student	=studentrepositary.findById(rollno).get();
		return student;
	}


	@Override
	public List<Student> editStudent(Student student) {
		
		studentrepositary.save(student);
		return getStudents();
	}


	

	
}
