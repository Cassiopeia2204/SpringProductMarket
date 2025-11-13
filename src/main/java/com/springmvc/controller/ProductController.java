package com.springmvc.controller;

import java.io.File;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.servlet.http.HttpServletRequest;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.MatrixVariable;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import com.springmvc.domain.Product;
import com.springmvc.exception.CategoryException;
import com.springmvc.exception.ProductIdException;
import com.springmvc.service.ProductService;
import com.springmvc.validator.ProductValidator;
import com.springmvc.validator.UnitsInStockValidator;

@Controller
@RequestMapping("/products")
public class ProductController {
	@Autowired
	private ProductService productService;
	
	@Autowired
	private ProductValidator productValidator;
	
	@Autowired
	private UnitsInStockValidator unitsInStockValidator;
	
	@GetMapping
	public String requestProductList(Model model) {
		List<Product> list = productService.getAllProductList();
		model.addAttribute("productList", list);
		return "products";
	}
//	@GetMapping("/all")
//	public String requestAllProducts(Model model) {
//		List<Product> list = productService.getAllProductList();
//		model.addAttribute("productList",list);
//		return "products";
//	}
	@GetMapping("/all")
	public ModelAndView requestAllProducts(Model model) {
		ModelAndView modelAndView = new ModelAndView();
		List<Product> list = productService.getAllProductList();
		modelAndView.addObject("productList",list);
		modelAndView.setViewName("products");
		return modelAndView;
	}
	
	@GetMapping("/{category}")
	public String requestProductsByCategory(@PathVariable("category") String productCategory, Model model) {
		List<Product> productsByCategory = productService.getProductListByCategory(productCategory);
		if(productsByCategory == null || productsByCategory.isEmpty()) {
			throw new CategoryException();
		}
		model.addAttribute("productList", productsByCategory);
		return "products";
	}
	
	@GetMapping("/filter/{productFilter}")
	public String requestProductByFilter(@MatrixVariable(pathVar = "productFilter") Map<String, List<String>> productFilter, Model model) {
		Set<Product> productsByFilter = productService.getProductListByFilter(productFilter);
		model.addAttribute("productList",productsByFilter);
		return "products";
	}
	@GetMapping("/product")
	public String requestProductById(@RequestParam("id") String productId, Model model) {
		Product productById = productService.getProductById(productId);
		model.addAttribute("product", productById);
		return "product";
	}
	@GetMapping("/add")
	public String requestAddProductForm(@ModelAttribute("NewProduct") Product product) {
		return "addProduct";
	}
	@PostMapping("/add")
	public String submitAddNewProduct(@Valid @ModelAttribute("NewProduct") Product product, BindingResult result) {
		if(result.hasErrors())
			return "addProduct";
		
		MultipartFile productImage = product.getProductImage();
		
		String saveName = productImage.getOriginalFilename();
		File saveFile = new File("C:\\upload",saveName);
		
		if(productImage != null && !productImage.isEmpty()) {
			try {
				productImage.transferTo(saveFile);
				product.setFileName(saveName);
			}catch(Exception e){
				throw new RuntimeException("상품 이미지 업로드에 실패했습니다.",e);
			}
		}
		productService.setNewProduct(product);
		return "redirect:/products";
	}
	@ModelAttribute
	public void addAttributes(Model model) {
		model.addAttribute("addTitle", "신규 상품 등록");
	}
	@InitBinder
	public void initBinder(WebDataBinder binder) {
		binder.setValidator(productValidator);
		binder.setValidator(unitsInStockValidator);
		binder.setAllowedFields("productId","pname","unitPrice","description","manufacturer","category","unitsInStock","condition","productImage");
	}
	@ExceptionHandler(value={ProductIdException.class})
	public ModelAndView handleError(HttpServletRequest req, ProductIdException exception) {
		ModelAndView mav = new ModelAndView();
		mav.addObject("invalidProductId",exception.getProductId());
		mav.addObject("exception",exception);
		mav.addObject("url",req.getRequestURL() + "?" + req.getQueryString());
		mav.setViewName("errorProduct");
		return mav;
	}
	@GetMapping("/update")
    public String getUpdateProductForm(@ModelAttribute("updateProduct") Product product, @RequestParam("id") String productId, Model model) {
        Product productById = productService.getProductById(productId);
        model.addAttribute("product", productById);
        return "updateForm";
    }
	@PostMapping("/update")
    public String submitUpdateProductForm(@ModelAttribute("updateProduct") Product product) {
        MultipartFile productImage = product.getProductImage();
        String rootDirectory = "c:/upload/";
        if (productImage != null && !productImage.isEmpty()) {
            try {
                String fname = productImage.getOriginalFilename(); 
                productImage.transferTo(new File("c:/upload/" + fname));
                product.setFileName(fname);
            } catch (Exception e) {
                throw new RuntimeException("Product Image saving failed", e);
            }
        }
        productService.setUpdateProduct(product);
        return "redirect:/products";
    }
	@RequestMapping(value="/delete")
    public String getDeleteProductForm(Model model, @RequestParam("id") String productId) {
		productService.setDeleteProduct(productId);
		return "redirect:/products";
	}
}