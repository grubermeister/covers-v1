<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
    <cfobject component="_components.clientAuthentication" name="auth">
    <cfif structKeyExists(url, "logout")>
        <cfset auth.clientLogout()>
    </cfif>
        <script type="text/javascript">
            function submitform()
                {document.searchForm.submit();
                };
            function submitformfooter()
                {document.searchFormFooter.submit();
                }
        </script>
        
        <header class="header no-print">
            <div class="container">
                <div class="d-flex flex-wrap align-items-center justify-content-center justify-content-lg-start">
                    <a href="https://www.worldcovers.org/" class="d-flex navbar-brand">
                        <span>U.S. Philatelic Classics Society</span>
                        <!--- <img src="/_images/medallion.png" width="100px"> --->
                    </a>

                    
                    <ul class="nav col-8 col-lg-auto me-lg-auto mb-2 justify-content-center mb-md-0">
                        <!---
                        <li><a href="/" class="nav-link px-2 text-secondary">Home</a></li>
                        <li><a href="/" class="nav-link px-2 text-white">States</a></li>
                        --->
                    </ul>
                    <!--- 
                    <cfform class="col-12 col-lg-auto mb-3 mb-lg-0 me-lg-3" role="search" name="searchForm" action="/?form">
                        <input type="search" class="form-control form-control-dark text-white bg-dark" placeholder="Search..." aria-label="Search">
                    </cfform>
                    --->

                    <div class="nav-list col-4">
                        <a href="https://www.worldcovers.org/contactUs/" class="btn btn-outline-light me-2">Contact Us</button>
                        <cfif structKeyExists(session, "client") AND structKeyExists(session.client, "email") AND session.client.email NEQ "">
                            <a href="?logout=true" class="btn btn-danger">Logout</a>
                        <cfelse>
                            <a href="https://www.worldcovers.org/markingsadmin/" target="_blank" class="btn btn-success">Login</a>
                            <a href="/login" target="_blank" class="btn btn-success">User Login</a>
                        </cfif>
                    </div>
                </div>
            </div>
        </header>
	</cfcase>

	<cfcase value="2"> 
        <header class="p-3 bg-dark text-white">
            <div class="container">
                <div class="d-flex flex-wrap align-items-center justify-content-center justify-content-lg-start">
                    <a href="/" class="d-flex align-items-center mb-2 mb-lg-0 text-white text-decoration-none">
                        <svg class="bi me-2" width="40" height="32" role="img" aria-label="Bootstrap"><use xlink:href="#bootstrap"/></svg>
                    </a>

                    <ul class="nav col-12 col-lg-auto me-lg-auto mb-2 justify-content-center mb-md-0">
                        <li><a href="#" class="nav-link px-2 text-secondary">Home</a></li>
                        <li><a href="#" class="nav-link px-2 text-white">Features</a></li>
                        <li><a href="#" class="nav-link px-2 text-white">Pricing</a></li>
                        <li><a href="#" class="nav-link px-2 text-white">FAQs</a></li>
                        <li><a href="#" class="nav-link px-2 text-white">About</a></li>
                    </ul>

                    <form class="col-12 col-lg-auto mb-3 mb-lg-0 me-lg-3" role="search">
                        <input type="search" class="form-control form-control-dark text-white bg-dark" placeholder="Search..." aria-label="Search">
                    </form>

                    <div class="text-end">
                        <button type="button" class="btn btn-outline-light me-2">Login</button>
                        <button type="button" class="btn btn-warning">Sign-up</button>
                    </div>
                </div>
            </div>
        </header>
	</cfcase>
</cfswitch>