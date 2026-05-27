/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : leavecontroller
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

public class LeaveController  {
@AuraEnabled
public static string createLeaveRequest(Leave_Request__c req){
	// email validation //
if(!string.isBlank(req.Employee_Email__c) || !req.Employee_Email__c.contains('@')){
	return 'invalid email';
}
// date validation //
	if(req.Start_Date__c > req.End_Date__c){
		return 'end date can not before start date';
	}
	 // prepare record //
	 req.Status__c = 'pending';
	 insert req;
	 return 'success';

}
	

}