<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkLetteringID) AS totalItems
        FROM    tblTownmarkLettering
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems>
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no"> 
        <cfargument name="TownmarkLetteringID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkLetteringID, txtTownmarkLettering, memTownmarkLettering, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkLettering
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkLetteringID NEQ 0>
        AND			nTownmarkLetteringID = #arguments.TownmarkLetteringID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkLettering
        </cfquery>

		<cfreturn qry>
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkLettering
		SET 	<cfif ParameterExists(arguments.txtTownmarkLettering)>txtTownmarkLettering = '#arguments.txtTownmarkLettering#',</cfif>
                <cfif ParameterExists(arguments.memTownmarkLettering)>memTownmarkLettering = '#arguments.memTownmarkLettering#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkLetteringID = #arguments.nTownmarkLetteringID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkLettering (
            <cfif ParameterExists(arguments.txtTownmarkLettering)>txtTownmarkLettering,</cfif>
            <cfif ParameterExists(arguments.memTownmarkLettering)>memTownmarkLettering,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkLettering)>'#arguments.txtTownmarkLettering#',</cfif>
            <cfif ParameterExists(arguments.memTownmarkLettering)>'#arguments.memTownmarkLettering#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkLetteringID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkLettering
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkLetteringID = '#arguments.TownmarkLetteringID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 