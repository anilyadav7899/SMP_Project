/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : AccountTriggerHandlerTest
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
@isTest
public class AccountTriggerHandlerTest {
@isTest
	public static void beforeInsertTest() {
		// Create a list //
		List<Account> aclist = new List<Account>();
		// create record1 positive assert//
		Account ac = new Account();
		ac.Name = 'Anil infra';
		ac.AnnualRevenue = 20000;
		aclist.add(ac);

	// create record2 positive assert//
	 Account ac2 = new Account();
	 ac2.Name = 'ushi infra';
	 ac2.AnnualRevenue = 30000;
	 aclist.add(ac2);

	 // create record 3 negative behaviour //

	 Account ac3 = new Account();
	 ac3.Name = 'manu infra';
	 ac3.AnnualRevenue = 5000;
	 aclist.add(ac3);

 // insert , trigger runs automatically //

 insert aclist;
 // query from database //
 List<Account> results = [select id,name,Rating from Account where id IN :aclist];
   
   // validate //
   for(Account acc:results){
	 if(acc.Name == 'Anil infra' || acc.Name == 'ushi infra'){
		system.assertEquals('Hot',acc.Rating);
	 }
	 if(acc.name == 'manu infra'){
		system.assertNotEquals('Hot',acc.rating);
	 }
   }
}
 // before update test//
  @isTest
    public static void beforeUpdateTest(){

        List<Account> aclist = new List<Account>();

        // Record 1
        Account ac1 = new Account();
        ac1.Name = 'Akhi infra';
        ac1.AnnualRevenue = 10000;
        aclist.add(ac1);

        // Record 2
        Account ac2 = new Account();
        ac2.Name = 'Anu infra';
        ac2.AnnualRevenue = 20000;
        aclist.add(ac2);

        // Record 3
        Account ac3 = new Account();
        ac3.Name = 'Anil infra';
        ac3.AnnualRevenue = 30000;
        aclist.add(ac3);

        // Insert
        insert aclist;

        // Update values
        for(Account a : aclist){

            if(a.Name == 'Akhi infra'){
                a.AnnualRevenue = 20000; // increase → Hot
            }

            if(a.Name == 'Anu infra'){
                a.AnnualRevenue = 10000; // decrease → Cold
            }
        }

        // Update (trigger runs)
        update aclist;

        // Query
        List<Account> results = [
            SELECT Id, Name, Rating 
            FROM Account 
            WHERE Id IN :aclist
        ];

        // Assert
        for(Account acc : results){

            if(acc.Name == 'Akhi infra'){
                System.assertEquals('Hot', acc.Rating);
            }

            if(acc.Name == 'Anu infra'){
                System.assertEquals('Cold', acc.Rating);
            }
        }
    }

}