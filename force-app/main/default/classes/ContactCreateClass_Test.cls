@isTest
public class ContactCreateClass_Test {
@isTest
 public static void createContactMthodTest(){
     Integer oldcon = [select count() from contact];
     ContactCreateClass.createContactMethod();
     Integer newcon = [select count() from contact];
     system.assertEquals(oldcon+1,newcon);
     system.assertNotEquals(oldcon,newcon);
}
    @isTest
    public static void doCreateContactTest(){
        string fname = 'aniltest' ; string lname = 'peyyalatest'; string phonenum = '9876543341'; 
        contact con = new contact();
        con.FirstName = fname;
        con.LastName = lname;
        con.Phone = phonenum;
        Integer oldcont = [select count() from contact];
        ContactCreateClass.doCreateContact(fname,lname,phonenum);
        Integer newcont = [select count() from contact];
        system.assertEquals(oldcont+1,newcont);
        system.assertNotEquals(oldcont,newcont);
        Contact conss = [select FirstName,
                                  LastName,
                                  phone 
                                  from 
                                  contact 
                                  where  FirstName =:fname];
        system.debug('createc contact->'+conss);
        system.assertEquals(fname,conss.FirstName);
        system.assertEquals(lname,conss.LastName);
        system.assertEquals(phonenum,conss.Phone);
        system.assertNotEquals(null,conss.FirstName);
        system.assertNotEquals(null,conss.LastName);
        system.assertNotEquals(null,conss.Phone);
         }
    @isTest
    public static void doCreateContactWithSobjectTest(){
        string fname = 'Anil';
		string lname = 'peyyala';
    contact con = new contact();
   con.FirstName = fname;
   con.LastName = lname;   
        Integer oldcount = [select count() from contact];
   string res = ContactCreateClass.doCreateContactWithSobject(con);
        
        Integer newcount = [select count() from contact];
        system.assertEquals(oldcount+1,newcount);
        Contact cons = [select Id,
                        FirstName,
                        LastName 
                        FROM Contact 
                        where Id =:con.Id LIMIT 1];
//Assert values        
        system.assertEquals(fname,cons.FirstName);
        system.assertEquals(lname,cons.LastName);
    	// Assert message
    	system.assert(res.contains('created successfully'));
        }
    @isTest
    public static void doCreateAccountAndAssociateContactWithitTest(){
        Account ac = new Account();
        ac.Name = 'anilInfra';
        
   contact con = new Contact();
        con.LastName = 'peyyala';
        con.FirstName = 'Anil';
       // con.AccountId = ac.id;
        
        Integer oldac = [select count() from Account];
        Integer oldco = [select count() from contact];
        
        ContactCreateClass.doCreateAccountAndAssociateContactWithit(ac,con);
        // Step 3: Verify Account inserted
       // System.assertNotEquals(null, ac.Id, 'Account should be inserted');
        //insert con;
        // Step 4: Verify Contact is linked
        //System.assertEquals(ac.Id, con.AccountId, 'Contact should be linked to Account');

        // Step 5: Insert Contact (because method doesn’t insert it)
        
        integer nac = [select count() from Account];
        Integer nco = [select count() from contact];
        //system.assertEquals(oldac+1,nac);
        //system.assertEquals(oldco+1,nco);
        // query the account from the database after inserting the account
        Account acs = [select name
                      from Account 
                      where Id =:ac.Id];
        
        Contact cos = [select LastName,
                       FirstName,
                       AccountId
                       from contact 
                       where AccountId =:ac.Id];
        
       system.assertEquals('anilInfra',acs.Name);
        system.assertEquals('peyyala',cos.LastName);
        system.assertEquals('Anil',cos.FirstName);
        system.assertNotEquals('null',acs.Name);
        system.assertNotEquals('null',cos.LastName);
        system.assertNotEquals('null',cos.FirstName);
        // assert relationship
        system.assertEquals(ac.Id,cos.AccountId);
        system.AssertNotEquals('null',cos.AccountId);
    }
    }