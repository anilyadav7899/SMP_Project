/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : unitServiceExpiryScheduler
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

global Without sharing class unitServiceExpiryScheduler implements Schedulable {
global void execute(SchedulableContext  sc){
	UnitServiceExpiryBatch batch = New UnitServiceExpiryBatch();
	DataBase.executeBatch(batch,200);
}
}