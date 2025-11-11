<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkShapeID) AS totalItems
        FROM    tblTownmarkShape
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalItems> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkShapeID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkShapeID, txtTownmarkShape, memTownmarkShape, 
                    nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM        tblTownmarkShape
        WHERE		ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkShapeID NEQ 0>
        AND			nTownmarkShapeID = #arguments.TownmarkShapeID#
		</cfif>
		ORDER BY	ynActive DESC, txtTownmarkShape
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkShape
		SET 	<cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape = '#arguments.txtTownmarkShape#',</cfif>
                <cfif ParameterExists(arguments.memTownmarkShape)>memTownmarkShape = '#arguments.memTownmarkShape#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkShapeID = #arguments.nTownmarkShapeID# 
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkShape (
            <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape,</cfif>
            <cfif ParameterExists(arguments.memTownmarkShape)>memTownmarkShape,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.txtTownmarkShape)>'#arguments.txtTownmarkShape#',</cfif>
            <cfif ParameterExists(arguments.memTownmarkShape)>'#arguments.memTownmarkShape#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
        <cfargument name="TownmarkShapeID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkShape
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkShapeID = '#arguments.TownmarkShapeID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 