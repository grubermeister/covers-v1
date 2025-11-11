<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Parse E/L Seen --->
	<cffunction name="updateFree" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.NewValue = "">
        <cfset data.returnedData = "">
            
        <cfset data.NewValue = arguments.RawStateData>
            
        <cftry>
            <cfif arguments.RawStateData CONTAINS "Free" AND  arguments.RawStateData CONTAINS "Paid">
                <cfset data.returnedData = "Both">
                    
            <cfelseif arguments.RawStateData CONTAINS "Free">
                <cfset data.returnedData = "Free">
                    
            <cfelseif arguments.RawStateData CONTAINS "Paid">
                <cfset data.returnedData = "Paid">
            
            </cfif>
               
            <cfcatch type="Any">
                <cfset data.returnedData = "ERROR">
            </cfcatch>
        </cftry>
                
        <cfset data.NewValue = Replace(data.NewValue, '#data.returnedData#', '', "ALL")>
                
        <cfif arguments.UpdateData EQ 1>
            <cfif data.returnedData EQ 1>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateText = '#data.returnedData#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery>
            </cfif>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(data.NewValue)#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery>
        </cfif> 

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 