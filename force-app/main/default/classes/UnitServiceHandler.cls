/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : unitServiceHandler
 * Author          : <YourName>
 * Created Date    : May 12, 2026
 * Last Modified By: <YourName>
 * Last Modified On: May 12, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  May 12, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class UnitServiceHandler {
	// // SMP-107 Git Practice//
public static void handleBeforeInsert(list<SMP_Unit_Service__c>newServices){
for(SMP_Unit_Service__c suv :newServices){
	// block if name is empty //
	if(suv.Name == Null || suv.Name == ''){
		suv.addError('Name can not be  null or blank');
	}
	// check status //
	if(suv.Status__c == Null){
		suv.Status__c = 'Active';
		suv.Is_Active__c = true;
	}

}
}	

// called on before update //

public static void handleBeforeUpdate(list<SMP_Unit_Service__c>newServices){
	for(SMP_Unit_Service__c suv :newServices){
		if(suv.Service_End_Date__c != null){
			if(suv.Service_End_Date__c < Date.today()){
				suv.Status__c = 'InActive';
				suv.Is_Active__c = false;

			}
		}
	}
}
public static void handleAfterUpdate (List<SMP_Unit_Service__c> newlist , map<Id,SMP_Unit_Service__c> oldmap){
	List<Unit_Service_Change_Log__c> loglist = new List<Unit_Service_Change_Log__c>();
	for(SMP_Unit_Service__c newRec:newlist){
		SMP_Unit_Service__c oldrec = oldmap.get(newRec.Id);

		//check status was changed //
		if(newRec.Status__c != oldrec.Status__c){
			Unit_Service_Change_Log__c log1 = new Unit_Service_Change_Log__c();
			log1.Unit_Service__c = newRec.Id;
				log1.Field_Name__c = 'Status';
				log1.Old_Value__c = oldrec.Status__c;
				log1.New_Value__c = newRec.Status__c;
				log1.User__c = UserInfo.getUserId();
				log1.Changed_Date__c = System.now();
				loglist.add(log1);
		}
		// Check if service end data is changed //
		if(newRec.Service_End_Date__c != oldrec.Service_End_Date__c){
			Unit_Service_Change_Log__c log2 = new Unit_Service_Change_Log__c();
			log2.Unit_Service__c = newRec.Id;
			log2.Field_Name__c = 'Service End Date';
			log2.Old_Value__c = string.valueof(oldrec.Service_End_Date__c);
			log2.New_Value__c = string.valueof(newRec.Service_End_Date__c);
			log2.User__c =  UserInfo.getUserId();
			log2.Changed_Date__c = System.now();
			loglist.add(log2);
}
// check if service type is changed //
if(newRec.Service_Type__c != oldrec.Service_Type__c){
	Unit_Service_Change_Log__c log3 = new Unit_Service_Change_Log__c();
		log3.Unit_Service__c = newRec.Id;
			log3.Field_Name__c = 'Service type';
			log3.Old_Value__c = oldrec.Service_Type__c;
			log3.New_Value__c = newRec.Service_Type__c;
			log3.User__c =  UserInfo.getUserId();
			log3.Changed_Date__c = System.now();
			loglist.add(log3);
}
 // check if unit cost is changed //
 
if(newRec.Unit_Cost__c != oldrec.Unit_Cost__c){
	Unit_Service_Change_Log__c log4 = new Unit_Service_Change_Log__c();
	log4.Unit_Service__c = newRec.Id;
			log4.Field_Name__c = 'unit cost';
			log4.Old_Value__c = String.valueOf(oldrec.Unit_Cost__c);
			log4.New_Value__c = String.valueOf(newRec.Unit_Cost__c);
			log4.User__c =  UserInfo.getUserId();
			log4.Changed_Date__c = System.now();
			loglist.add(log4);
}
}
if(!loglist.isEmpty()){
	insert loglist;

	// send email for expired services //
	//only called if any service is changed to inactive //
	if(!newlist.isEmpty()){
		  sendExpiryEmail(newlist);
	}
}
	}

	// check custom permission //
	public static boolean checkCustomPermission(){
		Boolean canoverride = FeatureManagement.checkPermission('Can_Override_Expired_Service');
		return canoverride;
	} 
	public static void handleCustomSettingCheck(list<SMP_Unit_Service__c> newServices){
			sMP_Service_Config__c config = sMP_Service_Config__c.getInstance();
			if(config == null){
				return;
			}
			Integer graceperioddays = Integer.Valueof(config.Grace_Period_Days__c);
			Decimal maxunitcost = config.Max_Unit_Cost__c;
			Boolean isActive = config.Field1__c;
			for(SMP_Unit_Service__c suv:newServices){
				if(suv.Service_End_Date__c != null){
					if(suv.Service_End_Date__c < Date.today().addDays(-graceperioddays)){
						suv.Status__c = 'Inactive';
						suv.Is_Active__c = false;
					}
				}
				if(isActive && suv.Unit_Cost__c != null){
					if(suv.Unit_Cost__c > maxunitcost){
						suv.addError('unit cost cannot exceed rs' +maxunitcost+'.please contact your service manger');
					}
				}

			}
	}
 public static void handleCustomMetadataCheck(List<SMP_Unit_Service__c> newServices) {

        // Step 1 — create empty map to hold all rules
        // Key   = Service Type name   example 'Repair'
        // Value = full metadata record with Max Days and Approval flag
        Map<String, SMP_Service_Type_Config__mdt> configMap =
            new Map<String, SMP_Service_Type_Config__mdt>();

        // Step 2 — SOQL reads all 3 Custom Metadata records
        // runs ONCE before the loop — never inside loop
        // 200 records saving — still only 1 SOQL query
        // results stored in configMap for fast lookup inside loop
        for (SMP_Service_Type_Config__mdt mdt : [
            SELECT Label,
                   Service_Type__c,
                   Max_Duration_Days__c,
                   Requires_Approval__c
            FROM   SMP_Service_Type_Config__mdt
        ]) {
            // put each record into map
            // key   = 'Repair' or 'Maintenance' or 'Annual Contract'
            // value = that full metadata record
            configMap.put(mdt.Service_Type__c, mdt);
        }

        // Step 3 — now loop through Unit Service records being saved
        for (SMP_Unit_Service__c suv : newServices) {

            // Step 4 — skip if Service Type is empty
            // no point checking rules if user did not select a type
            // continue = skip this record go to next one
            if (suv.Service_Type__c == null) {
                continue;
            }

            // Step 5 — skip if no rule exists for this Service Type
            // example user selects 'Cleaning'
            // but no Cleaning record in Custom Metadata
            // configMap.containsKey('Cleaning') = false
            // skip safely — no error no crash
            if (!configMap.containsKey(suv.Service_Type__c)) {
                continue;
            }

            // Step 6 — get the rule for this service type from map
            // suv.Service_Type__c = 'Repair'
            // configMap.get('Repair') returns the Repair row
            // rule now holds — Max=30, Approval=true
            // if user selected Maintenance
            // rule would hold — Max=365, Approval=false
            // same variable name — different data — depends on user selection
            SMP_Service_Type_Config__mdt rule = configMap.get(suv.Service_Type__c);

            // Step 7 — check max duration
            // only runs if both dates are filled
            if (suv.Service_Start_Date__c != null && suv.Service_End_Date__c != null) {

                // daysBetween calculates number of days between two dates
                // example Start = 01/05/2026  End = 20/06/2026
                // duration = 50 days
                Integer duration = suv.Service_Start_Date__c.daysBetween(
                    suv.Service_End_Date__c
                );

                // compare duration with max allowed from Custom Metadata
                // Repair max = 30 — user entered 50 days
                // 50 > 30 = true — addError fires — record blocked
                // Maintenance max = 365 — user entered 50 days
                // 50 > 365 = false — no error — record saves
                if (duration > Integer.valueOf(rule.Max_Duration_Days__c)) {
                    suv.addError(
                        suv.Service_Type__c +
                        ' service cannot exceed ' +
                        Integer.valueOf(rule.Max_Duration_Days__c) +
                        ' days. Current duration is ' + duration + ' days.'
                    );
                }
            }

            // Step 8 — check if approval required
            // Repair       — Requires_Approval__c = true  — blocked
            // Maintenance  — Requires_Approval__c = false — allowed
            // Annual Contract — Requires_Approval__c = true — blocked
            if (rule.Requires_Approval__c == true) {
                suv.addError(
                    suv.Service_Type__c +
                    ' service type requires Manager approval. ' +
                    'Please submit for approval instead of saving directly.'
                );
            }
        }
    }

public static void handleCustomSettingChecking(List<SMP_Unit_Service__c> newservices){
	for(SMP_Unit_Service__c suv:newservices){
		if(suv.Service_End_Date__c != null){
			if(suv.Service_End_Date__c < Date.today().addDays(-7)){
				suv.Status__c = 'Inactive';
				suv.Is_Active__c  = false;
			}
		}
		// cost check //
		if(suv.Unit_Cost__c != null && suv.RecordTypeId != null){
			String recordTypeName  = getRecordTypeName(suv.RecordTypeId);
				if(recordTypeName == 'Internal Service'){
					if(suv.Unit_Cost__c >50000){
						suv.addError('unit cost cannot exceed 50000');
					}
				}
			}
		}
	}
public static String getRecordTypeName(Id recordTypeId){
	Map<Id,Schema.RecordTypeInfo> recordTypeMap = schema.SObjectType.SMP_Unit_Service__c.getRecordTypeInfosById();
	if(recordTypeMap.containsKey(recordTypeId)){
		return recordTypeMap.get(recordTypeId).getDeveloperName();
	}
	return '';
}

// PR + Deployment practice change 
Public Static void sendExpiryEmail(List<SMP_Unit_Service__c>expiredServices){
	List<EmailTemplate>templates   = [SELECT Id,Name FROM EmailTemplate WHERE DeveloperName = 'SMP_Service_Expiry_Notification' WITH SECURITY_ENFORCED LIMIT 1];
	if(templates.isEmpty()){
		system.debug('Email template is not found -- SMP_Service_Expiry_Notification');
		return;
	}
	  List<Messaging.SingleEmailMessage> emailsToSend =
        new List<Messaging.SingleEmailMessage>();
	Id templateId = templates[0].Id;
	List<User> mangers = [select id,email from user WHERE profile.name = 'SMP Service Manager' AND IsActive = true WITH SECURITY_ENFORCED LIMIT 1];
	if(mangers.isEmpty()){
		system.debug('No active service manger is fouund to send email');
		return ;
	}
	for(SMP_Unit_Service__c suv:expiredServices){
		Messaging.singleEmailMessage mail = New Messaging.singleEmailMessage();
		mail.setTemplateId(templateId);
		mail.setToAddresses(new list<string>{mangers[0].email});
		mail.setWhatId(suv.Id);
		mail.setTargetObjectId(mangers[0].Id);
		mail.setSaveAsActivity(false);
		emailsToSend.add(mail);
	}
	if(!emailsToSend.isEmpty()){
		Messaging.sendEmail(emailsToSend);
	}
}
}