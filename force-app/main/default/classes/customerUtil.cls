/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : customerUtil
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

public class customerUtil {
public static string spendAmount(Decimal spending){
 if(spending == null || spending < 0){
	return 'invalid';
	 }
	 if(Spending >= 100000){
		return 'Premium';
	 }
	else if(Spending >= 50000){
		return 'Gold';
	 }
	else if(Spending >= 10000){
		return 'Silver';
	 }
	else{
		return 'bronze';
	 }
}
	}