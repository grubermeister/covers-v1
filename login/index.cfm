<cfparam  name="displayError" default="false">

<cfif structKeyExists(form, "submit")>

    <cfset result = createObject("component", "_components.clientAuthentication").loginClient(
        email = form.email,
        password = form.password
    )>
    
    <cfif result.success>
        <cflocation  url="/homedemo.cfm" addtoken="no">
    <cfelse>
        <cfset displayError = true>
    </cfif>
</cfif>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="/_css/bootstrap.min.css" rel="stylesheet" type="text/css"> 
    <link href="/_css/font-awesome.min.css" rel="stylesheet" type="text/css"> 
    <link href="/_css/bootstrap-datepicker.min.css" rel="stylesheet" type="text/css">
    <link href="/_css/app.css" rel="stylesheet" type="text/css">
    <link href="/_css/bootstrapValidator.css" rel="stylesheet" type="text/css">
    <link href="/_scripts/dataTable/css/dataTables.bootstrap.min.css" rel="stylesheet" type="text/css">
    <link href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="//maxcdn.bootstrapcdn.com/bootstrap/3.3.6/js/bootstrap.min.js"></script>
    <script src="//ajax.aspnetcdn.com/ajax/jquery.validate/1.15.0/jquery.validate.min.js"></script>
    <script src="//ajax.aspnetcdn.com/ajax/jquery.validate/1.15.0/additional-methods.min.js"></script>
    <script src="/_scripts/bootstrap-datepicker.min.js"></script>
    <script src="/_scripts/bootstrapValidator.js"></script>
    <script src="/_scripts/dataTable/js/jquery.dataTables.js"></script>
    <script src="/_scripts/dataTable/js/dataTables.bootstrap.min.js"></script>
    <script src="//code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <script src="/_scripts/app.js" type="text/javascript"></script>
    <link href="/_css/admin.css" rel="stylesheet" type="text/css"> 
    <link rel="shortcut icon" href="/_images/favicon.ico" type="image/x-icon">
    <link rel="icon" href="/_images/favicon.ico" type="image/x-icon">
</head>
<body class="d-flex justify-content-center align-items-center vh-100">
    <div class="card p-4" style="width: 100%; max-width: 400px;">
        <p class="text-center mb-0"><img src="/_images/favicon.png" width="130" height="101" alt="logo" /></p>
        <h3 class="text-center mb-4">User Login</h3>
        <cfif displayError>
            <cfoutput><div class="alert alert-danger">#result.message#</div></cfoutput>
        </cfif>

        <form id="loginForm" method="POST" action="">
            <div class="form-group">
                <label for="email">Email Address<span class="text-danger">*</span></label>
                <input type="email" name="email" class="form-control" id="email" placeholder="Enter email" >
            </div>
            <div class="form-group">
                <label for="password">Password<span class="text-danger">*</span></label>
                <input type="password" name="password" class="form-control" id="password" placeholder="Enter password" >
            </div>
            <div class="d-flex justify-content-between align-items-center">
              <button type="submit" name="submit" class="btn btn-primary ">Login</button>
              <a href="#">Forgot your password?</a>
            </div>
            <div class="mt-5 text-center">
                <div>Don't have an account? <a href="/register">Register here</a><div>
            </div>
        </form>
    </div>
</body>
</html>

<script>
$(document).ready(function () {
    // Initialize jQuery Validation
    $("form").validate({
        rules: {
            email: {
                required: true,
                email: true
            },
            password: {
                required: true
            }
        },
        messages: {
            email: {
                required: "Please enter your email.",
                email: "Please enter a valid email address."
            },
            password: {
                required: "Please provide a password."
            }
        },
        errorElement: "div",
        errorClass: "text-danger",
        highlight: function(element) {
            $(element).addClass("is-invalid");
        },
        unhighlight: function(element) {
            $(element).removeClass("is-invalid");
        },
        submitHandler: function(form) {
            form.submit(); 
        }
    });
});
</script>
