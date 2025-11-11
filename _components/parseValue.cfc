<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>

	<!--- Parse Value --->
	<cffunction name="parseData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="">
		<cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">

        <cfset var qry = "">
        <cfset var data = structNew()>
            
        <cfset data.DataReversed = Trim(Reverse(arguments.RawStateData))>
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.returnedData = "">
        <cfset data.returnedDataWithCommas = "">
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = "">
            
        <cftry>
            <!--- Get Value ---> 
            <cfset data.BeginPoint = 1>
            <cfset data.EndPoint = FINDNOCASE(' ', "#data.DataReversed#", data.BeginPoint)-1>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
            <cfset data.returnedData = MID(data.DataReversed, data.BeginPoint, data.CharCount)>
            <cfset data.returnedDataWithCommas = Reverse(data.returnedData)>
            <cfset data.returnedData = ReReplace(data.returnedDataWithCommas, ',', '', "ALL")>
                
            <cfif !isNumeric(data.returnedData)>
                <cfset data.returnedData = "">
            </cfif>

            <!--- New Working Data Value --->
            <cfset data.ValueLen = Len(data.returnedDataWithCommas)> 
            <cfset data.TrimLen = Len(arguments.RawStateData) - data.ValueLen>
            <cfset data.NewValue = Left(arguments.RawStateData,data.TrimLen)>

            <!--- Remove Values that are '--' --->
            <cfset data.NewValue = Replace(data.NewValue, '--', '', "ALL")>
            
            <cfcatch type="Any"> 
                <cfset data.returnedData = "error">
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cftry>
                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtValue = '#TRIM(data.returnedData)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
                </cfquery>

                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(data.NewValue)#'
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