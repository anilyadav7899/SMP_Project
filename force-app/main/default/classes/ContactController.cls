/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : ContactController
 * Author          : <YourName>
 * Created Date    : Apr 13, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 13, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 13, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class ContactController {

	@AuraEnabled
	public static List<contact> doSomething() {
		List<Contact>conlist = [select id,lastname,Phone from contact limit 5];
		return conlist;
	}

}