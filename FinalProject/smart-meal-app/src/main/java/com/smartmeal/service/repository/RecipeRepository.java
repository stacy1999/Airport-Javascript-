package com.smartmeal.service.repository;

import com.smartmeal.service.model.Recipe;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface RecipeRepository extends JpaRepository<Recipe, Long> {

    // Search by dietary tag
    List<Recipe> findByDietaryTagIgnoreCase(final String dietaryTag);

    // Search by keyword in name
    List<Recipe> findByNameContainingIgnoreCase(final String keyword);

    // Combined search
    List<Recipe> findByDietaryTagIgnoreCaseAndNameContainingIgnoreCase(final String dietaryTag, final String keyword);
}
