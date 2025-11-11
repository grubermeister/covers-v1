<!--- <cfdump  var="#session#" abort="true"> --->
<cfoutput> <p>Welcome #session.client.firstName# #session.client.lastName#</p></cfoutput>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8"> 
	<title>Markings Dashboard</title>
    <cf_adminMetaData loadJQuery="1">

</head>
<body>
<div class="navbar navbar-default navbar-static-top" role="navigation">
            <div class="container">
                <div class="navbar-header">
                    <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
                        <span class="sr-only">Toggle navigation</span>
                        <span class="icon-bar"></span>
                        <span class="icon-bar"></span>
                        <span class="icon-bar"></span>
                    </button>
                    
                    <a class="navbar-brand" href="<cfoutput>#request.adminFolder#</cfoutput>/markings/" style="padding-top: 0px;">
                        <img src="/_images/admin/cover-logo.png" alt="" style="height: 50px">
                    </a>
                </div>
                <div class="navbar-collapse collapse">
                    <ul class="nav navbar-nav navbar-right"> 
                        <cfoutput>
                        <li><a href="/markingsadmin/markings/"><span class="fa fa-home"></span> Dashboard</a></li>
<!---                         <cfif session.admin.isAdmin EQ 1> 
                            <li><a href="/markingsadmin/settings/"><i class="fa fa-cog"></i> Settings</a></li>
                        </cfif>--->
                        <li><a href="/markingsadmin/logout/"><span class="fa fa-power-off"></span> Logout</a></li>
                        <li><a style="font-weight: bold;" href="/markingsadmin/markings/list/">Current State: <span style="color:red;"><cfoutput>#session.admin.currentState#</cfoutput></span></a></li>
                        </cfoutput>
					</ul>
                </div><!-- navbar-collapse collapse -->
            </div>
        </div>
</body>
</html>