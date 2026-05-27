/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountSearchController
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

public class AccountSearchController {

	@AuraEnabled
	public static List<Account> doSomething(string searchkey) {
		string key = '%' +searchkey+ '%';
		List<Account> aclist = [select id,name from account where name like :key];
	return aclist;
	}

}