package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.exception.RecoredNotFoundException;
import com.service.StudentService;

@Controller
public class SearchDetailsController {
	
	@Autowired
	private StudentService service;


	// 1. Open search page initially
	@RequestMapping(path = "/searchStudent")
	public String getSearchPage() {

	    return "SearchDetails";
	}


	// 2. Search student using ID
	@RequestMapping(path = "/searchStudent", method = RequestMethod.GET, params = "id")
	public String searchStudent(@RequestParam int id, Model model) throws RecoredNotFoundException {

	    model.addAttribute("studentDetails", service.getDetails(id));

	    model.addAttribute("searchAttempted", true);

	    return "SearchDetails";
	}

	
}
