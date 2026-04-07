package org.example.it210_session03_thuchanh.controller;

import org.example.it210_session03_thuchanh.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class EmployeeController {
    @GetMapping("/employees")
    public String getEmployees(Model model) {
        List<Employee> list = new ArrayList<>();
        list.add(new Employee(1, "Nguyen Van A", "IT", 5000));
        list.add(new Employee(2, "Le Thi B", "HR", 4500));
        list.add(new Employee(3, "Tran Van C", "Finance", 5500));
        model.addAttribute("employees", list);
        return "employee-list";
    }
}
