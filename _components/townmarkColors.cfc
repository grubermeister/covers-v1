<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkColorID) AS totalItems
        FROM    tblTownmarkColor
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkColorID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="Alpha">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkColorID, txtTownmarkColor, ynCombo, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkColor
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkColorID NEQ 0>
        AND			nTownmarkColorID = #arguments.TownmarkColorID#
		</cfif>
        <cfif arguments.OrderBy IS "OrderField">
		    ORDER BY	ynActive DESC, nOrder
        <cfelseif arguments.OrderBy IS "CombosFirst">
		    ORDER BY	ynActive DESC, ynCombo DESC
        <cfelse>
            ORDER BY	ynActive DESC, txtTownmarkColor
        </cfif> 
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkColor
		SET 	<cfif ParameterExists(arguments.txtTownmarkColor)>txtTownmarkColor = '#arguments.txtTownmarkColor#',</cfif>
                <cfif ParameterExists(arguments.ynCombo)>ynCombo = #arguments.ynCombo#,</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkColorID = #arguments.nTownmarkColorID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkColor (
            <cfif ParameterExists(arguments.txtTownmarkColor)>txtTownmarkColor,</cfif>
            <cfif ParameterExists(arguments.ynCombo)>ynCombo,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkColor)>'#arguments.txtTownmarkColor#',</cfif>
            <cfif ParameterExists(arguments.ynCombo)>#arguments.ynCombo#,</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkColorID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkColor
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkColorID = '#arguments.TownmarkColorID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 