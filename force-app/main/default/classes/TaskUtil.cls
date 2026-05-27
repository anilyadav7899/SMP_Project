/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : taskUtil
 * Author          : <YourName>
 * Created Date    : Apr 27, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 27, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 27, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class TaskUtil {
 
 public static string getTaskPriority(string leadstate){
 if(string.isBlank(leadstate) || leadstate.length()>2 ){
	return null;
 }
 string taskpriority;
 if(leadstate == 'CA'){
 taskpriority = 'high';
 } 
 else{
taskpriority = 'normal';
 }
return taskpriority;	
 }
}