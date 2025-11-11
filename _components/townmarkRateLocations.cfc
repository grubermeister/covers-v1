<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = ""> 

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkRateLocationID) AS totalItems
        FROM    tblTownmarkRateLocation
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems>
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkRateLocationID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkRateLocationID, txtTownmarkRateLocation, memTownmarkRateLocation, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkRateLocation
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkRateLocationID NEQ 0>
        AND			nTownmarkRateLocationID = #arguments.TownmarkRateLocationID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkRateLocation
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkRateLocation
		SET 	<cfif ParameterExists(arguments.txtTownmarkRateLocation)>txtTownmarkRateLocation = '#arguments.txtTownmarkRateLocation#',</cfif>
                <cfif ParameterExists(arguments.memTownmarkRateLocation)>memTownmarkRateLocation = '#arguments.memTownmarkRateLocation#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkRateLocationID = #arguments.nTownmarkRateLocationID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkRateLocation (
            <cfif ParameterExists(arguments.txtTownmarkRateLocation)>txtTownmarkRateLocation,</cfif>
            <cfif ParameterExists(arguments.memTownmarkRateLocation)>memTownmarkRateLocation,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkRateLocation)>'#arguments.txtTownmarkRateLocation#',</cfif>
            <cfif ParameterExists(arguments.memTownmarkRateLocation)>'#arguments.memTownmarkRateLocation#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkRateLocationID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkRateLocation
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkRateLocationID = '#arguments.TownmarkRateLocationID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 