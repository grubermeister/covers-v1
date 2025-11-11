<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- get List of Colors --->
	<cffunction name="getListColors" returntype="struct" output="no"> 
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="ListOfColor" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = ""> 
        <cfset data.NewValue = arguments.RawStateData> 
        <cfset data.workingData = arguments.RawStateData>
            
        <!--- Find Month --->
        <cfloop list="#arguments.ListOfColor#" index="adder">
            <cfif data.NewValue CONTAINS adder>
                <cfset data.NewValue = TRIM(Replace(data.NewValue, '#adder#', '', "ALL"))>
                <cfset data.returnedData = ListAppend(data.returnedData, adder)>
            </cfif> 
        </cfloop>
            
        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkColor = '#data.returnedData#'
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