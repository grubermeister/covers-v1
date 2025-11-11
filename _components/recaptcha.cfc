<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
    
	<!--- Check if Bot --->
	<cffunction name="isBot" returntype="boolean" output="no">
    	<cfargument name="secretKey" required="true" type="string" default="xxx">
        <cfargument name="recaptcha" required="true" type="string" default="xxx">
        <cfargument name="remoteIP" required="true" type="string" default="xxx">
        <cfargument name="googleUrl" required="true" type="string" default="xxx">
        
        <cfset var request_url = "">
        <cfset var response = structNew()>
        
		<cfset request_url = arguments.googleUrl & "?secret=" & arguments.secretKey & "&response=" & arguments.recaptcha & "&remoteip" & arguments.remoteIP>
		
		<cfhttp url="#request_url#" method="get" timeout="10">
		
		<cfset response = deserializeJSON(cfhttp.filecontent)>
        
		<cfif response.success eq "YES">
			<cfreturn false>
		</cfif>	
        
		<cfreturn true>
	</cffunction>
</cfcomponent> 