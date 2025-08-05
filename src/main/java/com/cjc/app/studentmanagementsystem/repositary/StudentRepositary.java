package com.cjc.app.studentmanagementsystem.repositary;

import org.springframework.data.repository.CrudRepository;

import com.cjc.app.studentmanagementsystem.model.Student;

public interface StudentRepositary extends CrudRepository<Student, Integer> {

}
