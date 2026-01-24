package com.app.securty1.services;

import com.app.securty1.entity.Item;
import com.app.securty1.entity.ItemDetails;
import com.app.securty1.error.ItemNotFoundException;
import com.app.securty1.repository.ItemRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Slf4j
@Service
public class TodoServiceImpl implements TodoService {

    private final ItemRepository itemRepository;

    @Autowired
    public TodoServiceImpl(ItemRepository itemRepository) {
        this.itemRepository = itemRepository;
    }

    @Override
    public void addItem(Item item) {
        itemRepository.save(item);
        log.info("ItemService is created item");
    }

    @Override
    public void updateItem(int id, Item item) {
        Item existingItem = itemRepository.findById(id)
                .orElseThrow(() -> new ItemNotFoundException("Item not found with id: " + id));

        existingItem.setTitle(item.getTitle());
        existingItem.setUser(item.getUser());

        if (existingItem.getItemDetails() == null) {
            existingItem.setItemDetails(new ItemDetails());
            existingItem.getItemDetails().setCreatedAt(LocalDateTime.now());
        }

        ItemDetails details = existingItem.getItemDetails();
        details.setDescription(item.getItemDetails().getDescription());
        details.setPriority(item.getItemDetails().getPriority());
        details.setStatus(item.getItemDetails().getStatus());

       itemRepository.save(existingItem);
    }

    @Override
    public void deleteItem(int id) {
        if (!itemRepository.existsById(id)) {
            throw new ItemNotFoundException("Item not found");
        }
        itemRepository.deleteById(id);
        log.info("ItemService is deleted");
    }

    @Override
    public Optional<Item> getItemById(int id) {
        return itemRepository.findById(id);
    }

    @Override
    public List<Item> findItemsByTitle(String title) {
        return itemRepository.findByTitleContainingIgnoreCase(title);
    }

    @Override
    public List<Item> findAllItems() {
        return itemRepository.findAll();
    }
}
