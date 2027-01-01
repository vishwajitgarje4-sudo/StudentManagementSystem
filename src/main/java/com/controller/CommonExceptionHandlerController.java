package com.controller;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import com.exception.RecoredNotFoundException;

@ControllerAdvice
public class CommonExceptionHandlerController {

	@ExceptionHandler(value = RecoredNotFoundException.class)
	public String getExceptionMgs(Model  model) {
		
		model.addAttribute("msg","Details Not Found!!");
		
		return "error";
	}
}
