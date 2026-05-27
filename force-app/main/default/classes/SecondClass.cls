public class SecondClass {
public integer batchcount = 30;
    public MainClass.InnerClass ms = new MainClass.InnerClass(); 
    public SecondClass(){
        system.debug('batch count' +batchcount);
        batchcount = 60;
        mySecondMethod(100);
        system.debug('batch count '+batchcount);
}
    public void mySecondMethod(integer ie){
        batchcount = ie;
    }
}