public class AccConMap {
public map<Id,list<contact>> accConlistMap;
    public AccConMap(){
	accConlistMap = new map<Id,list<contact>>();
        List<Account>aclist = [select id,name,(select id,LastName from contacts) from Account];
        for(Account ac:aclist){
            accConlistMap.put(ac.Id,ac.contacts);
}
        
        system.debug('mapfull'+accConlistMap);
        system.debug('mapkeys'+accConlistMap.keyset());
        system.debug('mapvalues'+accConlistMap.values());
}
}