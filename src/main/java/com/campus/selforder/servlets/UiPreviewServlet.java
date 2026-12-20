package com.campus.selforder.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {
        "/Menu", "/ItemDetail", "/Cart", "/Checkout", "/Receipt",
        "/Login", "/kitchen/Orders",
        "/admin/Categories", "/admin/Items", "/admin/AddItem", "/admin/EditItem",
        "/admin/Orders", "/admin/Stats"
})
public class UiPreviewServlet extends HttpServlet {

    public static class CategoryInfo {
        private Long id;
        private String name;

        public CategoryInfo(Long id, String name) {
            this.id = id;
            this.name = name;
        }

        public Long getId() {
            return id;
        }

        public String getName() {
            return name;
        }
    }

    public static class MenuItemInfo {
        private Long id;
        private String name;
        private String description;
        private double price;
        private int stock;
        private String imageUrl;
        private Long categoryId;
        private String categoryName;

        public MenuItemInfo(Long id, String name, String description, double price, int stock,
                            String imageUrl, Long categoryId, String categoryName) {
            this.id = id;
            this.name = name;
            this.description = description;
            this.price = price;
            this.stock = stock;
            this.imageUrl = imageUrl;
            this.categoryId = categoryId;
            this.categoryName = categoryName;
        }

        public Long getId() {
            return id;
        }

        public String getName() {
            return name;
        }

        public String getDescription() {
            return description;
        }

        public double getPrice() {
            return price;
        }

        public int getStock() {
            return stock;
        }

        public String getImageUrl() {
            return imageUrl;
        }

        public Long getCategoryId() {
            return categoryId;
        }

        public String getCategoryName() {
            return categoryName;
        }
    }

    public static class CartLineInfo {
        private Long menuItemId;
        private String name;
        private double unitPrice;
        private int quantity;

        public CartLineInfo(Long menuItemId, String name, double unitPrice, int quantity) {
            this.menuItemId = menuItemId;
            this.name = name;
            this.unitPrice = unitPrice;
            this.quantity = quantity;
        }

        public Long getMenuItemId() {
            return menuItemId;
        }

        public String getName() {
            return name;
        }

        public String getItemName() {
            return name;
        }

        public double getUnitPrice() {
            return unitPrice;
        }

        public int getQuantity() {
            return quantity;
        }

        public double getLineTotal() {
            return unitPrice * quantity;
        }
    }

    public static class OrderInfo {
        private Long id;
        private String status;
        private String badgeCode;
        private double subtotal;
        private double discountAmount;
        private double finalTotal;
        private List<CartLineInfo> items;

        public OrderInfo(Long id, String status, String badgeCode, double subtotal,
                         double discountAmount, double finalTotal, List<CartLineInfo> items) {
            this.id = id;
            this.status = status;
            this.badgeCode = badgeCode;
            this.subtotal = subtotal;
            this.discountAmount = discountAmount;
            this.finalTotal = finalTotal;
            this.items = items;
        }

        public Long getId() {
            return id;
        }

        public String getStatus() {
            return status;
        }

        public String getBadgeCode() {
            return badgeCode;
        }

        public double getSubtotal() {
            return subtotal;
        }

        public double getDiscountAmount() {
            return discountAmount;
        }

        public double getFinalTotal() {
            return finalTotal;
        }

        public List<CartLineInfo> getItems() {
            return items;
        }
    }

    public static class ItemStatInfo {
        private String itemName;
        private int totalQuantity;
        private double totalRevenue;

        public ItemStatInfo(String itemName, int totalQuantity, double totalRevenue) {
            this.itemName = itemName;
            this.totalQuantity = totalQuantity;
            this.totalRevenue = totalRevenue;
        }

        public String getItemName() {
            return itemName;
        }

        public int getTotalQuantity() {
            return totalQuantity;
        }

        public double getTotalRevenue() {
            return totalRevenue;
        }
    }

    public static class BadgeStatInfo {
        private String badgeCode;
        private int orderCount;
        private double totalSpent;

        public BadgeStatInfo(String badgeCode, int orderCount, double totalSpent) {
            this.badgeCode = badgeCode;
            this.orderCount = orderCount;
            this.totalSpent = totalSpent;
        }

        public String getBadgeCode() {
            return badgeCode;
        }

        public int getOrderCount() {
            return orderCount;
        }

        public double getTotalSpent() {
            return totalSpent;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<CategoryInfo> categories = new ArrayList<>();
        categories.add(new CategoryInfo(1L, "Burgers"));
        categories.add(new CategoryInfo(2L, "Sides"));
        categories.add(new CategoryInfo(3L, "Drinks"));

        List<MenuItemInfo> items = new ArrayList<>();
        items.add(new MenuItemInfo(1L, "Classic Burger", "Burger with beef, cheese and sauce.", 22.00, 12, "", 1L, "Burgers"));
        items.add(new MenuItemInfo(2L, "Crispy Fries", "Golden potato fries.", 9.50, 25, "", 2L, "Sides"));
        items.add(new MenuItemInfo(3L, "Lemonade", "Cold fresh lemonade.", 8.00, 0, "", 3L, "Drinks"));

        List<CartLineInfo> cartLines = new ArrayList<>();
        cartLines.add(new CartLineInfo(1L, "Classic Burger", 22.00, 1));
        cartLines.add(new CartLineInfo(2L, "Crispy Fries", 9.50, 1));

        List<OrderInfo> orders = new ArrayList<>();
        orders.add(new OrderInfo(101L, "NEW", "STUD001", 31.50, 3.15, 28.35, cartLines));

        Map<Long, String> formattedDates = new HashMap<>();
        formattedDates.put(101L, "20.12.2026 01:25");

        List<ItemStatInfo> itemStats = new ArrayList<>();
        itemStats.add(new ItemStatInfo("Classic Burger", 4, 88.00));
        itemStats.add(new ItemStatInfo("Crispy Fries", 3, 28.50));

        List<BadgeStatInfo> badgeStats = new ArrayList<>();
        badgeStats.add(new BadgeStatInfo("STUD001", 2, 50.40));

        req.setAttribute("categories", categories);
        req.setAttribute("items", items);
        req.setAttribute("item", items.get(0));
        req.setAttribute("cartItems", cartLines);
        req.setAttribute("subtotal", 31.50);
        req.setAttribute("discountAmount", 3.15);
        req.setAttribute("finalTotal", 28.35);
        req.setAttribute("appliedBadgeCode", "STUD001");
        req.setAttribute("order", orders.get(0));
        req.setAttribute("orders", orders);
        req.setAttribute("formattedOrderDate", "20.12.2026 01:25");
        req.setAttribute("formattedDates", formattedDates);
        req.setAttribute("totalOrders", 1);
        req.setAttribute("currentPage", 1);
        req.setAttribute("totalPages", 1);
        req.setAttribute("selectedSort", "desc");
        req.setAttribute("selectedDate", "2026-12-20");
        req.setAttribute("formattedSelectedDate", "20.12.2026");
        req.setAttribute("totalSales", 116.50);
        req.setAttribute("itemStats", itemStats);
        req.setAttribute("badgeStats", badgeStats);

        String path = req.getServletPath();
        String page = "/WEB-INF/pages/customer/menu.jsp";
        String activePage = "Menu";

        if ("/ItemDetail".equals(path)) {
            page = "/WEB-INF/pages/customer/itemDetail.jsp";
            activePage = "Menu";
        } else if ("/Cart".equals(path)) {
            page = "/WEB-INF/pages/customer/cart.jsp";
            activePage = "Cart";
        } else if ("/Checkout".equals(path)) {
            page = "/WEB-INF/pages/customer/checkout.jsp";
            activePage = "Cart";
        } else if ("/Receipt".equals(path)) {
            page = "/WEB-INF/pages/customer/receipt.jsp";
            activePage = "Menu";
        } else if ("/Login".equals(path)) {
            page = "/WEB-INF/pages/login.jsp";
            activePage = "Login";
        } else if ("/kitchen/Orders".equals(path)) {
            page = "/WEB-INF/pages/kitchen/orders.jsp";
            activePage = "Kitchen";
        } else if ("/admin/Categories".equals(path)) {
            page = "/WEB-INF/pages/admin/categories.jsp";
            activePage = "AdminCategories";
        } else if ("/admin/Items".equals(path)) {
            page = "/WEB-INF/pages/admin/items.jsp";
            activePage = "AdminItems";
        } else if ("/admin/AddItem".equals(path)) {
            page = "/WEB-INF/pages/admin/addItem.jsp";
            activePage = "AdminItems";
        } else if ("/admin/EditItem".equals(path)) {
            page = "/WEB-INF/pages/admin/editItem.jsp";
            activePage = "AdminItems";
        } else if ("/admin/Orders".equals(path)) {
            page = "/WEB-INF/pages/admin/orders.jsp";
            activePage = "AdminOrders";
        } else if ("/admin/Stats".equals(path)) {
            page = "/WEB-INF/pages/admin/stats.jsp";
            activePage = "AdminStats";
        }

        req.setAttribute("activePage", activePage);
        req.getRequestDispatcher(page).forward(req, resp);
    }
}