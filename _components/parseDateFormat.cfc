<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Update Date Format --->
	<cffunction name="parseData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="ListOfColor" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = "n/a"> 
        <cfset data.NewValue = arguments.RawStateData> 
        <cfset data.workingData = arguments.RawStateData>
            
        <cfif data.workingData CONTAINS "MDD or MD">
            <cfset data.returnedData = "MDD or MD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'MDD or MD', '', "ALL"))>
        <cfelseif data.workingData CONTAINS "MD or MDD">
            <cfset data.returnedData = "MD or MDD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'MD or MDD', '', "ALL"))>
        <cfelseif data.workingData CONTAINS "YMDD">
            <cfset data.returnedData = "YMDD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'YMDD', '', "ALL"))>
        <cfelseif data.workingData CONTAINS "YMD">
            <cfset data.returnedData = "YMD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'YMD', '', "ALL"))> 
        <cfelseif data.workingData CONTAINS "MDD">
            <cfset data.returnedData = "MDD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'MDD', '', "ALL"))>
        <cfelseif data.workingData CONTAINS "MD">
            <cfset data.returnedData = "MD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'MD', '', "ALL"))>
        <cfelseif data.workingData CONTAINS "YD">
            <cfset data.returnedData = "YD"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, 'YD', '', "ALL"))>
        </cfif>
            
        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkDateFormat = '#data.returnedData#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#data.NewValue#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery> 
        </cfif> 

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 