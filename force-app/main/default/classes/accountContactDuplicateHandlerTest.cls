/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : accountContactDuplicateHandlerTest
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
@IsTest
public class accountContactDuplicateHandlerTest {
	 @isTest
    public static void testDeleteWithContacts() {
	List<Account> accList = testDataFactory.createContactswithAccounts(1,1);

	Test.startTest();
    Database.DeleteResult res = database.delete(accList[0],FALSE);
    Test.stopTest();
	system.debug('res: ' +res);
	System.assertEquals(False, res.isSuccess());
	System.assertEquals(res.getErrors().size()>0,True);
	//System.assertEquals('account cannot deleted its having contact', res.getErrors()[0].getMessage());

	}
}