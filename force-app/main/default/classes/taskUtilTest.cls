/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : taskUtilTest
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
public class taskUtilTest {

	@IsTest
	static void testHighPriority(){
		Test.StartTest();
		 string res = TaskUtil.getTaskPriority('CA');
		 Test.StopTest();
		 system.assertEquals('high',res,'CA should return high');
	}
	@IsTest
	static void testNormalPriority(){
		Test.StartTest();
		string re = TaskUtil.getTaskPriority('NY');
		Test.StopTest();
		system.assertEquals('normal',re,'NY should return normal');
}
 @IsTest
 static void testInvalidLength(){
	Test.StartTest();
	string ss = TaskUtil.getTaskPriority('NYR');
	Test.StopTest();
	system.assertEquals(null,ss,'invalid state should return null');
 }
 @isTest
 static void testBlank(){
	Test.StartTest();
	string st = TaskUtil.getTaskPriority('');
	Test.StopTest();
	system.assertEquals(null,st,'invalid state return null');
 }
 @IsTest
 static void testNull(){
	Test.StartTest();
	string sc = TaskUtil.getTaskPriority(null);
	Test.StopTest();
	system.assertEquals(null,sc,'invalid state return null');
 }

}