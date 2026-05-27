public class ContactCreateClass {
    public static void createContactMethod(){
        Contact con = new Contact();
        con.LastName = 'peyyala';
        con.phone = '9381312156';
        insert con;
    }
    public static void doCreateContact(string fname,string lname,string phone){
        Contact con = New Contact();
        con.FirstName = fname;
        con.LastName = lname;
        con.phone = phone;
        insert con;
    }
    public static string doCreateContactWithSobject(Contact c){
        string message;
        insert c; 
        if(c.Id != Null){
            message = c.FirstName + '' +c.LastName+ 'created successfully';
        }else{
            message = 'Error while creating contact'; 
        }
        return message;
    }
    public static void doCreateAccountAndAssociateContactWithit(Account a,Contact c){
        insert a;
        insert c;
        if(a.Id != null){
           // c.AccountId = a.Id;
        }
    }     
}