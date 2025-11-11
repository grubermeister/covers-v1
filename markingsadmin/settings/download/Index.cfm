<cfsilent>
	<cf_security version="1" adminOnly="0">
        
    <cfparam name="url.StateID" default="#session.admin.currentStateID#">
        
    <cfinvoke component         =    "_components.users" 
              method            =    "hasStateAccess" 
              StateID           =    "#url.StateID#" 
              UserID            =    "#session.admin.ID#"
              returnvariable    =    "hasAccess">
    </cfinvoke>
        
    <cfif hasAccess.RecordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/dashboard/">
    </cfif>
        
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              returnvariable    =    "stateInfo">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              returnvariable    =    "markings">
    </cfinvoke>

    <cfset theFilename = "Markings-" & #stateInfo.txtState# & "-" & #DateFormat(Now(),'mm-dd-yyyy')# & "-" & #TimeFormat(Now(),'HHMMSS')# & ".xls">

    <cfspreadsheet 
            action      =    "write" 
            filename    =    "#request.drivepath#\downloads\#theFilename#" 
            query       =    "markings" 
            overwrite   =    "true">
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
    <title><cfoutput>Download Markings</cfoutput></title> 

    <cf_adminMetaData loadJQuery="1">
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <cfoutput>
                <label class="text-primary heading">Download Markings for (#stateInfo.txtState#)</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <cfif session.admin.isAdmin EQ 1>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    </cfif>
					<li class="breadcrumb-item active" aria-current="page">Download Markings</li>
				</ol>
                </cfoutput>
			</nav>
		</div>
	</div>
</div>

<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            <p>&nbsp;</p>
            <cfoutput>
            <p align="center">File created: <a href="/downloads/#theFilename#" target="_blank">Download</a></p>
            </cfoutput>
            <p>&nbsp;</p>
        </div> 
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>