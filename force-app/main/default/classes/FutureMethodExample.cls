public class FutureMethodExample {
    public FutureMethodExample(){
        myMethod();
        myFuturreMethod();
    }
    public void myMethod(){
        system.debug('my normal method calling >>>>>');
    }
    @future
    public static void myFuturreMethod(){
        system.debug('my future method is calling >>>>>');
    }
}