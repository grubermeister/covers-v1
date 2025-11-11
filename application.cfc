<cfcomponent output="no">
	<!--- Init --->
	<cfscript>
	this.name = "WorldCovers-Org";
	this.applicationTimeout = createTimeSpan(1,0,0,0);
	this.loginstorage = "session" ;
	this.sessionmanagement = "yes";
	this.sessiontimeout = createTimeSpan(0,1,0,0);
	this.setClientCookies = "yes";
	this.setDomainCookies = "no";
	this.scriptProtect = "all";  
	this.customtagpaths = "d:\home\worldcovers.org\wwwroot\_customtags\";
	this.mappings["/worldcovers"] = "d:\home\worldcovers.org\wwwroot\_Components\"; 
	</cfscript>

	<!--- Application Start --->
	<cffunction name="onApplicationStart" returntype="boolean" output="yes">

		<cfreturn true>
	</cffunction>

	<!--- Session Start --->
	<cffunction	name="OnSessionStart" access="public" returntype="void" output="false">
		<cfparam name="session.AdminPass" default="0"> 
		<cfparam name="session.MemberPass" default="0">
		<cfparam name="session.MemberID" default="0">
		<cfparam name="session.MemberName" default="0">
		<cfparam name="session.UserID" default="0">
		<cfparam name="session.UserRoles" default="0">
		<cfparam name="session.UsersName" default="">
        <cfparam name="session.LastParsedData" default="">
	
		<cfreturn />
	</cffunction>

	<!--- Request Start --->
   	<cffunction name="onRequestStart" returntype="boolean" output="yes">
		<cfif IsDefined("URL.reset")>
			<cfset this.OnApplicationStart() />
		</cfif>
        <!---WorldCoversDB--->
		<cfscript>
        /* int */
		request.title = "WorldCovers.org";
        request.drivepath = "d:\home\worldcovers.org\wwwroot\";
        request.worldcoversDSN = "worldcoversSQLdb";
		request.ThisDomain = "WorldCovers.org";
		request.AdminFolder = "http://www.worldcovers.org/markingsadmin"; 
        request.EmailAddress = "noemail@worldcovers.org"; 
        request.EmailPassword = ""; 
        param name="application.LastCached.Markings" default=""; 
        
        request.reCaptchaSiteKey = "place-your-recaptcha-key-here";
        request.reCaptchaSecretKey = "place-your-recaptcha-key-here"; 
            
		/* test IP */
		request.testIP = "127.0.0.1";
		request.userIP = cgi.remote_addr;
        param name="url.testMode" default=""; 
        param name="session.testMode" default="0";
        param name="session.LastParsedData" default="";

		if(request.testIP IS request.userIP) {
			request.isTestIP = 1;
            session.testMode = 1;
			request.worldcoversDSN = "worldcoversSQLdb";
			request.drivePath = "d:\home\worldcovers.org\wwwroot\";
			}
        else {
            request.isTestIP = 0;
			request.worldcoversDSN = "worldcoversSQLdb"; 
			request.drivePath = "d:\home\worldcovers.org\wwwroot\";
			};
            
        /* test Mode */ 
		if(url.testMode EQ 1) {
            session.testMode = 1;
			}
        else if(url.testMode EQ 0){
            session.testMode = 1;
            };
		</cfscript> 
        
        <!--- Search Session --->  
		<cfif NOT IsDefined("session.search.Loaded")>
			<cfinvoke component="_components.advancedSearch" method="createSearchSession"></cfinvoke>
		</cfif> 
            
		<!--- Admin Code --->
		<cfif NOT IsDefined("session.admin.Loaded") OR IsDefined("URL.reset")>
			<cfinvoke component="_components.users" method="createAdminSession"></cfinvoke>
		</cfif>
        
		<cfif session.admin.ID EQ 0 AND cgi.SCRIPT_NAME CONTAINS "#request.AdminFolder#/">
			<cfif cgi.SCRIPT_NAME IS NOT "#request.AdminFolder#/index.cfm">
                <!--- do nothing --->
            <cfelseif cgi.SCRIPT_NAME IS NOT "#request.AdminFolder#/forgot-password/index.cfm">
                <!--- do nothing --->
            <cfelse>
				<cflocation addtoken="no" url="#request.AdminFolder#/">
			</cfif>
        </cfif>

		<cfreturn true> 
	</cffunction>

	<!--- On Error ---> 
    <cffunction name="onError" output="true">
        <cfargument name="exception" required="true" />
        <cfargument name="eventName" type="String" required="true" />
        <cfdump var=#Arguments.Exception# abort="true">
        <cfif request.isTestIP EQ 1 AND 1 EQ 1> 
            <cfoutput>
            <h2>An unexpected error occurred.</h2>
            <p>Please provide the following information to technical support:</p>
            <p>Error Event: #Arguments.EventName#</p>
            <p>Error details:<br>
            <cfdump var=#Arguments.Exception#></p>
            </cfoutput>
        <cfelse>
            <!---<cfif 1 EQ 1>
                <cfinvoke   component               =   "serverCFCs.siteError" 
                            method                  =   "sendErrorEmail"
                            theSite                 =   "worldcovers.org"
                            eventName               =   "#arguments.eventName#"
                            exception               =   "#arguments.exception#" 
                            toEmails                =   "blaket@terryblake.com"
                            errorPage               =   "/Error/" 
                            sendConnectionErrors    =   "0"
                            showError               =   "1">
                </cfinvoke>
            </cfif>--->
            
            <cflocation addtoken="No" url="/error/">
        </cfif>
    </cffunction> 

	<!--- On Missing Template --->
	<cffunction name="onMissingTemplate" returntype="boolean" output="no">
		<cfargument name="targetPage" type="string" required="yes">
		
		<cflog file="#this.name#" text="Missing Template: #arguments.targetPage#">

		<cflocation addtoken="no" url="/404/?MissingTemplate=#urlEncodedFormat(arguments.targetPage)#">
		
		<cfreturn true>
	</cffunction>

	<!--- On Request End --->
   	<cffunction name="onRequestEnd" returntype="boolean" output="yes">
		<!--- do nothing --->
		<cfreturn true>
   	</cffunction>
</cfcomponent> 
