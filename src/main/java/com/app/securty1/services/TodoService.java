package com.app.securty1.services;

import com.app.securty1.entity.Item;

import java.util.List;
import java.util.Optional;

public interface TodoService {

    void addItem(Item itemDTO);

    void updateItem(int id, Item itemDTO);

    void deleteItem(int id);

    Optional<Item> getItemById(int id);

    List<Item> findItemsByTitle(String title);

    List<Item> findAllItems();
}
