public class Example2 {
public string std = 'SFDC TELUGU';
   public Example1 ex = new Example1();
    public Example2(){
        system.debug('before calling' +std );
        std = 'sfdc telugu update';
        system.debug('after calling'+std);
}
}