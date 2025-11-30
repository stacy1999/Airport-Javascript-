package com.smartmeal.service.service;

import com.smartmeal.service.model.Recipe;
import com.smartmeal.service.repository.RecipeRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class RecipeService {
    private final RecipeRepository recipeRepository;

    public RecipeService(RecipeRepository recipeRepository) {
        this.recipeRepository = recipeRepository;
    }

    public List<Recipe> getAllRecipes(final String dietaryTag,
                                      final String keyword) {

        boolean hasDietaryPreference = dietaryTag != null && !dietaryTag.isBlank();
        boolean hasKeyword = keyword != null && !keyword.isBlank();

        if (hasDietaryPreference && hasKeyword) {
            return recipeRepository
                    .findByDietaryTagIgnoreCaseAndNameContainingIgnoreCase(dietaryTag, keyword);
        }

        if (hasDietaryPreference) {
            return recipeRepository.findByDietaryTagIgnoreCase(dietaryTag);
        }

        if (hasKeyword) {
            return recipeRepository.findByNameContainingIgnoreCase(keyword);
        }

        return recipeRepository.findAll();
    }

    public Recipe getRecipeById(final Long id) {
        return recipeRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Recipe not found"));
    }
}
