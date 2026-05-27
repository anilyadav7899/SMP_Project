global class BatchExample1 implements DataBase.Batchable<sobject> {
    public string str;
    BatchExample1(string sql){
        str = sql;
    }
    public void logicMethod(list<Account> aclist){
        for(Account ac:aclist){
            ac.site = 'hyd';
        }
        update aclist;
    }
    global Database.QueryLocator start(Database.BatchableContext bc){
       return Database.getQueryLocator(str);
    }
    global void execute(Database.Batchablecontext bc, list<Account>acclist){
       logicMethod(acclist);
}
    global void finish(Database.Batchablecontext bc){
}
}