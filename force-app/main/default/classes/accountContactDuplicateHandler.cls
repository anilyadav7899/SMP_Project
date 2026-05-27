/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : accountContactDuplicateHandler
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

public class accountContactDuplicateHandler {
public static void duplicatePrevent(List<Account> aclist){
	set<Id>accids = new set<Id>();
for(Account ac:aclist){
	accids.add(ac.Id);
}
List<contact> conlist = [select id,lastname from contact WHERE AccountId IN :accids];
Map<Id,Contact> conmap = new map<Id,Contact>();
for(Contact con:conlist ){
	conmap.put(con.AccountId,con);
}
for(Account ac:aclist){
	conmap.containskey(ac.Id);
		ac.addError('account cannot deleted its having contact');
}
}
}