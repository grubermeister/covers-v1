<!--- ColdFusion Component for User Registration --->
<cfcomponent>
    <cffunction name="registerClient"  returntype="struct">
        <cfargument name="firstName" type="string" required="true">
        <cfargument name="lastName" type="string" required="true">
        <cfargument name="state" type="string" required="true">
        <cfargument name="email" type="string" required="true">
        <cfargument name="password" type="string" required="true">
        
        <cfset var response = {"success": false, "message": ""}>
        
        <!--- Check if email already exists --->
        <cfquery name="checkClient" datasource="#request.worldcoversDSN#">
            SELECT email FROM tblClients WHERE email = <cfqueryparam value="#arguments.email#" cfsqltype="cf_sql_varchar">
        </cfquery>
        
        <cfif checkClient.recordcount GT 0>
            <cfset response.message = "This email is already registered.">
        <cfelse>
            <!--- Insert user into database --->
            <cfquery name="insertClient" datasource="#request.worldcoversDSN#">
                INSERT INTO tblClients (first_name, last_name, stateID, email, password)
                OUTPUT INSERTED.*
                VALUES (
                    <cfqueryparam value="#arguments.firstName#" cfsqltype="cf_sql_varchar">,
                    <cfqueryparam value="#arguments.lastName#" cfsqltype="cf_sql_varchar">,
                    <cfqueryparam value="#arguments.state#" cfsqltype="cf_sql_integer">,
                    <cfqueryparam value="#arguments.email#" cfsqltype="cf_sql_varchar">,
                    <cfqueryparam value="#hash(arguments.password, 'SHA-256')#" cfsqltype="cf_sql_varchar">
                )
            </cfquery>
            <!--- Set session for the user --->
            <cfset session.client = {
                "id": insertClient.ID,
                "email": arguments.email,
                "firstName": arguments.firstName,
                "lastName": arguments.lastName
            }>
            
            <cfset response.success = true>
            <cfset response.message = "Registration successful.">
        </cfif>
        
        <cfreturn response>
    </cffunction>

    <!--- Method to handle client login --->
    <cffunction name="loginClient" returntype="struct">
        <cfargument name="email" type="string" required="true">
        <cfargument name="password" type="string" required="true">

        <cfset var response = {"success": false, "message": ""}>

        <!--- Query the database to find the user with the provided email --->
        <cfquery name="clientRecord" datasource="#request.worldcoversDSN#">
            SELECT *
            FROM tblClients
            WHERE email = <cfqueryparam value="#arguments.email#" cfsqltype="cf_sql_varchar">
        </cfquery>

        <cfif clientRecord.recordCount gt 0>
            <!--- User exists, now check if the password matches --->
            <cfset storedPassword = clientRecord.password>
            <cfset hashedPassword = hash(arguments.password, 'SHA-256')>
 
            <cfif storedPassword eq hashedPassword>
                <!--- Password matches, set the session and result structure --->
                <cfset session.client = {
                    "id": clientRecord.id,
                    "email": clientRecord.email,
                    "firstName": clientRecord.first_name,
                    "lastName": clientRecord.last_name
                }>

                <cfset response.success = true>
                <cfset response.message = "The user has logged in successfully.">
            <cfelse>
                <!--- Password does not match --->
                <cfset response.success = false>
                <cfset response.message = "The password you entered is incorrect. Please try again." />
            </cfif>
        <cfelse>
            <!--- User not found --->
            <cfset response.success = false>
            <cfset response.message = "No user was found with this email address. Please try again." />
        </cfif>

        <!--- Return the result struct --->
        <cfreturn response>
    </cffunction>

    <!--- Client Logout --->
	<cffunction name="clientLogout" returntype="void" output="no">
         <cfif StructKeyExists(session, "client")>
            <cfset StructDelete(session, "client")>
        </cfif>
		 <cflocation url="/homedemo.cfm" addtoken="false">
	</cffunction> 
</cfcomponent>
