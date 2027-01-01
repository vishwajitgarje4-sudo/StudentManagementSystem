package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.service.StudentService;

@Controller
public class HomeController {
	
	@Autowired
	private StudentService service;

	@RequestMapping("/")
	public String homePage(Model model) {
		
		model.addAttribute("totalStudents",service.gettotalStudent());
		model.addAttribute("todayRegistrations",service.getTodayCount());
		return "Home";
	}
}
