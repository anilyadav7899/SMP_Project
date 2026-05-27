/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountController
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

public class AccountController {

	@AuraEnabled
	public static list<Account> doSomething() {
		list<Account> aclist = [select id,name from account limit 5];
		return aclist;

	}

}