package com.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.StudentEntity;
import com.model.StudentModel;

@Repository
public interface StudentRepository 
			extends JpaRepository<StudentEntity,Integer> {

	
	public long countByDate(LocalDate date);

}
