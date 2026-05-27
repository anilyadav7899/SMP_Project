@isTest(seeAllData = false)
public class TestClass2 {
@isTest
    public static void method1(){
        integer count = [select count() from contact];
        system.debug('method():: number of contacts in the organiation::'+count);
    }
}