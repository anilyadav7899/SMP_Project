/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : UserExample
 * Author          : <YourName>
 * Created Date    : Apr 29, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 29, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 29, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class UserExample {
	@AuraEnabled(cacheable=true)
	public static string getUserName(){
		user u = [select id,Name from user where id =:UserInfo.getUserId() limit 1];
		return u.Name;
	}
}