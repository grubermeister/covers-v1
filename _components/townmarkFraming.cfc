<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkFramingID) AS totalItems
        FROM    tblTownmarkFraming
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems>
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkFramingID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkFramingID, txtTownmarkFraming, memTownmarkFraming, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkFraming
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkFramingID NEQ 0>
        AND			nTownmarkFramingID = #arguments.TownmarkFramingID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkFraming
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkFraming
		SET 	<cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming = '#arguments.txtTownmarkFraming#',</cfif>
                <cfif ParameterExists(arguments.memTownmarkFraming)>memTownmarkFraming = '#arguments.memTownmarkFraming#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkFramingID = #arguments.nTownmarkFramingID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkFraming (
            <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming,</cfif>
            <cfif ParameterExists(arguments.memTownmarkFraming)>memTownmarkFraming,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkFraming)>'#arguments.txtTownmarkFraming#',</cfif>
            <cfif ParameterExists(arguments.memTownmarkFraming)>'#arguments.memTownmarkFraming#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkFramingID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkFraming
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkFramingID = '#arguments.TownmarkFramingID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 