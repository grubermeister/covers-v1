<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Parse TownPostmark --->
	<cffunction name="parseData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="TownMark" required="true" type="string" default="">
        <cfargument name="PreviousTownMark" required="false" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = "">
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = "">
            
        <cfset local.workingData = arguments.RawStateData>
            
        <cfif TRIM(arguments.TownMark) IS ""> 
            <cftry>
                <cfset data.BeginPoint = 1>
                <!--- check if town has () after it with more town info --->
                <cfset data.EndPoint = FINDNOCASE(')(', "#local.workingData#", data.BeginPoint)>
                    
                <cfif data.EndPoint EQ 0>
                    <cfset data.EndPoint = FINDNOCASE('(', "#local.workingData#", data.BeginPoint)-1>
                </cfif>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
                <cfset data.returnedData = MID(local.workingData, data.BeginPoint, data.CharCount)>

                <cfset data.NewValue = Replace(local.workingData, '#data.returnedData#', '', "one")>

                <cfcatch type="Any"> 
                    <cfset data.returnedData = "error">
                </cfcatch>
            </cftry>
                    
            <cfif arguments.UpdateData EQ 1>
                <cftry>
                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtTownPostmark = '#TRIM(data.returnedData)#'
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
        </cfif> 

		<cfreturn data> 
	</cffunction> 

    <!--- Copy Same TownPostmark --->
	<cffunction name="copySameName" returntype="boolean" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="NewTownMark" required="true" type="string" default="">
            
        <cfset var qry = "">
        <cfset var data = structNew()>
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        UPDATE 	tblRawStateData
        SET 	txtTownPostmark = '#arguments.NewTownMark#' 
        WHERE 	nRawStateDataID = #arguments.RawStateDataID#
        </cfquery>

		<cfreturn true> 
	</cffunction> 
</cfcomponent> 