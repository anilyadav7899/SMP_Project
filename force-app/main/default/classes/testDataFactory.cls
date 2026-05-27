/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : testDataFactory
 * Author          : <YourName>
 * Created Date    : Apr 28, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 28, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 28, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

@isTest
public class testDataFactory {
	public static List<Account> createContactswithAccounts(integer numAccounts,integer numcontacts){
		List<Account>aclist = new List<Account>();
		for(Integer i=0;i< numAccounts;i++){
			Account ac = new Account();
			ac.name = 'Test Account'+ i;
			aclist.add(ac);
		}
		insert aclist;
		List<contact> conlist = new list<contact>();
		for(Account ac:aclist){
			for(Integer j = 0;j<numcontacts;j++){
				contact con = new contact();
				con.LastName = 'peyyala'+j;
				con.AccountId = ac.Id;
				conlist.add(con);
			}
			insert conlist;
		
		}
		return aclist;
		}

	}