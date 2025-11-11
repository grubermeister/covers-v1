<cfcomponent displayname="Utility" output="false">
	<cffunction name="init" access="public" returntype="any" output="false">
		
		<cfreturn this>
	</cffunction>

	<cffunction name="generateUniqueKey" access="public" returntype="string" output="false">
    	<cfargument name="strLength" required="false" type="numeric" default="8">
		<cfset var chars = "">
		<cfset var rnum = "">
		<cfset var UniqueKey = "">
    
		<cfset chars = "23456789ABCDEFGHJKLMNPQRSTUVWXYZ">

        <cfloop from="1" to="#arguments.strLength#" index="i">
            <cfset rnum = ceiling(rand() * len(chars)) / >
            <cfif rnum EQ 0 ><cfset rnum = 1 / ></cfif>
            <cfset UniqueKey = UniqueKey & mid(chars, rnum, 1) / >
        </cfloop> 
        
		<cfreturn UniqueKey>
	</cffunction>

	<cffunction name="isMobile" access="public" returntype="boolean">
        <cfif cgi.http_user_agent CONTAINS "iPad" IS "yes">
        	<cfreturn false>
		</cfif>
        
        <cfif cgi.http_accept CONTAINS "text/vnd.wap.wml" OR cgi.http_user_agent CONTAINS "android" OR cgi.http_user_agent CONTAINS "mobile">
			<cfreturn true>
        </cfif>

		<cfreturn false>
	</cffunction>
	
	<cffunction name="isTestIP" access="public" returntype="numeric" output="false">
    	<cfargument name="IPAddress" required="true" type="string" default="x">
		
		<cfset var qry = "">
		
		<cfquery name="qry" datasource="ApexServerSQL" maxrows="1">
		SELECT	ID
		FROM	tblTestIPs
		WHERE	txtIPAddress = '#arguments.IPAddress#'
		AND		ynActive = 1
		</cfquery>
		
		<cfreturn qry.RecordCount> 
	</cffunction>
	
	<cffunction name="checkURLID" access="public" returntype="boolean" output="false">
    	<cfargument name="URLID" required="true" type="numeric" default="x">
		
		<cfif IsDefined("arguments.URLID") IS "NO" OR arguments.URLID IS "" OR IsNumeric(arguments.URLID) IS "No" OR arguments.URLID LT 1>
			<cfreturn false>
		</cfif>
		
		<cfreturn true> 
	</cffunction>
</cfcomponent>
