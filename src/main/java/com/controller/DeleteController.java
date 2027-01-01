package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.service.StudentService;

@Controller
public class DeleteController {
	
	@Autowired
	private StudentService service;

	@RequestMapping("/deleteStudent")
	public String deleteRecorde(@RequestParam int id,Model model ) {
		
		service.deleteById(id);
		
		model.addAttribute("msg","Details Deleted Sucessfully");
		
		return "SuccessMsg";
	}
}
