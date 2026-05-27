/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : OpportunityController
 * Author          : <Anil>
 * Created Date    : Apr 14, 2026
 * Last Modified By: <Anil>
 * Last Modified On: Apr 14, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 14, 2026  │ <Anil>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class OpportunityController {

	@AuraEnabled
	public static List<Opportunity> doSomething(Id recordId) {
		List<Opportunity> oplist = [select id ,name,CloseDate,StageName from Opportunity where Id =:recordId];
		return oplist;
	}

}