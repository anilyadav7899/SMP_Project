/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : accountDeletionHandlerTest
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
@isTest
public class accountDeletionHandlerTest {
@IsTest
public static void preventDeleteTest(){

	// prepare data//
	Account ac = new Account();
	ac.Name = 'AniInfra';
	 ac.Support_Tier__c = 'Bronze';
	insert ac;

	opportunity op = new opportunity();
	op.name = 'deal for bike';
	op.StageName = 'prospecting';
	op.CloseDate = system.today();
	op.AccountId = ac.Id;
	insert op;

// delete //
Test.StartTest();
DataBase.DeleteResult res = Database.delete(ac,false);
Test.StopTest();
system.assertEquals(false,res.isSuccess(),'Account deletion is fail');
system.assertEquals(true,res.getErrors().size()> 0,'error shouild present');
system.assertEquals('Cannot delete account with related opportunities',res.getErrors()[0].getMessage());



}
	

}