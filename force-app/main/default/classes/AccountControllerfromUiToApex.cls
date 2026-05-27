/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountControllerfromUiToApex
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

public class AccountControllerfromUiToApex {

	@AuraEnabled
	public static Account doSomething(string accname) {
		Account ac = New Account();
		ac.Name = accname;
		insert ac;
		return ac;
	}

}