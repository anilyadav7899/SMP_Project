public class Example1 {
public Account ac;
    public integer ie;
   public Example1(){
        Account acc = createAccount('Anil','hyderabad','banking');
       insert acc;
       system.debug('age'+ie);
       ie = myMethod();
       system.debug('age coming from method'+ie);
   }
    public Account createAccount(string name , string site,string ind){
        ac = new Account();
        ac.name = name;
        ac.Site = site;
        ac.Industry = ind;
        return ac;
    }
    public Integer myMethod(){
        return 10;
    }
}