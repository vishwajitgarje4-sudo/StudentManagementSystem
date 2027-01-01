package com.entity;

import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;

@Entity
@Table(name="Student_Data")
@Data
public class StudentEntity {

	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE)
	@Column(name="S_Id")
	private int id;
	@Column(name="S_Name")
	private String name;
	@Column(name="S_Email")
	private String email;
	@Column(name="S_Number")
	private long number;
	@Column(name="S_DOB")
	private String dob;
	@Column(name="S_Address")
	private String address;
	@Column(name="S_JoinDate")
	private LocalDate date;
	
}
