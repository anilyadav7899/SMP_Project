public class QueueableClass implements 	Queueable {
    public void execute (QueueableContext qc){
        List<Account> aclist = [select id,name from account];
        for(Account ac:aclist){
            ac.name = ac.name +'-updated';
}
        update aclist;
    }
}