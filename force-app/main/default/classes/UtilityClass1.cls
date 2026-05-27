public class UtilityClass1 {
    public UtilityClass1(){
        Account acc = createAccount('Anil','hyd');
        insert acc;
}
    public Account createAccount(string name,string site){
       UtilityMainAccount uam = new UtilityMainAccount();
        return uam.fillAcc(name,site);
    }
}