<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownID) AS totalTowns
        FROM    tblTowns
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalTowns> 
	</cffunction> 
            
	<!--- Get Count --->
	<cffunction name="addIfNeeded" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qInsert = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	nTownID
        FROM    tblTowns
		WHERE 	txtTown = '#arguments.Town#'
        AND		nStateID = #arguments.StateID#
        AND     ynDeleted = 0
		</cfquery>
            
        <cfif qry.RecordCount EQ 0>
            <cfquery name="qInsert" datasource="#request.worldcoversDSN#">  
            INSERT INTO tblTowns (txtTown, nStateID, dtEntered, dtUpdated)
            VALUES ('#arguments.Town#', #arguments.StateID#, #Now()#, #Now()#)
            </cfquery>
        </cfif> 

		<cfreturn true> 
	</cffunction> 
        
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="TownID" required="false" type="numeric" default="0">
        <cfargument name="StateID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		t.nTownID, t.txtTown, t.nStateID, 
                    t.ynActive, t.ynDeleted, t.dtEntered, t.dtUpdated,
                    s.txtState
        FROM        tblTowns t, tblStates s
        WHERE		t.nStateID = s.nStateID
        AND         t.ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	t.ynActive = 1
		</cfif>
        <cfif arguments.TownID NEQ 0>
        AND			t.nTownID = #arguments.TownID#
		</cfif>
        <cfif arguments.StateID NEQ 0>
        AND			t.nStateID = #arguments.StateID#
		</cfif>
		ORDER BY	t.ynActive DESC, t.txtTown, s.txtState
        </cfquery>

		<cfreturn qry> 
	</cffunction>

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTowns
		SET 	<cfif ParameterExists(arguments.txtTown)>txtTown = '#arguments.txtTown#',</cfif>
				<cfif ParameterExists(arguments.nStateID)>nStateID = #arguments.nStateID#,</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownID = #arguments.nTownID#
		</cfquery>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var qry = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		INSERT INTO tblTowns (
			<cfif ParameterExists(arguments.txtTown)>txtTown,</cfif> 
			<cfif ParameterExists(arguments.nStateID)>nStateID,</cfif> 
			<cfif ParameterExists(arguments.ynActive)>ynActive,</cfif> 
			dtUpdated,
            dtEntered
		)
		VALUES (
			<cfif ParameterExists(arguments.txtTown)>'#arguments.txtTown#',</cfif>
			<cfif ParameterExists(arguments.nStateID)>#arguments.nStateID#,</cfif>
			<cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery> 

		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="TownID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTowns
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownID = #arguments.TownID#
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 