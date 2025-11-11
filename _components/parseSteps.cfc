<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- get Steps --->
	<cffunction name="getList" returntype="query" output="no"> 
        <cfargument name="StateID" required="true" type="numeric" default="0">
        <cfargument name="Step" required="true" type="numeric" default="0">
            
        <cfset var qry = ""> 
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT  nParseStepID, txtParseStep, nStateID, ynCompleted, nOrder
        FROM    tblParseSteps
        WHERE   nStateID = #arguments.StateID#
        <cfif arguments.Step NEQ 0>
        AND     nOrder = #arguments.Step#
        </cfif>
        </cfquery>

		<cfreturn qry> 
	</cffunction> 
        
    <!--- get Step Counts --->
	<cffunction name="getStepCounts" returntype="struct" output="no"> 
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.totalSteps = 0>
        <cfset data.totalCompleted = 0> 
            
        <cfquery name="allSteps" datasource="#request.worldcoversDSN#">
        SELECT  nParseStepID, txtParseStep, nStateID, ynCompleted, 
                nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM    tblParseSteps
        WHERE   nStateID = #arguments.StateID#
        </cfquery>

        <cfquery name="completedSteps" datasource="#request.worldcoversDSN#">
        SELECT  nParseStepID, txtParseStep, nStateID, ynCompleted, 
                nOrder, ynActive, ynDeleted, dtEntered, dtUpdated
        FROM    tblParseSteps
        WHERE   nStateID = #arguments.StateID#
        AND     ynCompleted = 1
        </cfquery>
            
        <cfset data.totalSteps = allSteps.recordCount>
        <cfset data.totalCompleted = completedSteps.recordCount> 

		<cfreturn data> 
	</cffunction> 

    <!--- update Completed --->
	<cffunction name="updateCompleted" returntype="boolean" output="no"> 
        <cfargument name="ParseStepID" required="true" type="numeric" default="0">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        <cfargument name="Completed" required="true" type="numeric" default="1">
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        UPDATE 	tblParseSteps
        SET 	ynCompleted = #arguments.Completed#
        WHERE   nStateID = #arguments.StateID#
        AND     nOrder = #arguments.ParseStepID#
        </cfquery>

		<cfreturn true> 
	</cffunction> 
</cfcomponent> 