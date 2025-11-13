package com.springmvc.service;

import com.springmvc.domain.Order;

public interface OrderService {
	void confirmOrder(String productId, long quantity);
	Long saveOrder(Order order);
}