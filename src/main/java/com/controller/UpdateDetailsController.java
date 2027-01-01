
package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.StudentEntity;
import com.exception.RecoredNotFoundException;
import com.service.StudentService;

@Controller
public class UpdateDetailsController {

    @Autowired
    private StudentService service;

    // Open update page and fetch student details
    @RequestMapping(path = "/editStudent", method = RequestMethod.GET)
    public String getUpdatePage(
            @RequestParam(required = false) Integer id,
            Model model) throws RecoredNotFoundException {

        if (id != null) {
            model.addAttribute("studentDetails", service.getDetails(id));
        }

        return "UpdateDetails";
    }

    // Update student details
    @RequestMapping(path = "/updateStudent", method = RequestMethod.POST)
    public String updateDetails(
            @ModelAttribute StudentEntity entity,
            Model model) throws RecoredNotFoundException {
    	

         service.updateStudent(entity);

        model.addAttribute("msg", "Details Updated Successfully");

        return "SuccessMsg";
    }
}
