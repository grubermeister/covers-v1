<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- get List of Colors --->
	<cffunction name="parseData" returntype="struct" output="no"> 
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="ListOfColor" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = ""> 
        <cfset data.NewValue = arguments.RawStateData> 
        <cfset data.workingData = arguments.RawStateData>
            
        <!--- Find Locations --->
        <cfif data.workingData CONTAINS "[attached]"> 
            <cfset data.NewValue = TRIM(Replace(data.NewValue, '[attached]', '', "ALL"))>
            <cfset data.returnedData = "Attached">
                
        <cfelseif data.workingData CONTAINS "[both attached]">
            <cfset data.NewValue = TRIM(Replace(data.NewValue, '[both attached]', '', "ALL"))>
            <cfset data.returnedData = "Attached">
                
        <cfelseif data.workingData CONTAINS "[attached rate]">
            <cfset data.NewValue = TRIM(Replace(data.NewValue, '[attached rate]', '', "ALL"))>
            <cfset data.returnedData = "Attached">
                
        <cfelseif data.workingData CONTAINS "[attached rates]">
            <cfset data.NewValue = TRIM(Replace(data.NewValue, '[attached rates]', '', "ALL"))>
            <cfset data.returnedData = "Attached">
                
        <cfelseif data.workingData CONTAINS "[all attached]">
            <cfset data.NewValue = TRIM(Replace(data.NewValue, '[all attached]', '', "ALL"))>
            <cfset data.returnedData = "Attached">
        </cfif>

        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkRateLocation = '#data.returnedData#'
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