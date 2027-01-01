package com.controller;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.entity.StudentEntity;
import com.model.StudentModel;
import com.service.StudentService;

@Controller
public class AddDetailsController {
	
	@Autowired
	private StudentService service;

	@RequestMapping("/addStudent")
	public String getRegistartionPage() {
		return"Registartion";
	}
	
	@RequestMapping(path = "/saveStudent", method = RequestMethod.POST)
	public String addDetails(@ModelAttribute StudentEntity entity,Model model) {
		
		
			entity.setDate(LocalDate.now());
	
		
		service.saveData(entity);
		
		model.addAttribute("msg","Registartion Done SuccessFully");
		
		return "SuccessMsg";
	}
}
