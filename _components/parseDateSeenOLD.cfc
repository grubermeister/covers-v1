<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Clear Dates --->
	<cffunction name="clearDates" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
        <cfset var qry = "">

        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
        UPDATE 	tblRawStateData
        SET 	nEarliestUseDay = NULL,
                txtEarliestUseMonth = NULL,
                txtEarliestUseYear = NULL,
                nLatestUseDay = NULL,
                txtLatestUseMonth = NULL,
                txtLatestUseYear = NULL
        WHERE 	nStateID = #arguments.StateID#
        </cfquery>

		<cfreturn true> 
	</cffunction> 
        
	<!--- Copy txtDateSeen to txtWorkingData --->
	<cffunction name="moveToWorkingData" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtDateSeen, nEarliestUseDay, txtEarliestUseMonth, txtEarliestUseYear, 
                    nLatestUseDay, txtLatestUseMonth, txtLatestUseYear, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(txtDateSeen)#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>

		<cfreturn true> 
	</cffunction> 
            
	<!--- Remove '.' --->
	<cffunction name="removePeriods" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = "">
        <cfset var NewData = "">
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfset NewData = ReReplace(txtWorkingData, '\.', '', "ALL")>
            <cfset NewData = TRIM(ReReplace(NewData, '--,', '', "ALL"))>
            
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#NewData#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction> 
            
	<!--- Update ones with only year --->
	<cffunction name="yearOnly" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = "">
        <cfset var NewData = "">
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfif Len(txtWorkingData) EQ 4>
                <cfif isNumeric(txtWorkingData)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtWorkingData = '',
                            txtEarliestUseYear = '#TRIM(txtWorkingData)#'
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
            </cfif>
        </cfloop>
            
		<cfreturn true> 
	</cffunction> 
            
	<!--- Update txtEarliestUseMonth --->
	<cffunction name="updateMonth" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = "">
        <cfset var NewData = "">
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfset MonthList = "Jan,Feb,March,April,May,June,July,Aug,Sept,Oct,Nov,Dec">
                
            <cfloop list="#MonthList#" index="adder">
                <cfif txtWorkingData CONTAINS adder>
                    <cfset NewData = TRIM(ReReplace(txtWorkingData, '#adder#', '', "ALL"))>
                    
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtWorkingData = '#TRIM(NewData)#',
                            txtEarliestUseMonth = '#adder#'
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
            </cfloop>
        </cfloop>

		<cfreturn true> 
	</cffunction> 
            
	<!--- Loop 1 - 31 update nEarliestUseDay --->
	<cffunction name="updateDay" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qry2 = "">
        <cfset var qryUpdate = "">
        <cfset var NewData = "">
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfloop from="10" to="31" index="adder">
                <cfset searchVar = adder & ','>
                <cfif txtWorkingData CONTAINS searchVar>
                    <cfset NewData = TRIM(ReReplace(txtWorkingData, '#searchVar#', '', "ALL"))>
                    
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtWorkingData = '#TRIM(NewData)#',
                            nEarliestUseDay = '#adder#'
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
            </cfloop>
        </cfloop>
                
        <cfquery name="qry2" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
                
        <cfloop query="qry2"> 
            <cfloop from="1" to="9" index="adder">
                <cfset searchVar = adder & ','>
                <cfif txtWorkingData CONTAINS searchVar>
                    <cfset NewData = TRIM(ReReplace(txtWorkingData, '#searchVar#', '', "ALL"))>
                    
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtWorkingData = '#TRIM(NewData)#',
                            nEarliestUseDay = '#adder#'
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
            </cfloop>
        </cfloop>

		<cfreturn true>
	</cffunction> 
                
	<!--- 5 Characters cYYYY & YYYYs --->
	<cffunction name="fiveChr" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
        <cfset var NewData = "">
            
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfif TRIM(Len(txtWorkingData)) EQ 5>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '',
                        txtEarliestUseYear = '#TRIM(txtWorkingData)#'
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>
            </cfif>
        </cfloop>
            
		<cfreturn true> 
	</cffunction>
            
	<!--- YYYY-YY --->
	<cffunction name="YYYYandYY" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
        <cfset var NewData = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfif TRIM(Len(txtWorkingData)) EQ 7> 
                <cfset EarlistYear = Left(txtWorkingData,4)>
                <cfset EarlistYearPart = Left(txtWorkingData,2)>
                <cfset LatestYearPart = Right(txtWorkingData,2)>
                <cfset LatestYear = EarlistYearPart & LatestYearPart>
                
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '',
                        txtEarliestUseYear = '#TRIM(EarlistYear)#',
                        txtLatestUseYear = '#TRIM(LatestYear)#'
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>
            </cfif>
        </cfloop>
            
		<cfreturn true> 
	</cffunction> 
                    
	<!--- YYYY-YYYY --->
	<cffunction name="YYYYandYYYY" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
        <cfset var NewData = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtWorkingData
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry">
            <cfif TRIM(Len(txtWorkingData)) EQ 9> 
                <cfset EarlistYear = Left(txtWorkingData,4)>
                <cfset LatestYear = Right(txtWorkingData,4)> 
                
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '',
                        txtEarliestUseYear = '#TRIM(EarlistYear)#',
                        txtLatestUseYear = '#TRIM(LatestYear)#'
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>
            </cfif>
        </cfloop>
            
		<cfreturn true> 
	</cffunction> 
                
	<!--- (L) MoveToLatest --->
	<cffunction name="MoveToLatest" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
        <cfset var NewData = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtRawStateData, txtDateSeen, nEarliestUseDay, txtEarliestUseMonth, txtEarliestUseYear, 
                    nLatestUseDay, txtLatestUseMonth, txtLatestUseYear
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
        <cfloop query="qry"> 
            <cfif LEFT(txtRawStateData,3) IS "(L)">
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	nLatestUseDay = '#nEarliestUseDay#',
                        txtLatestUseMonth = '#txtEarliestUseMonth#',
                        txtLatestUseYear = '#txtEarliestUseYear#',
                        nEarliestUseDay = NULL, 
                        txtEarliestUseMonth = NULL, 
                        txtEarliestUseYear = NULL
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>
            </cfif>
        </cfloop> 
            
		<cfreturn true> 
	</cffunction> 
            
	<!--- MoveToLatest to Parent (not finished) --->
	<cffunction name="MoveToLatestToParent" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
        <cfset var NewData = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID, txtRawStateData, txtDateSeen, nEarliestUseDay, txtEarliestUseMonth, txtEarliestUseYear, 
                    nLatestUseDay, txtLatestUseMonth, txtLatestUseYear
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        </cfquery>
            
		<cfreturn true> 
	</cffunction> 
</cfcomponent> 