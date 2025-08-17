package com.ofda.model;

import java.util.*;

public class Cart {
    private Map<Integer, Cartitem> cart;

    public Cart() {
        cart = new LinkedHashMap<>(); // maintain order
    }
    // Add new item to cart
    public void addItem(Cartitem item) {
    	int item_Id=item.getCart_Item_Id();
        if (cart.containsKey(item_Id)) {
            Cartitem existing = cart.get(item_Id);
            existing.setQuantity(existing.getQuantity() + item.getQuantity());
        } else {
            cart.put(item.getCart_Item_Id(), item);
        }
    }

    // Update quantity of existing item
    public void updateItem(int item_Id, int quantity) {
        if (cart.containsKey(item_Id)) {
        	if(quantity<=0)
        	{
        		cart.remove(item_Id);
        	}
        	else
        	{
        	    cart.get(item_Id).setQuantity(quantity);
        	}
            
        }
    }

    // Remove item from cart
    public void removeItem(int item_Id) {
        cart.remove(item_Id);
    }

    // Get all items
    public Collection<Cartitem> getCartItems() {
        return cart.values();
       
    }

    // Calculate grand total
    public double getGrandTotal() {
        double total = 0;
        for (Cartitem item : cart.values()) {
            total += item.getPrice()*item.getQuantity();
        }
        return total;
    }

    // Optional: clear entire cart
    public void clearCart() {
        cart.clear();
    }
}

