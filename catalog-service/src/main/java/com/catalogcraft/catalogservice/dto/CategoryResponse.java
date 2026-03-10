package com.catalogcraft.catalogservice.dto;

import lombok.Data;
import java.util.List;

@Data
public class CategoryResponse {
    private Long categoryId;
    private String name;
    private Long parentId;
    private List<CategoryResponse> children;
}
