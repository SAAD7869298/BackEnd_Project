package com.app.securty1.controller;

import com.app.securty1.entity.Item;
import com.app.securty1.entity.User;
import com.app.securty1.error.ItemNotFoundException;
import com.app.securty1.services.TodoService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/todo")
public class TodoController {

    private final TodoService todoService;

    @Autowired
    public TodoController(TodoService todoService) {
        this.todoService = todoService;
    }

    @PostMapping("/add")
    public void addItem(@Valid @RequestBody Item item) {

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        User currentUser = (User) authentication.getPrincipal();
        item.setUser(currentUser);

        todoService.addItem(item);
    }

    @PutMapping("/update/{id}")
    public void updateItem(@PathVariable int id, @Valid @RequestBody Item item) {
        todoService.updateItem(id, item);
    }

    @DeleteMapping("/delete/{id}")
    public void deleteItem(@PathVariable int id) {
        todoService.deleteItem(id);
    }

    @GetMapping("/search/{id}")
    public Item getItem(@PathVariable int id) {
        return todoService.getItemById(id)
                .orElseThrow(() -> new ItemNotFoundException("Item not found with id: " + id));
    }

    @GetMapping("/searchAll")
    public List<Item> getAllItems() {
        return todoService.findAllItems();
    }

    @GetMapping("/searchByTitle")
    public List<Item> getItemsByTitle(@RequestParam String title) {
        return todoService.findItemsByTitle(title);
    }


}
