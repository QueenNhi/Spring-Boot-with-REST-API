package com.example.lab4_jstl.controller;

import com.example.lab4_jstl.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class EmployeeController {
    @GetMapping("/list-employees")
    public String showList(Model model) {
        // --- ĐOẠN MỚI THÊM ĐỂ KIỂM TRA ---
        System.out.println("=========================================");
        System.out.println("DEBUG: Đã vào được Controller rồi nhé!");
        System.out.println("=========================================");
        // ----------------------------------

        // 1. Tạo danh sách dữ liệu giả lập
        List<Employee> list = new ArrayList<>();
        list.add(new Employee(1, "Nguyen Van A", 5000.0));
        list.add(new Employee(2, "Tran Van B", 800.0));
        list.add(new Employee(3, "Le Thi C", 1200.0));
        list.add(new Employee(4, "Pham Van D", 900.0));
        list.add(new Employee(5, "Doan Thi E", 2000.0));

        // 2. Đẩy sang View
        model.addAttribute("nhanVienList", list);

        // 3. Trả về tên file JSP
        return "list-employees";
    }
}