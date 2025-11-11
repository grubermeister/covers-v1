y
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
        <cfset data.returnedData = "n/a">
            
        <cfset data.NewValue = arguments.RawStateData>
            
        <cftry>
            <cfif Find('NOR',arguments.RawStateData)>
                <cfset data.returnedData = "NOR">
            </cfif>
            <!--- 
            <cfif arguments.RawStateData CONTAINS "NOR">
                <cfset data.returnedData = "NOR">
        
            </cfif>
            --->
               
            <cfcatch type="Any">
                <cfset data.returnedData = "ERROR"> 
            </cfcatch>
        </cftry>
                
        <cfset data.NewValue = Replace(data.NewValue, '#data.returnedData#', '', "ALL")>
                
        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkFraming = '#data.returnedData#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(data.NewValue)#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery>
        </cfif> 

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 