public class FutureAcountRatingUpdate {
    public static void updateAccRating(set<Id>accountIds){
        List<Account> aclist = [select id,name,rating from account where id IN :accountIds];
        for(Account ac:aclist){
            if(ac.AnnualRevenue != null){
                if(ac.AnnualRevenue >100000000){
                    ac.rating = 'hot';
                }else if(ac.AnnualRevenue > 5000000){
                    ac.rating = 'warm';
                }
                else{
                    ac.rating = 'cold';
                }
            }
        }
        if(!aclist.isEmpty()){
            update aclist;
        }
        
}
}