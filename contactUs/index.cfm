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
                        <div class="col-lg-4" style="background-color: aliceblue; border: 1px solid silver; padding: 20px; border-radius: 5px;">
                            <h3 class="text-center mb-4">Contact Us</h3>
                            <cfform action="contact-us.cfm" method="post" onsubmit="sendEmailToAdmin(); return false;">
                                <!-- Name Field -->
                                <div class="form-group mt-2">
                                    <label for="inputName">Name: <span style="color: red;">*</span></label>
                                    <cfinput 
                                        type="text" 
                                        name="Name" 
                                        id="inputName" 
                                        class="form-control" 
                                        placeholder="Your Name" 
                                        required="yes" 
                                        message="Please enter your name.">
                                </div>
                            
                                <!-- Email Address Field -->
                                <div class="form-group mt-2">
                                    <label for="inputEmail">Email Address: <span style="color: red;">*</span></label>
                                    <cfinput 
                                        type="text" 
                                        name="EmailAddress" 
                                        id="inputEmail" 
                                        class="form-control" 
                                        placeholder="Your Email Address" 
                                        validate="email" 
                                        required="yes" 
                                        message="Please enter a valid email address.">
                                </div>
                            
                                <!-- Comment or Question Field -->
                                <div class="form-group mt-2">
                                    <label for="inputComment">Comment or Question: <span style="color: red;">*</span></label>
                                    <cftextarea 
                                        name="Comment" 
                                        id="inputComment" 
                                        class="form-control" 
                                        placeholder="Your Comment or Question" 
                                        required="yes" 
                                        message="Please enter your comment or question." 
                                        rows="5">
                                    </cftextarea>
                                </div>
                            
                                <!-- Submit Button -->
                                <div class="text-center mt-4">
                                    <a href="https://www.worldcovers.org/" value="Back" class="btn btn-secondry" style="background-color: bisque;">Back</a>
                                    <input type="submit" name="btnSubmit" value="Submit" class="btn btn-primary">
                                </div>
                            </cfform>
                            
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


function sendEmailToAdmin() {
    event.preventDefault();

    // Retrieve form values
    var name = $('#inputName').val().trim();
    var email = $('#inputEmail').val().trim();
    var comment = $('#inputComment').val().trim();

    // Clear previous error messages
    $('.error-message').remove();

    var isValid = true;

    // Validate Name field
    if (name === '') {
        $('#inputName').after('<div class="error-message" style="color: red;">Please enter your name.</div>');
        isValid = false;
    }

    // Validate Email field
    var emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    if (email === '') {
        $('#inputEmail').after('<div class="error-message" style="color: red;">Please enter your email.</div>');
        isValid = false;
    } else if (!emailPattern.test(email)) {
        $('#inputEmail').after('<div class="error-message" style="color: red;">Please enter a valid email address.</div>');
        isValid = false;
    }

    // Validate Comment field
    if (comment === '') {
        $('#inputComment').after('<div class="error-message" style="color: red;">Please enter your comment or question.</div>');
        isValid = false;
    }

    // If validation fails, do not proceed with AJAX request
    if (!isValid) {
        return;
    }

    // Perform AJAX request
    $.ajax({
        type: 'post',
        url: '/_components/mycomp.cfc', // Update the URL to the appropriate ColdFusion component
        data: {
            method: 'contactToAdmin', 
            name: name,
            email: email,
            comment: comment
        },
        success: function(response) {
            var jsonResponse = JSON.parse(response);
            alert(jsonResponse.MESSAGE);

            // Reset form fields
            $('#inputName').val('');
            $('#inputEmail').val('');
            $('#inputComment').val('');
        },
        error: function(xhr, status, error) {
            console.error('Error:', error);
        }
    });

 
}

</script>

</div>