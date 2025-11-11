<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(ID) AS totalAbbvs
        FROM    tblAbbreviations
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalAbbvs> 
	</cffunction>
        
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="ID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		ID, txtAbbreviation, txtMeaning, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblAbbreviations
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.ID NEQ 0>
        AND			ID = #arguments.ID#
		</cfif>
		ORDER BY	ynActive DESC, txtAbbreviation
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblAbbreviations
		SET 	<cfif ParameterExists(arguments.txtAbbreviation)>txtAbbreviation = '#arguments.txtAbbreviation#',</cfif>
				<cfif ParameterExists(arguments.txtMeaning)>txtMeaning = '#arguments.txtMeaning#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	ID = #arguments.ID#
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		INSERT INTO tblAbbreviations (
			<cfif ParameterExists(arguments.txtAbbreviation)>txtAbbreviation,</cfif> 
			<cfif ParameterExists(arguments.txtMeaning)>txtMeaning,</cfif> 
			<cfif ParameterExists(arguments.ynActive)>ynActive,</cfif> 
			dtUpdated,
            dtEntered
		)
		VALUES (
			<cfif ParameterExists(arguments.txtAbbreviation)>'#arguments.txtAbbreviation#',</cfif>
			<cfif ParameterExists(arguments.txtMeaning)>'#arguments.txtMeaning#',</cfif>
			<cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery> 

		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="ID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblAbbreviations
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	ID = #arguments.ID#
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 