public class AccountRting {
    public static Map<string,list<Account>> groupAccountsByRating(List<Account> aclist){
        map<string,list<Account>> accountsByRating = new map<string,list<Account>>();
        for(Account ac:aclist){
            if(!accountsByRating.containskey(ac.rating)){
                accountsByRating.put(ac.rating,new list<Account>());
            }
        }
        return accountsByRating;
    }
}