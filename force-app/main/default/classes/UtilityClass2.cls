public class UtilityClass2 {
    public UtilityClass2(){
         Account a = createAcc('sfdc','bgl');
        insert a;
}
    public Account createAcc(string name,string sit) {
        Account ac = new Account();
        ac.Name = name;
        ac.Site = sit;
        return ac;
}
    
}