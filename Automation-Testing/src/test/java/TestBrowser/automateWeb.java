
package TestBrowser;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.testng.annotations.Test;

public class automateWeb {

    @Test
    public void automateWebsite() {

        WebDriver driver = new ChromeDriver();

        WebDriverWait wait = new WebDriverWait(
                driver, Duration.ofSeconds(15));

        try {
            // Open website
            driver.manage().window().maximize();
            driver.get("https://automationintesting.online/");

            // Click Book Now
            WebElement bookNow = wait.until(
                    ExpectedConditions.elementToBeClickable(
                            By.xpath("//a[normalize-space()='Book Now']")));

            bookNow.click();

            // Wait for booking section
            wait.until(ExpectedConditions.visibilityOfElementLocated(
                    By.id("booking")));

            // Locate Check-in
            WebElement checkIn = wait.until(
                    ExpectedConditions.visibilityOfElementLocated(
                            By.id("checkin")));

            checkIn.click();

            System.out.println("Check-in field displayed");

            // Locate Check-out
            WebElement checkOut = wait.until(
                    ExpectedConditions.visibilityOfElementLocated(
                            By.id("checkout")));

            checkOut.click();

            System.out.println("Check-out field displayed");

        } finally {
            driver.quit();
        }
    }
}
