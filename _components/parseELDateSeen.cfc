<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Parse E/L Seen --->
	<cffunction name="parseELSeen" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = arguments.RawStateData>
        <cfset data.NewValue = arguments.RawStateData> 
        <cfset data.returnedData = "">
            
        <cftry>
            <cfif arguments.RawStateData CONTAINS "(E)">
                <cfset data.returnedData = "(E)">
            <cfelseif arguments.RawStateData CONTAINS "(L)">
                <cfset data.returnedData = "(L)">
            <cfelse>
                <cfset data.returnedData = "(E)">
            </cfif> 
               
            <cfcatch type="Any">
                <cfset data.returnedData = "ERROR">
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cftry>
                <cfif data.returnedData IS "(E)">
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	ynEarliestKnownDate = 1
                    WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                    </cfquery>
                <cfelseif data.returnedData IS "(L)">
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	ynLatestKnownDate = 1
                    WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                    </cfquery>
                </cfif>

                <cfset data.NewValue = Replace(data.workingData, '(E)', '', "ALL")>
                <cfset data.NewValue = Replace(data.NewValue, '(L)', '', "ALL")>

                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(ldata.NewValue)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery>
                   
                <cfcatch type="Any">
                    <!--- do nothing --->
                </cfcatch>
            </cftry>
        </cfif> 

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 