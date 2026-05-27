/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountTriggerHandler
 * Author          : <YourName>
 * Created Date    : Apr 17, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 17, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 17, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class AccountTriggerHandler {

	public static void beforeInsert(List<Account>aclist) {
		for(Account ac:aclist){
			if(ac.AnnualRevenue != Null && ac.AnnualRevenue >10000){
				ac.Rating = 'hot';
			}
		}
		}
		 // new method //

		 public static void beforeUpdate(List<Account>aclist,Map<Id,Account> oldmap){
			for(Account ac:aclist){
				Account oldac = oldmap.get(ac.Id);
				//revenue incresed //
				if(ac.AnnualRevenue > oldac.AnnualRevenue){
					ac.Rating = 'Hot';
				}
				Else if(ac.AnnualRevenue < oldac.AnnualRevenue){
					ac.Rating = 'Cold';
				}
			}
		 }
}