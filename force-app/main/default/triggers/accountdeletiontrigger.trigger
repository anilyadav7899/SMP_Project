trigger accountdeletiontrigger on Account(before delete) {
	if(trigger.isBefore && trigger.isDelete){
		accountDeletionHandler.preventDelete(trigger.old);
        accountContactDuplicateHandler.duplicatePrevent(trigger.old);
}
	
}