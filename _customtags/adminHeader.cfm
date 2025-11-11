<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">
		<!--- show nothing --->
	</cfcase>
    
    <cfcase value="1">
		<cfif session.admin.id EQ 0>
			<cflocation addtoken="no" url="#request.adminFolder#"> 
		</cfif>
    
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
                        <cfif session.admin.isAdmin EQ 1>
                            <li><a href="/markingsadmin/settings/"><i class="fa fa-cog"></i> Settings</a></li>
                        </cfif>
                        <li><a href="/markingsadmin/logout/"><span class="fa fa-power-off"></span> Logout</a></li>
                        <li><a style="font-weight: bold;" href="/markingsadmin/markings/list/">Current State: <span style="color:red;"><cfoutput>#session.admin.currentState#</cfoutput></span></a></li>
                        </cfoutput>
					</ul>
                </div><!-- navbar-collapse collapse -->
            </div>
        </div>
    </cfcase>
</cfswitch>