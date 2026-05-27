/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : customerUtilTest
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
public class CustomerUtilTest {
@IsTest
public static void checkspendingamount(){
	Test.StartTest();
	 string str = customerUtil.spendAmount(200000);
	 Test.StopTest();
	 system.assertEquals('Premium',str);
}
@IsTest
public static void checkSpendingAmountGreter(){
	Test.StartTest();
	string s = customerUtil.spendAmount(60000);
	Test.StopTest();
	system.assertEquals('Gold',s);
}
@IsTest
public static void checkSpendAmount(){
	Test.StartTest();
	string ss = customerUtil.spendAmount(12000);
	Test.StopTest();
	system.assertEquals('Silver',ss);
}
@IsTest
public static void check(){
	Test.StartTest();
	string rr = customerUtil.spendAmount(3000);
	Test.StopTest();
	system.assertEquals('bronze',rr);
}
@IsTest
public static void checkNull(){
	Test.StartTest();
	string st = customerUtil.spendAmount(null);
	Test.StopTest();
	system.assertEquals('invalid',st);
}
@IsTest
public static void checknegative(){
	Test.StartTest();
	String so = customerUtil.spendAmount(-100);
	Test.StopTest();
	system.assertEquals('invalid',so);
}
}