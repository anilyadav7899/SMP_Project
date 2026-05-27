/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : accountDeletionHandler
 * Author          : <YourName>
 * Created Date    : Apr 27, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 27, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 27, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class accountDeletionHandler {

	public static void preventDelete(List<Account>acclist){
		set<Id>accids = new set<Id>();
		for(Account ac:acclist){
			accids.add(ac.Id);
		}
		List<Opportunity> oplist = [select id,AccountId from opportunity where AccountId IN :accids];
		Map<Id,Opportunity> mapopp = new Map<Id,Opportunity>();
		for(Opportunity op :oplist){
			mapopp.put(op.AccountId,op);
		}
	
	for(Account acc:acclist){
		if(mapopp.containskey(acc.Id)){
			acc.addError('Cannot delete account with related opportunities');
		}
	}

}
}