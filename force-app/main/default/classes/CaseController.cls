public with sharing class CaseController {

    @AuraEnabled
    public static void escalateCase(Id caseId){

        // Get current user profile
        User u = [
            SELECT Id, Profile.Name
            FROM User
            WHERE Id = :UserInfo.getUserId()
            LIMIT 1
        ];

        // Allow only System Administrator
        if(u.Profile.Name != 'System Administrator'){
            throw new AuraHandledException('Only manager can escalate');
        }

        // Get case
        Case c = [
            SELECT Id, Priority
            FROM Case
            WHERE Id = :caseId
            LIMIT 1
        ];

        // Update
        c.Priority = 'High';
        update c;
    }
}