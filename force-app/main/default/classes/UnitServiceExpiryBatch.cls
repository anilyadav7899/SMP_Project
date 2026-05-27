/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : UnitServiceExpiryBatch
 * Author          : <YourName>
 * Created Date    : May 14, 2026
 * Last Modified By: <YourName>
 * Last Modified On: May 14, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  May 14, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

global 	without sharing class UnitServiceExpiryBatch implements Database.Batchable<sObject> {
	global Database.QueryLocator start(DataBase.BatchableContext bc){
				return Database.getQueryLocator([ SELECT Id,
                   Name,
                   Status__c,
                   Is_Active__c,
                   Service_End_Date__c,
                   OwnerId
            FROM   SMP_Unit_Service__c
            WHERE  Is_Active__c = true
            AND    Service_End_Date__c < TODAY]);
	}
	global void execute(DataBase.BatchableContext bc, List<SMP_Unit_Service__c> scope){
		List<SMP_Unit_Service__c> toUpdate = new List<SMP_Unit_Service__c>();
		for(SMP_Unit_Service__c suv:scope){
			suv.Status__c = 'Inactive';
			suv.Is_Active__c = false;
			toUpdate.add(suv);
		}
		if(!toUpdate.isEmpty()){
			update toUpdate;
		}
	}
    global void finish(DataBase.BatchableContext bc){
		system.debug('UnitServiceExpiryBatch completed successfully.');
	}
}