package com.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.StudentEntity;
import com.exception.RecoredNotFoundException;
import com.model.StudentModel;
import com.repository.StudentRepository;

@Service
public class StudentService {

	@Autowired
	private StudentRepository repository;
	@Autowired
	private EmailService emailService;
	
	public void saveData(StudentEntity entity) {
		
		repository.save(entity);
		emailService.sendRegistrationMail(entity);
	}
	
	public List<StudentEntity> getAllDetails() {
		return repository.findAll();
	}
	
	public long gettotalStudent() {
		return repository.count();
	}
	
	public long getTodayCount() {
		
		return repository.countByDate(LocalDate.now());
	}
	
	public void deleteById(int id) {
		
		repository.deleteById(id);
	}
	
	public StudentEntity getDetails(int id) throws RecoredNotFoundException {
		
		return repository.findById(id).orElseThrow(()-> new RecoredNotFoundException());
	}
	
	public void updateStudent(StudentEntity updatedStudent) throws RecoredNotFoundException {

	    StudentEntity existingStudent =
	            repository.findById(updatedStudent.getId())
	                       .orElseThrow(() ->
	                           new RecoredNotFoundException());

	    existingStudent.setName(updatedStudent.getName());
	    existingStudent.setEmail(updatedStudent.getEmail());
	    existingStudent.setNumber(updatedStudent.getNumber());
	    existingStudent.setDob(updatedStudent.getDob());
	    existingStudent.setAddress(updatedStudent.getAddress());


	    repository.save(existingStudent);
	}
}


