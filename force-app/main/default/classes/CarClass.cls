public class CarClass {
 // what does a car has: properties | data | variables
    public String brand;
    public String color;
    public Integer noOfAirbags;
    public Boolean hasSunroof;

    // what does a car do: actions | Methods | Functions
    public void drive() {
        System.debug(brand + ' car is driving on the road.');
    }

    public void park() {
        System.debug(brand + ' car is parked in the garage.');
    }

    public void showSpecs() {
        System.debug('Specifications:');
        System.debug('Brand → ' + brand);
        System.debug('Color → ' + color);
        System.debug('Number of Airbags → ' + noOfAirbags);
        System.debug('Is sunroof available → ' + hasSunroof);
    }
}