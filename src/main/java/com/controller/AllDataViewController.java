package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.service.StudentService;

@Controller
public class AllDataViewController {

	@Autowired
	private StudentService service;
	
	@RequestMapping("/viewStudents")
	public String getAllData(Model model) {
		model.addAttribute("students",service.getAllDetails());
		return "DisplayAllData";
	}
}
