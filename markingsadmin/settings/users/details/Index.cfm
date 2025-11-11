<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <!--- Form submitted --->
    <cfif ParameterExists(form.FormAction)>
        <cfif ListFind(form.nStateID, form.nDefaultStateID) EQ 0>
            <cfset form.nStateID = ListAppend(form.nStateID, form.nDefaultStateID)>
        </cfif>
        
        <cfif form.FormAction IS "Update">
            <cfinvoke component="_components.users" method="updateData" argumentcollection="#form#"></cfinvoke>
        <cfelseif form.FormAction IS "Add">
            <cfinvoke component="_components.users" method="addData" argumentcollection="#form#"></cfinvoke>
            <cflocation addtoken="No" url="/markingsadmin/settings/users/">
        </cfif>
    </cfif>
            
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              ActiveOnly        =    "0" 
              returnvariable    =    "states">
    </cfinvoke>

    <cfif ParameterExists(url.UserID)>
        <cfinvoke component     =    "_components.users" 
                  method        =    "getList" 
                  UserID        =    "#url.UserID#" 
                  ActiveOnly    =    "0" 
                  returnvariable=    "qry">
        </cfinvoke>
        
        <cfinvoke component     =    "_components.users" 
                  method        =    "getUserStates" 
                  UserID        =    "#url.UserID#" 
                  returnvariable=    "qryUserStates">
        </cfinvoke>

        <cfscript>
        FormAction = "Update"; 
        PagePurpose = "Edit User"; 
        ID = qry.nUserID;
        DefaultStateID = qry.nDefaultStateID;
        FirstName = qry.txtFirstName;
        LastName = qry.txtLastName;
        Email = qry.txtEmail;
        Password = qry.txtPassword;
        Admin = qry.ynAdmin;
        SuperAdmin = qry.ynSuperAdmin;
        Deleted = qry.ynDeleted;
        Active = qry.ynActive;
        UserStates = ValueList(qryUserStates.txtState);
        </cfscript>
    <cfelse>
        <cfscript>
        FormAction = "Add"; 
        PagePurpose = "Add User"; 
        ID = 0;
        DefaultStateID = 1;
        FirstName = "";
        LastName = "";
        Email = "";
        Password = "tempPassword";
        Admin = 1;
        SuperAdmin = 0;
        Deleted = 0;
        Active = 1;
        UserStates = "";
        </cfscript>
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>User Details</title>

    <cf_adminMetaData loadJQuery="1">
    <style>
        .row {margin-bottom:8px;}
        .fieldName {font-weight: bold;}
    </style>

    <script language="JavaScript">
    $(document).ready( function () {
        $.fn.dataTable.moment('MM/DD/YYYY HH:mm'); // for date sorting 
        $('#logData').DataTable({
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
            bInfo:          true
        });
    } );

    function toggle(source) {
        checkboxes = document.getElementsByName('nStateID');
        for(var i=0, n=checkboxes.length;i<n;i++) {
            checkboxes[i].checked = source.checked;
        }
    }
    </script>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">User Details <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif></label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/users/">Users</a></li>
					<li class="breadcrumb-item active" aria-current="page">User Details</li> 
				</ol>
			</nav>
		</div>
	</div>
	
    <!--- Content --->
    <cfform method="post" action="/markingsadmin/settings/users/details/?userID=#ID#" enctype="multipart/form-data">
	<div class="row mt-4">
		<div class="col-lg-4">
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">First Name:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtFirstName" type="Text" name="txtFirstName" value="#FirstName#" maxlength="50" class="form-control" required="yes" message="First Name is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Last Name:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtLastName" type="Text" name="txtLastName" value="#LastName#" maxlength="50" class="form-control" required="yes" message="Last Name is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Email:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtEmail" type="Text" validate="email" name="txtEmail" value="#Email#" maxlength="50" class="form-control" required="yes" message="Valid Email is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Password:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtPassword" type="Text" name="txtPassword" value="#Password#" maxlength="50" class="form-control" required="yes" message="Password is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Main State:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="nDefaultStateID" class="form-control">
                        <cfoutput query="states">
                        <option value="#nStateID#" <cfif DefaultStateID EQ nStateID>selected</cfif>>#txtState#</option>
                        </cfoutput>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Admin:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynAdmin" class="form-control">
                        <option value="0" <cfif Admin EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif Admin EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Status:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynActive" class="form-control">
                        <option value="1" <cfif Active EQ 1>selected</cfif>>Active</option>
                        <option value="0" <cfif Active EQ 0>selected</cfif>>Inactive</option>
                    </select>
                </div>
            </div>
            <div class="row mt-4">
                <div class="col-lg-4 fieldName">Deleted:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynDeleted" class="form-control">
                        <option value="0" <cfif Deleted EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif Deleted EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Super Admin:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynSuperAdmin" class="form-control">
                        <option value="0" <cfif SuperAdmin EQ 0>selected</cfif> >No</option>
                        <option value="1" <cfif SuperAdmin EQ 1>selected</cfif> >Yes</option>
                    </select>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-12">&nbsp;</div>
            </div>
        </div>
        
        <div class="col-lg-2">
            <input type="checkbox" onClick="toggle(this)" /> <strong>SELECT ALL</strong><br /><br />
            
            <cfif UserStates CONTAINS "Alabama">
                <cfinput name="nStateID" value="1" type="Checkbox" checked required="Yes" message="Select at least 1 state"> Alabama<br />      
            <cfelse>
                <cfinput name="nStateID" value="1" type="Checkbox" required="Yes" message="Select at least 1 state"> Alabama<br />      
            </cfif>
                
            <cfoutput query="states" startrow="2" maxrows="10">
                <cfif UserStates CONTAINS "#txtState#">
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox" checked> #txtState#<br />      
                <cfelse>
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox"> #txtState#<br />      
                </cfif>
            </cfoutput>
        </div> 
        <div class="col-lg-2">
            <cfoutput query="states" startrow="12" maxrows="13">
                <cfif UserStates CONTAINS "#txtState#">
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox" checked> #txtState#<br />      
                <cfelse>
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox"> #txtState#<br />      
                </cfif>
            </cfoutput>
        </div>    
        <div class="col-lg-2">
            <cfoutput query="states" startrow="25" maxrows="13">
                <cfif UserStates CONTAINS "#txtState#">
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox" checked> #txtState#<br />      
                <cfelse>
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox"> #txtState#<br />      
                </cfif>
            </cfoutput>
        </div>    
        <div class="col-lg-2">
            <cfoutput query="states" startrow="38">
                <cfif UserStates CONTAINS "#txtState#">
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox" checked> #txtState#<br />      
                <cfelse>
                    <cfinput name="nStateID" value="#nStateID#" type="Checkbox"> #txtState#<br />      
                </cfif>
            </cfoutput>
            <br />
                
            <cfoutput>
            <cfinput type="hidden" name="nUserID" value="#ID#">
            <button type="submit" name="FormAction" value="#FormAction#" class="btn btn-primary btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> #FormAction# User </strong>
            </cfoutput>
        </div>    
    </div>
    </cfform> 
</div>

<cf_adminFooter version="1">

</body>
</html>