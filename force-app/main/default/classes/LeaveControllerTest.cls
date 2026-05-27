/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : leaveControllerTest
 * Author          : <YourName>
 * Created Date    : Apr 25, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 25, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 25, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */
@isTest
public class LeaveControllerTest {
@isTest
static void testSuccess(){
	Leave_Request__c lr = new Leave_Request__c();
	lr.Employee_Email__c = 'test@gmail.com';
	lr.Start_Date__c = date.Today();
	lr.End_Date__c =  date.Today().addDays(2);
	lr.Reason__c = 'vacation';
	Test.startTest();
	string result = LeaveController.createLeaveRequest(lr);
	Test.stopTest();
	system.assertEquals('success',result);
	// verify record is inserted or not//
	List<Leave_Request__c> recs = [select id,Status__c from Leave_Request__c where Employee_Email__c = 'test@gmail.com'];
	system.assertEquals(1,recs.size());
	system.assertEquals('pending',recs[0].Status__c);
}
@IsTest
static  void testInvalidEmail(){
	Leave_Request__c ls = new Leave_Request__c();
	ls.Employee_Email__c = '';
	ls.Start_Date__c = date.Today();
	ls.End_Date__c = Date.today().addDays(2);
	ls.Reason__c  = 'Vacation';

	Test.startTest();
	string r = LeaveController.createLeaveRequest(ls);
	Test.stopTest();
	system.assertEquals('invalid email', r);
}

}