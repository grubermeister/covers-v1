<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkRateValueID) AS totalItems
        FROM    tblTownmarkRateValue
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkRateValueID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkRateValueID, txtTownmarkRateValue, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkRateValue
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkRateValueID NEQ 0>
        AND			nTownmarkRateValueID = #arguments.TownmarkRateValueID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkRateValue
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkRateValue
		SET 	<cfif ParameterExists(arguments.txtTownmarkRateValue)>txtTownmarkRateValue = '#arguments.txtTownmarkRateValue#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkRateValueID = #arguments.nTownmarkRateValueID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkRateValue (
            <cfif ParameterExists(arguments.txtTownmarkRateValue)>txtTownmarkRateValue,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkRateValue)>'#arguments.txtTownmarkRateValue#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkRateValueID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkRateValue
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkRateValueID = '#arguments.TownmarkRateValueID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 