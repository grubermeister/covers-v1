<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Update Amounts Only --->
	<cffunction name="updateAmountsOnly" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.NewValue = "">
        <cfset data.returnedData = "">
            
        <cfset data.NewValue = arguments.RawStateData>
            
        <cfset data.NewValue = Replace(data.NewValue, '(', '', "all")>
        <cfset data.NewValue = Replace(data.NewValue, ')', '', "all")>
            
        <cftry>
            <cfloop list="#data.NewValue#" index="adder">
                <cfif isNumeric(TRIM(adder))>
                    <cfset data.returnedData = ListAppend(data.returnedData, adder)>
                </cfif>
            </cfloop>
                
            <cfcatch type="Any">
                <cfset data.returnedData = "error">
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cfif TRIM(data.returnedData) IS NOT "" AND TRIM(data.returnedData) IS NOT "ERROR">
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateText = '#TRIM(data.returnedData)#'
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
        

    <!--- Update Paid and Free With No Amounts --->
	<cffunction name="updatePaidAndFreeWithNoAmounts" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.NewValue = "">
        <cfset data.returnedData = "">
            
        <cfset data.NewValue = arguments.RawStateData>
            
        <cftry>
            <cfif arguments.RawStateData CONTAINS "(FREE,PAID)">
                <cfset data.returnedData = "Free/Paid"> 
                <cfset data.NewValue = Replace(data.NewValue, '(FREE,PAID)', '', "ALL")>
            </cfif>
                
            <cfif arguments.RawStateData CONTAINS "(PAID,FREE)">
                <cfset data.returnedData = "Free/Paid">
                <cfset data.NewValue = Replace(data.NewValue, '(PAID,FREE)', '', "ALL")>
            </cfif>
               
            <cfcatch type="Any">
                <cfset data.returnedData = "ERROR">
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cfif TRIM(data.returnedData) IS NOT "" AND TRIM(data.returnedData) IS NOT "ERROR">
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateText = '#TRIM(data.returnedData)#'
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
                
    <!--- Update Paid/Free With No Amounts --->
	<cffunction name="updatePaidFreeWithNoAmounts" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.NewValue = "">
        <cfset data.returnedData = "">
            
        <cfset data.NewValue = arguments.RawStateData>
            
        <cftry>
            <cfif arguments.RawStateData CONTAINS "(PAID)">
                <cfset data.returnedData = "Paid">
                <cfset data.NewValue = Replace(data.NewValue, '(PAID)', '', "ALL")>
            </cfif>
                
            <cfif arguments.RawStateData CONTAINS "(FREE)">
                <cfset data.returnedData = "Free">
                <cfset data.NewValue = Replace(data.NewValue, '(FREE)', '', "ALL")>
            </cfif>
               
            <cfcatch type="Any">
                <cfset data.returnedData = "ERROR">
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cfif TRIM(data.returnedData) IS NOT "" AND TRIM(data.returnedData) IS NOT "ERROR">
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateText = '#TRIM(data.returnedData)#'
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