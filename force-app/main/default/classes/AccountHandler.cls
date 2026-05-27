/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountHandler
 * Author          : <YourName>
 * Created Date    : Apr 21, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 21, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 21, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class AccountHandler {
	public static void doSomething(List<Account>acclist) {
		Feature_Toggle__mdt setting = [select IsActive__c FROM Feature_Toggle__mdt WHERE DeveloperName = 'Example_Feature'limit 1 ];
		if(setting == null ||!setting.IsActive__c){
			return;
		}
		List<Contact> conList = new List<Contact>();

        for(Account acc : accList){
            Contact con = new Contact();
            con.LastName = acc.Name;
            con.AccountId = acc.Id;
            conList.add(con);
        }
	}
		
	}