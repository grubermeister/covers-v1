<cfsilent>
    <cfparam name="local.isBot" default="true">
    <cfparam name="form.RememberMe" default="0">
    <cfset local.CaptchaOn = 0>
        
    <cfif structKeyExists(cookie, "username") or structKeyExists(cookie, "password")>
        <cfset userName = cookie.username>
        <cfset password = cookie.password>
    <cfelse>
        <cfset username = "">
        <cfset password = "">
    </cfif> 
    <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  returnvariable    =    "states">
    </cfinvoke>
	<!--- BEGIN: Login Code --->
	<cfif isDefined('form.EmailAddress')>
        <cfset username = form.EmailAddress>
        
        <cfif structKeyExists(FORM,"btnSubmit")>
            <cfif local.CaptchaOn EQ 0>
                <cfset local.isBot = 0>
            <cfelse>
                <cfset recaptcha = FORM["g-recaptcha-response"] >

                <cfif len(recaptcha)>
                    <cfinvoke 	component			=	"_components.recaptcha" 
                                method				=	"isBot" 
                                secretKey       	=	"#request.reCaptchaSecretKey#" 
                                googleUrl           =   "https://www.google.com/recaptcha/api/siteverify"
                                recaptcha       	=	"#recaptcha#" 
                                remoteIP       	    =	"#CGI.REMOTE_ADDR#" 
                                returnvariable		=	"local.isBot">
                    </cfinvoke>
                </cfif>
            </cfif>
        </cfif> 

        <cfif local.isBot IS "false">
            <cfinvoke 
                component		=	"_components.users" 
                method			=	"UserLogin" 
                TheUsername	 	=	"#form.EmailAddress#" 
                ThePassword		=	"#form.Password#" 
                RememberMe		=	"#form.RememberMe#" 
                returnvariable	=	"LoggedIn" >
            </cfinvoke>

            <cfif session.admin.id NEQ 0>
                <cfif session.admin.id NEQ 1 AND 1 EQ 0>
                    <cfmail from="no-reply@apexcoding.com" to="terryblake@terryblake.com" subject="Markings Admin Login" type="HTML">
                        Name: #session.admin.name#<br />
                        Time: #TimeFormat(Now(), 'h:mm tt')# on #DateFormat(Now(), 'mm/dd/yyyy')#<br />
                    </cfmail>
                </cfif>
                
                <cflocation addtoken="no" url="#request.adminFolder#/dashboard/">
            </cfif>
        </cfif>
	</cfif>
	<!--- END: Login Code --->
</cfsilent>
<!doctype html>
<html>
<head>
	<meta charset="utf-8">
	<title>Markings Admin</title>
	<meta name="robots" content="noindex,nofollow">
    <cf_adminMetaData loadJQuery="1" loadAutoLogout="0">
    <cfif local.CaptchaOn EQ 1>
        <script src='https://www.google.com/recaptcha/api.js'></script> 
    </cfif>
</head>

<body>

<div id="container">
    <div id="contentStrip" class="container-fluid">
        <div id="content" class="container mt-4">
        	<div class="panel panel-default"> 
                <div class="panel-body"> 
                    <p align="center"><img src="/_images/admin/login.png" width="280" height="101" alt=""/></p>
                    
                    <cfif isDefined('form.EmailAddress')>
                        <cfif local.isBot IS "true">
                            <div class="row">
                                <div class="col-lg-4">&nbsp;</div>
                                <div class="col-lg-4">
                                    <div class="alert alert-danger" style="width:300px;"><b>
                                    Security reCAPTCHA Box not checked or was invalid.
                                    </b></div>
                                </div>
                                <div class="col-lg-4">&nbsp;</div>
                            </div>
                        <cfelse>
                            <div class="row">
                                <div class="col-lg-4">&nbsp;</div>
                                <div class="col-lg-4">
                                    <div class="alert alert-danger" style="width:300px;"><b>
                                    No record found that matches that email 
                                    address and password. Please try again.
                                    </b></div>
                                </div>
                                <div class="col-lg-4">&nbsp;</div>
                            </div>
                        </cfif>
                    </cfif>
                    <div class="row">
                        <div class="col-lg-4">&nbsp;</div>
                        <div class="col-lg-4" style="background-color: aliceblue; border: 1px solid silver;">
                            <cfform action="https://www.worldcovers.org/markingsadmin/" method="post">
                                <div class="form-group mt-2">  
                                    <label for="inputEmail">Email Address:</label>
                                    <cfinput name="EmailAddress" value="#userName#" type="text" validate="email" message="Please enter a valid email" class="form-control" id="inputEmail" placeholder="Email Address">
                                </div> 
                                <div class="form-group mt-2">
                                    <label for="inputPassword">Password:</label>
                                    <cfinput name="password" type="password" class="form-control" id="inputPassword" placeholder="Password" value="#password#">
                                </div>
                                <cfif local.CaptchaOn EQ 1>
                                    <div class="form-group mt-2">
                                        <div class="g-recaptcha" data-sitekey="<cfoutput>#request.reCaptchaSiteKey#</cfoutput>"></div>
                                    </div>
                                </cfif>
                                <div class="checkbox mt-2">
                                    <label>
                                        <input type="checkbox" value="1" name="RememberMe" <cfif structKeyExists(cookie, "username") or structKeyExists(cookie, "password")>checked</cfif>> Remember Me
                                    </label>
                                </div>
                                <input class="btn btn-primary mt-2"  type="submit" name="btnSubmit" value="Login">
                            </cfform>
                    
                            <!--- <p>&nbsp;</p> --->
                            <p style="margin-top: revert;"><a class="btn btn-primary mt-2" href="forgot-password/">Forgot Password?</a></p>
                            <p>
                                <button onclick="requestAdminAccountPassword()" class="btn btn-primary w-100">Request Admin Account/Password</button>
                            </p>
                        </div>
                        <div class="col-lg-4">&nbsp;</div>
                    </div>
                    
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
<!-- Modal HTML -->


<script>
function requestAdminAccountPassword(){
    $('#requestAdminAccountPassword').modal('show');
}

function sendEmailToAdmin() {
    event.preventDefault();

    var name = $('#name').val().trim();
    var email = $('#email').val().trim();
    // var state = $('#state').val();
    var state = $('#state option:selected').text(); 
    var stateRequested = [];
    $('input[name="stateRequested[]"]:checked').each(function() {
        stateRequested.push($(this).val());
    });

    $('.error-message').remove();

    var isValid = true;
            // Simple validation for name
        if (name === '') {
            $('#name').after('<div class="error-message" style="color: red;">Please enter your name.</div>');
            isValid = false;
        }

        // Simple validation for email
        if (email === '') {
            $('#email').after('<div class="error-message" style="color: red;">Please enter your email.</div>');
            isValid = false;
        }

        if (!isValid) {
            return;
        }

    $.ajax({
        type: 'post',
        url: '/_components/mycomp.cfc', // Update the URL to the appropriate ColdFusion page
        data: {
            method: 'requestAdminAccountPassword', 
            name: name,
            email: email,
            state: state,
            stateRequested: stateRequested
        },
        success: function(response) {
            
            // console.log('Response:', response);
            var jsonResponse = JSON.parse(response);
            console.log(jsonResponse.MESSAGE)
         
                $('#requestAdminAccountPassword').modal('hide');
                $('#name').val('');
                $('#email').val('');
                alert(jsonResponse.MESSAGE);

        },
        error: function(xhr, status, error) {
            console.error('Error:', error);
        }
    });

 
}

</script>

<div class="modal fade" id="requestAdminAccountPassword" tabindex="-1" role="dialog" aria-labelledby="imageModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="imageModalLabel">Admin Account/Password</h5>
                <!--- <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button> --->
            </div>
            <div class="modal-body">
                <form action="#" method="post" id="adminAccountRequestForm">
                    <div class="mb-3">
                        <label for="name" class="form-label">Name</label>
                        <input type="text" class="form-control" id="name" name="name" placeholder="Enter your name" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email" required>
                    </div>
                    <!--- <div class="mb-3">
                        <!--- <p>States Requested:</p> --->
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" value="Alabama" id="stateRequested" name="stateRequested[]">
                            <label class="form-check-label" for="stateRequested">
                                States requested 
                            </label>
                        </div>                        
                        <!-- Add more states checkboxes as needed -->
                    </div> --->
                    <div class="mb-3">
                        <label for="state" class="form-label">State</label>
                        <select class="form-select form-control" id="state" name="state" required>
                            <!--- <option value="" selected>Select your state</option> --->
                            <cfoutput query="states">
                                <option value="#nStateID#">#txtState#</option>
                            </cfoutput>
                        </select>
                    </div>
                    <!--- <button type="submit" class="btn btn-primary">Submit Request</button> --->
                </form>
                
             
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                <button type="button" class="btn btn-primary" onclick="sendEmailToAdmin()">Save changes</button>
                <!--- <button type="submit" name="FormAction" value="Add" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg"> SAVE </strong></button> --->
            </div>
        </div>
    </div>
</div>