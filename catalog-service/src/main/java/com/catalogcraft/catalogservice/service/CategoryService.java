package com.catalogcraft.catalogservice.service;

import com.catalogcraft.catalogservice.dto.CreateCategoryRequest;
import com.catalogcraft.catalogservice.dto.CategoryResponse;
import com.catalogcraft.catalogservice.entity.Category;
import com.catalogcraft.catalogservice.repository.CategoryRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class CategoryService {

    private final CategoryRepository categoryRepository;

    public Category createCategory(CreateCategoryRequest request) {

        Category category = Category.builder()
                .name(request.getName())
                .parentId(request.getParentId())
                .createdAt(LocalDateTime.now())
                .build();

        return categoryRepository.save(category);
    }

    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    public Category getCategory(Long id) {
        return categoryRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Category not found"));
    }

    public List<Category> getChildren(Long parentId) {
        return categoryRepository.findByParentId(parentId);
    }
}