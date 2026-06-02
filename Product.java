public class Product {
    public int id;
    public int category_id;
    public String name;
    public String description;
    public double price;
    public String image;
    public String badge;
    public int stock;
    public int prescription_required;

    public Product() { }

    public Product(int id, int category_id, String name, String description,
                   double price, String image, String badge, int stock, int prescription_required) {
        this.id = id;
        this.category_id = category_id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.image = image;
        this.badge = badge;
        this.stock = stock;
        this.prescription_required = prescription_required;
    }
}