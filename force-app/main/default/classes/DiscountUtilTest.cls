/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : DiscountUtilTest
 * Author          : <YourName>
 * Created Date    : Apr 27, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 27, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 27, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */
@isTest
public class DiscountUtilTest {
@IsTest
public static void calculateDiscountTest(){
	Test.StartTest();
	 Decimal dec = DiscountUtil.calculateDiscount(12000);
	 Test.StopTest();
	 system.assertEquals(2400,dec);
}
@IsTest
public static void calculateabovefive(){
	Test.startTest();
	 Decimal dece = DiscountUtil.calculateDiscount(6000);
	 Test.StopTest();
	 system.assertEquals(600,dece);
}
@IsTest
public static void calculateamount(){
	Test.StartTest();
	 Decimal de = DiscountUtil.calculateDiscount(1000);
	 Test.StopTest();
	 system.assertEquals(50,de);
}
@IsTest
public static void nullCheck(){
	Test.StartTest();
	 Decimal d = DiscountUtil.calculateDiscount(null);
	 Test.StopTest();
	 system.assertEquals(null,d);
}
@IsTest
public static void belowZeroCheck(){
Test.StartTest();
Decimal s =  DiscountUtil.calculateDiscount(-100);
Test.StopTest();
system.assertEquals(null,s);
}

}