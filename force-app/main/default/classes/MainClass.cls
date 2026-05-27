public class MainClass {
public string institute = 'sfdc telugu';
    InnerClass ic = new InnerClass();
    public MainClass(){
        institute = 'sfdc telugu update';
      string ss =  mainMethod();
        system.debug('maain class constructor');
}
    public string mainMethod(){
        system.debug('mainmethod');
        return 'Anil';
        
}
    public class InnerClass{
        public string branch = 'hyd';
        
        public InnerClass(){
            branch = 'bgl';
            string sr = innerMethod();
            system.debug('sub class constructor');
}
        public string innerMethod(){
            return 'akhil';
}
}
}