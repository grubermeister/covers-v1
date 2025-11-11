<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkRateTextID) AS totalItems
        FROM    tblTownmarkRateText
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkRateTextID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkRateTextID, txtTownmarkRateText, memTownmarkRateText, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkRateText
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkRateTextID NEQ 0>
        AND			nTownmarkRateTextID = #arguments.TownmarkRateTextID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkRateText
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkRateText
		SET 	<cfif ParameterExists(arguments.txtTownmarkRateText)>txtTownmarkRateText = '#arguments.txtTownmarkRateText#',</cfif>
                <cfif ParameterExists(arguments.memTownmarkRateText)>memTownmarkRateText = '#arguments.memTownmarkRateText#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkRateTextID = #arguments.nTownmarkRateTextID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkRateText (
            <cfif ParameterExists(arguments.txtTownmarkRateText)>txtTownmarkRateText,</cfif>
            <cfif ParameterExists(arguments.memTownmarkRateText)>memTownmarkRateText,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkRateText)>'#arguments.txtTownmarkRateText#',</cfif>
            <cfif ParameterExists(arguments.memTownmarkRateText)>'#arguments.memTownmarkRateText#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkRateTextID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkRateText
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkRateTextID = '#arguments.TownmarkRateTextID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 