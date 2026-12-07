package in.co.rays.proj4.test;

import java.net.URL;
import java.util.ResourceBundle;

public class TestResourceBundle {

    public static void main(String[] args) {

        URL path = TestResourceBundle.class
                .getClassLoader()
                .getResource("in/co/rays/proj4/bundle/System.properties");

        System.out.println("File Path: " + path);

        ResourceBundle rb = ResourceBundle.getBundle(
                "in.co.rays.proj4.bundle.System");

        System.out.println(rb.getString("driver"));
    }
}