<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Reset Password</title>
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
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background-color: #f8f9fa;
        }
    </style>
</head>
<body>
<div id="container" class="panel-container">
    <div id="contentStrip" class="container-fluid">
        <div id="content" class="container">
            <div class="panel panel-default">
                <div class="panel-body">
                    <h1>Reset Password</h1>

                    <cfif structKeyExists(url, "token")>
                        <cfset token = url.token>

                        <cfif isDefined("form.newPass")>
                            <!-- Check if the new password and confirm password match -->
                            <cfif form.newPass EQ form.confirmPass>
                                <!-- Check if the token is valid -->
                                <cfquery name="checkToken" datasource="#request.worldcoversDSN#">
                                    SELECT txtFirstName, txtEmail, txtPassword
                                    FROM tblUsers
                                    WHERE reset_token = <cfqueryparam value="#token#" cfsqltype="CF_SQL_VARCHAR">
                                    AND ynActive = 1
                                    AND ynDeleted = 0
                                </cfquery>
                                <cfif checkToken.recordcount EQ 1>
                                    <!-- Update the user's password -->
                                    <!--- <cfdump var="#checkToken.recordcount#" abort="true"> --->
                                    <cfquery name="updatePassword" datasource="#request.worldcoversDSN#">
                                        UPDATE tblUsers
                                        SET txtPassword = <cfqueryparam value="#form.newPass#" cfsqltype="CF_SQL_VARCHAR">,
                                            reset_token = ' '
                                        WHERE reset_token = <cfqueryparam value="#token#" cfsqltype="CF_SQL_VARCHAR">
                                        AND ynActive = 1
                                        AND ynDeleted = 0
                                    </cfquery>

                                    <div class="alert alert-success">
                                        <p><span class="glyphicon glyphicon-check"></span>
                                        Your password has been reset successfully.</p>
                                    </div>
                                <cfelse>
                                    <div class="alert alert-danger">
                                        <p><span class="glyphicon glyphicon-remove"></span>
                                        Invalid or expired token. Please try again.</p>
                                    </div>
                                </cfif>
                            <cfelse>
                                <div class="alert alert-danger">
                                    <p><span class="glyphicon glyphicon-remove"></span>
                                    Passwords do not match. Please try again.</p>
                                </div>
                                <!-- Keep the form visible and preserve entered values -->
                                <cfoutput>
                                    <form method="post" action="resetpassword.cfm?token=#token#">
                                        <div class="form-group">
                                            <label for="newPass">New Password:</label>
                                            <input type="password" class="form-control" id="newPass" name="newPass" placeholder="Enter New Password" value="#form.newPass#" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="confirmPass">Confirm Password:</label>
                                            <input type="password" class="form-control" id="confirmPass" name="confirmPass" placeholder="Confirm Password" value="#form.confirmPass#" required>
                                        </div>
                                        <input class="btn btn-primary" type="submit" value="Submit">
                                    </form>
                                </cfoutput>
                            </cfif>
                        <cfelse>
                            <form method="post" action="resetpassword.cfm?token=<cfoutput>#token#</cfoutput>">
                                <div class="form-group">
                                    <label for="newPass">New Password:</label>
                                    <input type="password" class="form-control" id="newPass" name="newPass" placeholder="Enter New Password" required>
                                </div>
                                <div class="form-group">
                                    <label for="confirmPass">Confirm Password:</label>
                                    <input type="password" class="form-control" id="confirmPass" name="confirmPass" placeholder="Confirm Password" required>
                                </div>
                                <input class="btn btn-primary" type="submit" value="Submit">
                            </form>
                        </cfif>
                    <cfelse>
                        <div class="alert alert-danger">
                            <p><span class="glyphicon glyphicon-remove"></span>
                            Invalid request. Token is missing.</p>
                        </div>
                    </cfif>
                    <p>&nbsp;</p>
                    <p align="center"><a href="<cfoutput>#request.adminFolder#/</cfoutput>" class="btn btn-info btn-lg" role="button">Back to Login</a></p>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
