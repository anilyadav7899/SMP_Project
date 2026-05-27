public class ExceptionDemoApexClass {
    public static void myMethod(){
        system.debug('hello');
        try{
            system.debug(5/0); 
        }catch(Exception e){
            system.debug('system exception message :'+e.getMessage());
        }
      
        system.debug('bye');
    }
}