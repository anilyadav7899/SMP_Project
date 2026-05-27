public class AccountClass {
    public static void createAccount(String name){
        Account ac = new Account();
        ac.Name = name;
        insert ac;
    }
}