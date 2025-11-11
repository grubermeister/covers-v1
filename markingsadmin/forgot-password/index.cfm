<cfsilent>
    <cfset local.emailSent = 0>

    <cfif isDefined('form.EmailAddress')>
        
        <cfquery name="checkEmail" datasource="#request.worldcoversDSN#">
            SELECT  txtFirstName, txtEmail, txtPassword
            FROM    tblUsers
            WHERE 	txtEmail = <cfqueryparam value="#form.EmailAddress#" cfsqltype="CF_SQL_VARCHAR">
            AND     ynActive = 1
            AND     ynDeleted = 0
        </cfquery>


        <cfif checkEmail.recordcount NEQ 0>
            <cfset token = createUUID()>

            <cfquery name="updateResetToken" datasource="#request.worldcoversDSN#">
                UPDATE tblUsers
                SET reset_token = <cfqueryparam value="#token#" cfsqltype="CF_SQL_VARCHAR">
                WHERE txtEmail = <cfqueryparam value="#form.EmailAddress#" cfsqltype="CF_SQL_VARCHAR">
                AND ynActive = 1
                AND ynDeleted = 0
            </cfquery>

            <cfset link = "https://www.worldcovers.org/markingsadmin/forgot-password/resetPassword.cfm?token=#token#">
            <!--- <cfdump var="#link#" abort="true"> --->
            <cftry>

            <cfsavecontent variable="emailBody">
                <!DOCTYPE html>
                <html>
                    <head>
                        <style>
                            body {
                                padding: 0;
                                margin: 0;
                            }
                            .mail-template {
                                background-color: #e1e1e2;
                                height: 100vh;
                            }
                            .mail-template .mail-template-container {
                                max-width: 700px;
                                margin: auto;
                                position: relative;
                            }
                            .mail-template .mail-template-header {
                                padding: 20px;
                                background-color: #5cb85c;
                                display: flex;
                                align-items: center;
                                justify-content: center;
                            }
                            .mail-template .logo {
                                display: block;
                                width: 100%;
                            }
                            .mail-template .logo img {
                                height: auto;
                                width: auto;
                            }
                            .mail-template .mail-template-wrapper {
                                padding: 20px;
                                width: 700px;
                                position: absolute;
                                top: -50px;
                                margin-top: -50px;
                            }
                            .mail-template .mail-template-wrapper .template-footer {
                                text-align: center;
                            }
                            .mail-template .mail-template-wrapper .template-content-box {
                                border-radius: 8px;
                                background-color: #FFFFFF;
                                box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
                            }
                            .mail-template .mail-template-wrapper .template-content-box .template-content {
                                padding: 30px;
                            }
                            .mail-template .mail-template-wrapper .template-content-box .top-header {
                                padding: 20px;
                            }
                            .mail-template .mail-template-wrapper .template-content-box .template-footer {
                                padding: 20px 0;
                                background-color: #5cb85c;
                                border-bottom-left-radius: 5px;
                                border-bottom-right-radius: 5px;
                            }
                            .mail-template .mail-template-wrapper .template-content-box .template-footer p {
                                margin: 0px;
                                color: #fff;
                            }
                            p {
                                margin-top: 0;
                                margin-bottom: 1rem;
                                color: #000;
                            }
                            .top-header .checked-logo {
                                margin-top: 30px;
                                display: block;
                                width: 100%;
                                text-align: center;
                            }
                            .top-header .checked-logo img {
                                height: 100px;
                                width: 100px;
                                border-radius: 50%;
                                filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);
                            }
                        </style>
                    </head>
                    <body>
                        <div class="mail-template">
                            <div class="mail-template-header" style="display: flex;align-items: center;justify-content: center;text-align:center;">
                                <div class="logo">
                                    <img src="https://www.worldcovers.org/email-templates/logo.png" alt="logo">
                                </div>
                            </div>
                            <div class="mail-template-container">
                                <div class="mail-template-wrapper" style="margin-top: -50px;">
                                    <div class="template-content-box">
                                        <div class="top-header">
                                            <div class="checked-logo">
                                                <img src="https://www.worldcovers.org/email-templates/icon.png" alt="checked" style="filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);">
                                            </div>
                                        </div>
                                        <div class="template-content">
                                            <p>Dear <cfoutput>#checkEmail.txtFirstName#</cfoutput>, </p>
                                            
                                            <p>You have requested to reset your password. Please use the following link to reset your password:</p>
                                            <p><strong>Here is your change password link:</strong> <cfoutput>#link#</cfoutput>.</p>
                                            <p>If you did not request this, please ignore this email.</p>                                       
                                            <p>Regards,</p>
                                            <p>Worldcovers</p>
                                        </div>
                                        <div class="template-footer">
                                            <p>© 2024 Worldcovers. All rights reserved.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </body>
                </html>
            </cfsavecontent>

            <cfmail from="admin@worldcovers.org" to="#form.EmailAddress#"   subject="Forget Password" type="html"                  server="mail13.ezhostingserver.com"
                username="admin@worldcovers.org"
                password="APMCmail1847!"
                port="587" useTLS="true">

                #emailBody#

            </cfmail>
            <cfset local.emailSent = 1>
            <cfcatch>
                <cfdump var="#cfcatch#" abort="true">
            </cfcatch>
        </cftry>
    </cfif>
        <!--- <cfif qry.RecordCount EQ 1>
            <cfmail from      =    "#request.EmailAddress#" 
                    to        =    "#form.EmailAddress#"
                    subject   =    "WorkBreak.Org Password" 
                    type      =    "html" 
                    port      =    "587" 
                    useTLS    =    "true"  
                    server    =    "pod51011.outlook.com" 
                    username  =    "#request.EmailAddress#" 
                    password  =    "#request.EmailPassword#">
            <p>#qry.txtFirstName#, </p> 
            <p>Here is your password: #qry.txtPassword#</p>
            </cfmail>
            
            <cfset local.emailSent = 1>
        </cfif> --->
	</cfif>
</cfsilent>
<!doctype html>
<html>
    <head>
        <meta charset="utf-8">
        <title>Retrieve Password</title>
        <meta name="description" content="Retrieve Password">
        <meta name="ROBOTS" content="index, follow">
        <meta name="REVISIT-AFTER" content="2 days">
        <cf_adminMetaData loadJQuery="1">
        
        <!-- Bootstrap CSS -->
        <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
        
        <!-- Custom CSS -->
        <style>
            /* Centering the panel */
            .panel-container {
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .panel-body {
                /* width: 400px; */
                padding: 20px;
                border: 1px solid #ccc;
                border-radius: 5px;
                background-color: #f8f9fa;
            }
        </style>
    </head>

<body>

<div id="container">
    <div id="contentStrip" class="container-fluid panel-container">
        <div id="content" class="container">
        	<div class="panel panel-default"> 
                <div class="panel-body">
                    <h1>Forgot Password?</h1>
                    
					<cfif NOT isDefined('form.EmailAddress')>
                    	<p>Use the form below to submit your email and reset your password.</p>
					</cfif>
                    
                    <cfif isDefined('form.EmailAddress')>
						<cfif local.emailSent EQ 0>
                            <div class="alert alert-danger">
                                <p><span><span class="glyphicon glyphicon-remove"></span></span>
                                No record found that matches that email 
                                address. Please try again.</p>
                            </div>
                            
                            <div class="col-lg-12">
                                <form method="post" action="#request.adminFolder#/forgot-password/">
                                    <div class="form-group">  
                                        <label for="inputEmail">Email Address:</label>
                                        <input type="text" class="form-control" id="inputEmail" name="EmailAddress"  placeholder="Email Address" required="Yes">
                                    </div>
                                    <input class="btn btn-primary" type="submit" value="Submit">
                                </form>
                                <p>&nbsp;</p>
                            </div>
                        <cfelse>
                            <div class="alert alert-success">
                                <p><span><span class="glyphicon glyphicon-check"></span></span>
                                Your change password link has been sent.</p>
                            </div>
                        </cfif>
					<cfelse>
                        <div class="col-lg-12">
                            <form method="post" action="#request.adminFolder#/forgot-password/">
                                <div class="form-group">  
                                    <label for="inputEmail">Email Address:</label>
                                        <input type="text" class="form-control" id="inputEmail" name="EmailAddress" placeholder="Email Address" required="Yes">
                                </div>
                                <input class="btn btn-primary" type="submit" value="Submit">
                            </form>
                            <p>&nbsp;</p>
                        </div>
                    </cfif>
                    <p>&nbsp;</p>
                    <cfoutput>
                    <p align="center"><a href="#request.adminFolder#/" class="btn btn-info btn-lg" role="button">Back to Login</a></p>
                    <p>&nbsp;</p>
                    </cfoutput>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>