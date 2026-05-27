trigger unitServiceTrigger on SMP_Unit_Service__c(before insert, before update, after update) {
	if(Trigger.IsBefore && Trigger.IsInsert){
		UnitServiceHandler.handleBeforeInsert(Trigger.new);
	}
	if(Trigger.IsBefore && trigger.IsUpdate){
		UnitServiceHandler.handleBeforeUpdate(Trigger.new);
		 UnitServiceHandler.handleCustomSettingCheck(Trigger.new);
		UnitServiceHandler.handleCustomMetadataCheck(trigger.new);
	}
	if(trigger.IsAfter && trigger.isUpdate){
		UnitServiceHandler.handleAfterUpdate(trigger.new,trigger.oldmap);
	}
}