package com;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class StudentDetailsManagmentApplication {

	public static void main(String[] args) {
		
		// Temporary debugging code
        String password =
                System.getenv("GMAIL_APP_PASSWORD");

        System.out.println("Password exists: " + (password != null));

        System.out.println("Password length: " +
                (password == null ? 0 : password.length()));
		SpringApplication.run(StudentDetailsManagmentApplication.class, args);
	}

}
