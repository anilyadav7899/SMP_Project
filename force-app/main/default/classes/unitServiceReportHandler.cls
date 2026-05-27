/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : unitServiceReportHandler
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

With Sharing public class unitServiceReportHandler {
public static List<SMP_Unit_Service__c> getActiveServices(){
List<SMP_Unit_Service__c> services = [select Id,Is_Active__c,Service_Description__c,Service_Start_Date__c,Service_Type__c,Status__c,Unit_Cost__c,OwnerId from SMP_Unit_Service__c where Is_Active__c = true ORDER BY Service_End_Date__c  Asc];
return services;
}
}