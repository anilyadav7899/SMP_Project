/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountControllerWire
 * Author          : <YourName>
 * Created Date    : Apr 14, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 14, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 14, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class AccountControllerWire {

	@AuraEnabled(cacheable=true)
	public static List<Account> doSomething(Id recordId) {
		List<Account> aclist = [select id,name from account WHERE Id = :recordId];
		return aclist;
		
	}

}