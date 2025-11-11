<cfparam  name="displayError" default="false">

<cfif structKeyExists(form, "submit")>

    <cfset result = createObject("component", "_components.clientAuthentication").registerClient(
        firstName = form.firstName,
        lastName = form.lastName,
        state = form.state,
        email = form.email,
        password = form.password
    )>
    
    <cfif result.success>
        <cflocation  url="/homedemo.cfm" addtoken="no">
    <cfelse>
        <cfset displayError = true>
    </cfif>
</cfif>

<!--- Get states list --->
<cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  returnvariable    =    "states">
</cfinvoke>

<!DOCTYPE html> 
<html lang="en"> 
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>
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
        <h3 class="text-center mb-4">User Registration</h3>
        <cfif displayError>
            <cfoutput><div class="alert alert-danger">#result.message#</div></cfoutput>
        </cfif>
        <form method="POST" action="">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="firstName">First Name<span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="firstName" name="firstName" placeholder="Enter first name" >
                </div>
                <div class="form-group col-md-6">
                    <label for="lastName">Last Name<span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="lastName" name="lastName" placeholder="Enter last name" >
                </div>
            </div>
            <div class="form-group">
                <label for="state">State</label>
                <select name="state" id="nStateID" class="form-control">
                    <cfoutput query="states">
                        <option value="#nStateID#">#txtState#</option>
                    </cfoutput>
                </select>
            </div>
            <div class="form-group">
                <label for="email">Email Address<span class="text-danger">*</span></label>
                <input type="email" class="form-control" id="email" name="email" placeholder="Enter email" >
            </div>
            <div class="form-group">
                <label for="password">Password<span class="text-danger">*</span></label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Enter password" >
            </div>
            <div class="form-group">
                <label for="confirmPassword">Confirm Password<span class="text-danger">*</span></label>
                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Confirm password" >
            </div>
            <div class="d-flex justify-content-between align-items-center">
              <button type="submit" class="btn btn-primary" name="submit">Register</button>
              <div>Already registered? <a href="/login">Login here</a><div>
            </div>
        </form>
    </div>
</body>
</html>

<script>
$(document).ready(function () {
  $("form").validate({
    rules: {
      firstName: {
        required: true,
        minlength: 2,
        maxlength: 15
      },
      lastName: {
        required: true,
        minlength: 2,
        maxlength: 15
      },
      email: {
        required: true,
        email: true
      },
      password: {
        required: true,
        minlength: 6
      },
      confirmPassword: {
        required: true,
        equalTo: "#password"
      }
    },
    messages: {
      firstName: {
        required: "Please enter your first name.",
        minlength: "First name must be at least 2 characters.",
        maxlength: "First name cannot exceed 15 characters."
      },
      lastName: {
        required: "Please enter your last name.",
        minlength: "Last name must be at least 2 characters.",
        maxlength: "Last name cannot exceed 15 characters."
      },
      email: {
        required: "Please enter your email.",
        email: "Please enter a valid email address."
      },
      password: {
        required: "Please provide a password.",
        minlength: "Password must be at least 6 characters long."
      },
      confirmPassword: {
        required: "Please confirm your password.",
        equalTo: "Passwords do not match."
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
      form.submit();  // Only submit if validation passes
    }
  });
});
</script>
