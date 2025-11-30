package com.smartmeal.service.controller;

import com.smartmeal.service.model.Recipe;
import com.smartmeal.service.service.RecipeService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/recipes")
public class RecipeController {
    private final RecipeService recipeService;

    public RecipeController(RecipeService recipeService) {
        this.recipeService = recipeService;
    }

    @GetMapping
    public List<Recipe> getRecipes(
            @RequestParam(required = false) String diet,
            @RequestParam(required = false) String keyword) {

        return recipeService.getAllRecipes(diet, keyword);
    }

    @GetMapping("/{id}")
    public Recipe getRecipe(@PathVariable Long id) {
        return recipeService.getRecipeById(id);
    }
}
