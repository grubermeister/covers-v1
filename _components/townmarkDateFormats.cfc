<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = ""> 

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkDateFormatID) AS totalItems
        FROM    tblTownmarkDateFormat
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkDateFormatID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkDateFormatID, txtTownmarkDateFormat, memTownmarkDateFormat, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkDateFormat
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkDateFormatID NEQ 0>
        AND			nTownmarkDateFormatID = #arguments.TownmarkDateFormatID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkDateFormat
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = ""> 

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkDateFormat
		SET 	<cfif ParameterExists(arguments.txtTownmarkDateFormat)>txtTownmarkDateFormat = '#arguments.txtTownmarkDateFormat#',</cfif>
                <cfif ParameterExists(arguments.memTownmarkDateFormat)>memTownmarkDateFormat = '#arguments.memTownmarkDateFormat#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkDateFormatID = #arguments.nTownmarkDateFormatID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkDateFormat (
            <cfif ParameterExists(arguments.txtTownmarkDateFormat)>txtTownmarkDateFormat,</cfif>
            <cfif ParameterExists(arguments.memTownmarkDateFormat)>memTownmarkDateFormat,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkDateFormat)>'#arguments.txtTownmarkDateFormat#',</cfif>
            <cfif ParameterExists(arguments.memTownmarkDateFormat)>'#arguments.memTownmarkDateFormat#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkDateFormatID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkDateFormat
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkDateFormatID = '#arguments.TownmarkDateFormatID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 