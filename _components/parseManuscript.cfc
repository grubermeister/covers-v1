<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Parse E/L Seen --->
	<cffunction name="parseData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.NewValue = "">
        <cfset data.returnedData = "">
        <cfset data.updateValue = 0>
            
        <cfset data.NewValue = arguments.RawStateData>
            
        <cftry>
            <cfif arguments.RawStateData CONTAINS "Ms;" OR arguments.RawStateData CONTAINS "Ms)">
                <cfset data.returnedData = 1>
                <cfset data.updateValue = 1>
            <cfelseif arguments.RawStateData CONTAINS "[ms]">
                <cfset data.returnedData = 0>
            <cfelse>
                <cfset data.returnedData = 0>
            </cfif> 
               
            <cfcatch type="Any">
                <cfset data.returnedData = "ERROR">
            </cfcatch>
        </cftry>
        
        <cfif data.returnedData EQ 1 AND data.updateValue EQ 1>
            <cfset data.NewValue = Replace(data.NewValue, 'Ms;', '', "ALL")>
            <cfset data.NewValue = Replace(data.NewValue, 'Ms)', '', "ALL")>
            <!---
            <cfset data.NewValue = Replace(data.NewValue, '[ms]', '', "ALL")>
            --->
        </cfif>
                
        <cfif arguments.UpdateData EQ 1>
            <cfif data.returnedData EQ 1>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	ynManuscript = 1
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery>
            </cfif>
            
            <cfif data.updateValue EQ 1>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(data.NewValue)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery>
            </cfif>
        </cfif> 

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 