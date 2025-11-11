<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="UserID" required="false" type="numeric" default="0">
        <cfargument name="Key" required="false" type="string" default="">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
        <cfargument name="Admins" required="false" type="numeric" default="0">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nCoverImageID, nCoverID, txtCoverImageID, txtFilename, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated

        FROM        tblCoverImages
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
		<cfif arguments.Admins EQ 1>
			AND 	ynAdmin = 1
		</cfif>
        <cfif arguments.UserID NEQ 0>
        AND			nUserID = #arguments.UserID#
		</cfif>
        <cfif arguments.Key IS NOT "">
        AND			txtKey = '#arguments.Key#'
		</cfif>
		ORDER BY	ynActive DESC, txtLastName, txtFirstName
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblUsers
		SET 	<cfif ParameterExists(arguments.txtFirstName)>txtFirstName = '#arguments.txtFirstName#',</cfif>
				<cfif ParameterExists(arguments.txtLastName)>txtLastName = '#arguments.txtLastName#',</cfif>
				<cfif ParameterExists(arguments.txtEmail)>txtEmail = '#arguments.txtEmail#',</cfif>
                <cfif ParameterExists(arguments.txtPassword)>txtPassword = '#arguments.txtPassword#',</cfif>
                <cfif ParameterExists(arguments.txtKey)>txtKey = '#arguments.txtKey#',</cfif>
				<cfif ParameterExists(arguments.ynAdmin)>ynAdmin = #arguments.ynAdmin#,</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nUserID = #arguments.nUserID#
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var local.newKey = "">
            
        <cfinvoke 	component       =    "_components.util" 
                    method          =    "generateUniqueKey" 
                    returnvariable  =    "local.newKey">
        </cfinvoke> 
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		INSERT INTO tblUsers (
			<cfif ParameterExists(arguments.txtFirstName)>txtFirstName,</cfif> 
			<cfif ParameterExists(arguments.txtLastName)>txtLastName,</cfif> 
			<cfif ParameterExists(arguments.txtEmail)>txtEmail,</cfif>
            <cfif ParameterExists(arguments.txtCellPhone)>txtCellPhone,</cfif>
            txtKey, 
            <cfif ParameterExists(arguments.ynAdmin)>ynAdmin,</cfif>
			<cfif ParameterExists(arguments.ynActive)>ynActive,</cfif> 
			dtUpdated,
            dtEntered
		)
		VALUES (
			<cfif ParameterExists(arguments.txtFirstName)>'#arguments.txtFirstName#',</cfif>
			<cfif ParameterExists(arguments.txtLastName)>'#arguments.txtLastName#',</cfif>
			<cfif ParameterExists(arguments.txtEmail)>'#form.txtEmail#',</cfif>
            <cfif ParameterExists(arguments.txtCellPhone)>'#arguments.txtCellPhone#',</cfif>
            '#local.newKey#',
            <cfif ParameterExists(arguments.ynAdmin)>#arguments.ynAdmin#,</cfif>
			<cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>

		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="UserID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblUsers
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nUserID = #arguments.UserID#
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 