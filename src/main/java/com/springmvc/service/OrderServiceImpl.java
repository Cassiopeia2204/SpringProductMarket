package com.springmvc.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springmvc.domain.Order;
import com.springmvc.domain.Product;
import com.springmvc.repository.OrderRepository;
import com.springmvc.repository.ProductRepository;

@Service
public class OrderServiceImpl implements OrderService {
	@Autowired
	private ProductRepository productRepository;
	
	@Autowired
	private OrderRepository orderRepository;
	
	@Autowired
	private CartService cartService;

	@Override
	public void confirmOrder(String productId, long quantity) {
		Product productById = productRepository.getProductById(productId);
		if(productById.getUnitsInStock() < quantity) {
			throw new IllegalArgumentException("품절입니다. 사용 가능한 재고 수 :"+productById.getUnitsInStock());
		}
		productById.setUnitsInStock(productById.getUnitsInStock() - quantity);
	}

	@Override
	public Long saveOrder(Order order) {
		Long orderId = orderRepository.saveOrder(order);
		cartService.delete(order.getCart().getCartId());
		return orderId;
	}
}