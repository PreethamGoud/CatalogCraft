package com.catalogcraft.catalogservice.controller;

import com.catalogcraft.catalogservice.dto.CreateCategoryRequest;
import com.catalogcraft.catalogservice.dto.CategoryResponse;
import com.catalogcraft.catalogservice.entity.Category;
import com.catalogcraft.catalogservice.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/categories")
@RequiredArgsConstructor
public class CategoryController {

    private final CategoryService categoryService;

    @PostMapping
    public Category createCategory(@RequestBody CreateCategoryRequest request) {
        return categoryService.createCategory(request);
    }

    @GetMapping
    public List<Category> getCategories() {
        return categoryService.getAllCategories();
    }

    @GetMapping("/{id}")
    public Category getCategory(@PathVariable Long id) {
        return categoryService.getCategory(id);
    }
}