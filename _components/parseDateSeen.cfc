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
                nEarliestUseYear = NULL,
                nLatestUseDay = NULL,
                txtLatestUseMonth = NULL,
                txtLatestUseYear = NULL,
                nLatestUseYear = NULL
        WHERE 	nStateID = #arguments.StateID#
        </cfquery>

		<cfreturn true> 
	</cffunction> 
        
	<!--- Get Date Sting from Working Data --->
	<cffunction name="getDateString" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="DateSeen" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = "">
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.EndPoint1 = 0>
        <cfset data.EndPoint2 = 0>
        <cfset data.CharCount = 0>
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = "">
            
        <cfset local.workingData = arguments.RawStateData>
            
        <cfif TRIM(arguments.DateSeen) IS "" AND local.workingData IS NOT ""> 
            <cftry>
                <!--- find first ";" --->
                <!--- find first ")" --->
                <!--- which one comes first? --->
                <!--- get text and remove '(' --->
                
                <cfset data.BeginPoint = 1>
                <!--- check if town has () after it with more town info --->
                <cfset data.EndPoint1 = FINDNOCASE(';', "#local.workingData#", data.BeginPoint)>
                <cfset data.EndPoint2 = FINDNOCASE(')', "#local.workingData#", data.BeginPoint)>
                    
                <cfif data.EndPoint1 EQ 0 AND data.EndPoint2 EQ 0>
                    <cfset data.returnedData = "no end point">
                <cfelse>    
                    <cfif data.EndPoint1 GT data.EndPoint2 OR data.EndPoint1 EQ 0>
                        <cfset data.EndPoint = data.EndPoint2>
                    <cfelse>
                        <cfset data.EndPoint = data.EndPoint1>
                    </cfif>
                        
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.returnedData = MID(local.workingData, data.BeginPoint, data.CharCount)>
                    <cfset data.returnedData = Replace(data.returnedData, '(', '', "one")>
                        
                    <cfif Right(data.returnedData, 1) IS "s">
                        <cfset data.NewValue = Replace(local.workingData, '#data.returnedData#', '', "one")>
                    <cfelse>
                        <cfif !isNumeric(Right(data.returnedData, 1))>
                            <cfset data.returnedData = "">
                        <cfelse>
                            <cfset data.NewValue = Replace(local.workingData, '#data.returnedData#', '', "one")>
                        </cfif>
                    </cfif>
                </cfif>

                <cfcatch type="Any"> 
                    <cfset data.returnedData = "error">
                </cfcatch>
            </cftry>
                    
            <cfif arguments.UpdateData EQ 1>
                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtDatesSeen = '#TRIM(data.returnedData)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
                </cfquery>

                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(data.NewValue)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
                </cfquery>
            </cfif>
        </cfif> 

		<cfreturn data> 
	</cffunction> 
                        
	<!--- Seperate Years Only --->
	<cffunction name="parseYearsOnly" returntype="struct" output="no"> 
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="EarliestKnownDate" required="true" type="numeric" default="0">
        <cfargument name="LatestKnownDate" required="true" type="numeric" default="0">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.EarliestMonth = "">
        <cfset data.EarliestDay = "">
        <cfset data.EarliestYear = "">
        <cfset data.LatestMonth = "">
        <cfset data.LatestDay = "">
        <cfset data.LatestYear = "">
        <cfset data.NewData = arguments.RawStateData> 
            
        <cfset data.workingData = arguments.RawStateData>
        <!--- check if only year(s); remove -, c and s; if numeric then it's just year(s) ---> 
        <cfset data.workingData = TRIM(Replace(data.workingData, '-', '', "ALL"))>
        <cfset data.workingData = TRIM(Replace(data.workingData, 'c', '', "ALL"))>
        <cfset data.workingData = TRIM(Replace(data.workingData, 's', '', "ALL"))>

        <cfif isNumeric(data.workingData)>
            <cfif arguments.LatestKnownDate EQ 1>
                <cfset data.LatestYear = arguments.RawStateData>
            <cfelse>
                <cfset data.EarliestYear = arguments.RawStateData>
            </cfif>
            <cfset data.NewData = "">
                
            <cfif arguments.UpdateData EQ 1>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtLatestUseYear = '#data.LatestYear#',
                        txtEarliestUseYear = '#data.EarliestYear#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery> 
                
                <cfif isNumeric(data.EarliestYear)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nEarliestUseYear = #data.EarliestYear#
                    WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                    </cfquery>     
                </cfif>
                
                <cfif isNumeric(data.LatestYear)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nLatestUseYear = #data.LatestYear#
                    WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                    </cfquery>     
                </cfif>

                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtDatesSeen = NULL
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery> 
            </cfif> 
                
            <cfreturn data>
        </cfif>

		<cfreturn data> 
	</cffunction> 
                
    <!--- Seperate Month Day Year --->
	<cffunction name="parseMonthDayYear" returntype="struct" output="no"> 
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="EarliestKnownDate" required="true" type="numeric" default="0">
        <cfargument name="LatestKnownDate" required="true" type="numeric" default="0">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
            
        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.EarliestMonth = "">
        <cfset data.EarliestDay = "">
        <cfset data.EarliestYear = "">
        <cfset data.LatestMonth = "">
        <cfset data.LatestDay = "">
        <cfset data.LatestYear = "">
        <cfset data.MonthList = "Jan,Feb,March,April,May,June,July,Aug,Sept,Oct,Nov,Dec">
        <cfset data.NewData = ""> 
        <cfset data.MarkAsError = 0>
        <cfset data.workingData = arguments.RawStateData>
            
        <cfset data.workingData = Replace(arguments.RawStateData, '.', '', "ALL")>
        <cfset data.NewData = Replace(arguments.RawStateData, '.', '', "ALL")>
            
        <!--- Find Month --->
        <cfloop list="#data.MonthList#" index="adder">
            <cfif data.workingData CONTAINS adder>
                <cfset data.NewData = TRIM(Replace(data.NewData, '#adder#', '', "ALL"))>

                <cfif arguments.LatestKnownDate EQ 1>
                    <cfset data.LatestMonth = adder>
                <cfelse>
                    <cfset data.EarliestMonth = adder>
                </cfif>
                <cfbreak>
            </cfif>
        </cfloop>
                        
        <!--- Find Year --->
        <cfif arguments.LatestKnownDate EQ 1>
            <cfset data.LatestYear = RIGHT(data.NewData, 4)>
            <cfset data.NewData = TRIM(Replace(data.NewData, '#data.LatestYear#', '', "ALL"))>
        <cfelse>
            <cfset data.EarliestYear = RIGHT(data.NewData, 4)>
            <cfset data.NewData = TRIM(Replace(data.NewData, '#data.EarliestYear#', '', "ALL"))>
        </cfif>
                        
        <!--- Find Day --->
        <cfif arguments.LatestKnownDate EQ 1>
            <cfset data.LatestDay = TRIM(Replace(data.NewData, ',', '', "ALL"))>
            <cfif isNumeric(data.LatestDay) OR TRIM(data.LatestDay) IS "">
                <cfset data.NewData = TRIM(Replace(data.NewData, '#data.LatestDay#', '', "ALL"))>
            <cfelse>
                <cfset data.LatestDay = "error">
            </cfif>
        <cfelse>
            <cfset data.EarliestDay = TRIM(Replace(data.NewData, ',', '', "ALL"))>
            <cfif isNumeric(data.EarliestDay) OR TRIM(data.EarliestDay) IS "">
                <cfset data.NewData = TRIM(Replace(data.NewData, '#data.EarliestDay#', '', "ALL"))>
            <cfelse>
                <cfset data.EarliestDay = "error">
            </cfif>
        </cfif>
                    
        <cfif TRIM(data.EarliestDay) IS NOT "" AND !isNumeric(data.EarliestDay)>
            <cfset data.MarkAsError = 1> 
        </cfif>
        <cfif TRIM(data.EarliestYear) IS NOT "" AND !isNumeric(data.EarliestYear)>
            <cfset data.MarkAsError = 1>
        </cfif>
        <cfif TRIM(data.LatestDay) IS NOT "" AND !isNumeric(data.LatestDay)>
            <cfset data.MarkAsError = 1>
        </cfif>
        <cfif TRIM(data.LatestYear) IS NOT "" AND !isNumeric(data.LatestYear)>
            <cfset data.MarkAsError = 1>
        </cfif>
            
        <cfif TRIM(data.LatestYear) IS NOT "" AND LEN(data.LatestYear) NEQ 4>
            <cfset data.MarkAsError = 1>
        </cfif>
            
        <cfif TRIM(data.EarliestYear) IS NOT "" AND LEN(data.EarliestYear) NEQ 4>
            <cfset data.MarkAsError = 1>
        </cfif>
                
        <cfset data.NewData = TRIM(Replace(data.NewData, ',', '', "ALL"))>
            
        <cfif arguments.UpdateData EQ 1 AND data.MarkAsError EQ 0> 
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	<cfif isNumeric(data.EarliestDay)>nEarliestUseDay = #data.EarliestDay#,</cfif>
                    txtEarliestUseMonth = '#data.EarliestMonth#',
                    txtEarliestUseYear = '#data.EarliestYear#',
                    <cfif isNumeric(data.EarliestYear)>nEarliestUseYear = #data.EarliestYear#,</cfif>
                    <cfif isNumeric(data.LatestDay)>nLatestUseDay = #data.LatestDay#,</cfif>
                    txtLatestUseMonth = '#data.LatestMonth#',
                    <cfif isNumeric(data.LatestYear)>nLatestUseYear = #data.LatestYear#,</cfif>
                    txtLatestUseYear = '#data.LatestYear#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtDatesSeen = NULL
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery> 
        </cfif> 

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 