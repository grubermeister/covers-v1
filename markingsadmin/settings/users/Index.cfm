<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <cfinvoke 	component       =    "_components.users" 
                method          =    "getList" 
                ActiveOnly      =    "0"
                returnvariable  =    "users">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>Users</title>
    <cf_adminMetaData loadJQuery="1">

    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "desc" ]], 
            stateSave:      false,
            pageLength:     10,
            responsive:     true, 
            lengthMenu:     [[10, 25, 50, 100, 150, 200, -1], [10, 25, 50, 100, 150, 200, "All"]],
            scrollX:        true,
            scrollY:        true,
            scrollCollapse: false,
            bFilter:        true, // search form
            bPaginate:      true, // pagination
            bInfo:          false
        });
    } );
    </script>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">Users</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
					<li class="breadcrumb-item active" aria-current="page">Users</li> 
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/settings/users/details/" type="button" class="btn btn-success btn-sm">Add User</a></li>
				</ol>
			</nav>
		</div>
	</div>

    <div class="row mt-4">
        <div class="col-lg-12">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="user">Name</th>
                <th data-field="email">Email</th>
                <th data-field="state" class="text-center">Default State</th>
                <th data-field="states" class="text-center">States</th>
                <th data-field="admin" class="text-center">Admin</th>
                <cfif session.admin.ID EQ 1><th data-field="admin" class="text-center">Last Login</th></cfif>
                <th data-field="active" style="text-align: center;">Active</th>
                <th data-field="active" style="text-align: center;">Super Admin</th>
            </thead>
            <tbody>
                <cfoutput query="users">
                <cfinvoke component     =    "_components.states" 
                          method        =    "getList" 
                          StateID       =    "#nDefaultStateID#" 
                          returnvariable=    "stateInfo">
                </cfinvoke>
                <tr>
                    
                    <cfif session.admin.SuperAdmin EQ 1>
                        <td><a href="details/?userID=#nUserID#">#txtLastName#, #txtFirstName#</a></td> 
                    <cfelse>
                        <td>#txtLastName#, #txtFirstName#</td> 
                    </cfif>
                    
                    <td><a href="mailto:#txtEmail#">#txtEmail#</a></td>
                    <td class="text-center">#stateInfo.txtState#</td>
                    <td class="text-center">#TotalStates#</td>
                    <td class="text-center">#YesNoFormat(ynAdmin)#</td>
                    <cfif session.admin.ID EQ 1><td class="text-center"><cfif dtLastLogin IS NOT "">#DateFormat(dtLastLogin, 'm/d/yyyy')# @ #TimeFormat(dtLastLogin, 'h:mm tt')#<cfelse>-</cfif></td></cfif>
                    <td class="text-center">#YesNoFormat(ynActive)#</td>
                    <td class="text-center">#YesNoFormat(ynSuperAdmin)#</td>
                </tr>
                </cfoutput>
             </tbody>
            </table>
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>