/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : contactPermissionService
 * Author          : <YourName>
 * Created Date    : Apr 28, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Apr 28, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Apr 28, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class contactPermissionService {

	public static void updateContactDescription(String name ,Boolean isAllow){
		contact con = [select id,lastName from contact where name =:name];

		boolean hadpermission = false;
		 List<PermissionSetAssignment> plist = [select id,permissionset.name from PermissionSetAssignment where AssigneeId =:UserInfo.getUserId()];
		 for(PermissionSetAssignment pp:plist){
			if(pp.permissionset.name == 'Experience_Profile_Manager'){
				hadpermission = true;
				break;
			}
		 }
		 if(hadpermission && isAllow == true){
			con.Description = 'updated by permitted user';
		 }else{
			con.addError('not allowed to update');
		 }

	}

}