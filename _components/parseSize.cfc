<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Parse Single Size --->
	<cffunction name="parseData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="CurrentWidth" required="true" type="string" default="">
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
        <cfset data.workingData = arguments.RawStateData>
            
        <cfif TRIM(arguments.CurrentWidth) IS ""> 
            <cftry>
                <cfset data.BeginPoint = 2> 
                <!--- check if width has ; after it --->
                <cfset data.EndPoint = FINDNOCASE(';', "#data.workingData#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
                <cfset data.returnedData = MID(data.workingData, data.BeginPoint, data.CharCount)>
                <cfset data.returnedData = Replace(data.returnedData, ';', '', "all")>

                <cfif isNumeric(data.returnedData)>
                    <cfset data.NewValue = Replace(data.workingData, '#data.returnedData#;', '', "one")>
                <cfelse>
                    <cfset data.returnedData = "">
                </cfif>

                <cfcatch type="Any"> 
                    <cfset data.returnedData = "error">
                </cfcatch>
            </cftry>
                    
            <cfif arguments.UpdateData EQ 1 AND isNumeric(data.returnedData)>
                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	nWidth = #TRIM(data.returnedData)#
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
        
	<!--- Update Size NOT USED --->
	<cffunction name="updateSizes" returntype="struct" output="no">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
        <cfset var data = structNew()>
            
        <cfset data.width = "">
        <cfset data.height = "">
        <cfset data.cleanData = "">
            
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  Shape             =    "All" 
                  StateID           =    "#session.admin.CurrentStateID#" 
                  returnvariable    =    "qry">
        </cfinvoke>
            
            
        <cfloop query="qry">
            <cfset data.width = "">
            <cfset data.height = "">
            <cfset data.cleanData = "">
            
            <!--- Arc--->
            <cfif txtTownmarkShape IS "Arc">
                <!-- no sizes --->

            <!--- Straight line--->
            <cfelseif txtTownmarkShape IS "Straight line">
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('SL-', "#txtRawStateData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(',', "#txtRawStateData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                    <cfset data.cleanData = data.Value>

                    <cfcatch type="any">
                        <cftry>
                            <cfset data.BeginPoint = FINDNOCASE('SL-', "#txtRawStateData#", 1)>
                            <cfset data.EndPoint = FINDNOCASE(';', "#txtRawStateData#", data.BeginPoint)>
                            <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                            <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                            <cfset data.cleanData = data.Value>

                            <cfcatch type="any">
                                <cfset data.cleanData = "ERROR">
                            </cfcatch>
                        </cftry>
                    </cfcatch>
                </cftry>

                <cfset data.cleanData = ReReplace(data.cleanData, 'SL-', '', "ALL")>
                <cfset data.cleanData = ReReplace(data.cleanData, 'SL--', '', "ALL")>

                <!--- Find Width --->
                <cftry>
                    <cfset data.BeginPoint =  1>
                    <cfset data.EndPoint = FINDNOCASE('x', "#data.cleanData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(data.cleanData, data.BeginPoint, data.CharCount)>
                    <cfset data.width = data.Value>

                    <cfcatch type="any">
                        <cfset data.width = "E">
                    </cfcatch>
                </cftry>

                <!--- Find Height --->
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('x', "#data.cleanData#", data.BeginPoint) + 1>
                    <cfset data.EndPoint = Len(data.cleanData)>
                    <cfset data.CharCount = (data.EndPoint - data.BeginPoint) + 1>
                    <cfset data.Value = MID(data.cleanData, data.BeginPoint, data.CharCount)>
                    <cfset data.height = data.Value>

                    <cfcatch type="any">
                        <cfset data.height = "E">
                    </cfcatch> 
                </cftry>
                        
                <cfif isNumeric(data.height)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nHeight = #data.height#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
                        
                <cfif isNumeric(data.width)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nwidth = #data.width#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif> 

            <!--- Double Oval--->
            <cfelseif txtTownmarkShape IS "Double Oval">
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('DO-', "#txtRawStateData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(';', "#txtRawStateData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                    <cfset data.cleanData = data.Value>

                    <cfcatch type="any">
                        <cftry>
                            <cfset data.BeginPoint = FINDNOCASE('DO-', "#txtRawStateData#", 1)>
                            <cfset data.EndPoint = FINDNOCASE(',', "#txtRawStateData#", data.BeginPoint)>
                            <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                            <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                            <cfset data.cleanData = data.Value>

                            <cfcatch type="any">
                                <cfset data.cleanData = "ERROR">
                            </cfcatch>
                        </cftry>
                    </cfcatch>
                </cftry>

                <cfset data.cleanData = ReReplace(data.cleanData, 'DO-', '', "ALL")>
                <cfset data.cleanData = ReReplace(data.cleanData, 'DO--', '', "ALL")>

                <!--- Find Width --->
                <cftry>
                    <cfset data.BeginPoint =  1>
                    <cfset data.EndPoint = FINDNOCASE('x', "#data.cleanData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(data.cleanData, data.BeginPoint, data.CharCount)>
                    <cfset data.width = data.Value>

                    <cfcatch type="any">
                        <cfset data.width = "E">
                    </cfcatch>
                </cftry>

                <!--- Find Height --->
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('x', "#data.cleanData#", data.BeginPoint) + 1>
                    <cfset data.EndPoint = Len(data.cleanData)>
                    <cfset data.CharCount = (data.EndPoint - data.BeginPoint) + 1>
                    <cfset data.Value = MID(data.cleanData, data.BeginPoint, data.CharCount)>
                    <cfset data.height = data.Value>

                    <cfcatch type="any">
                        <cfset data.height = "E">
                    </cfcatch> 
                </cftry>
                        
                <cfif isNumeric(data.height)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nHeight = #data.height#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
                        
                <cfif isNumeric(data.width)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nwidth = #data.width#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif> 

            <!--- Double Circle --->
            <cfelseif txtTownmarkShape IS "Double Circle">
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('DC-', "#txtRawStateData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(';', "#txtRawStateData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                    <cfset data.cleanData = data.Value>

                    <cfcatch type="any">
                        <!--- do noithing --->
                    </cfcatch>
                </cftry>

                <cfset data.cleanData = ReReplace(data.cleanData, 'DC-', '', "ALL")>
                <cfset data.cleanData = ReReplace(data.cleanData, 'DC--', '', "ALL")>

                <!--- Find Width --->                
                <cfset data.width = data.cleanData>

                <cfif !isNumeric(data.width)>
                    <!--- Data might be seperated by comma instead of semi-colon --->
                    <cftry>
                        <cfset data.BeginPoint = FINDNOCASE('DC-', "#txtRawStateData#", 1)>
                        <cfset data.EndPoint = FINDNOCASE(',', "#txtRawStateData#", data.BeginPoint)>
                        <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                        <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                        <cfset data.cleanData = data.Value>

                        <cfcatch type="any">
                            <!--- do noithing --->
                        </cfcatch>
                    </cftry>

                    <cfset data.cleanData = ReReplace(data.cleanData, 'DC-', '', "ALL")>
                    <cfset data.cleanData = ReReplace(data.cleanData, 'DC--', '', "ALL")>

                </cfif>
                        
                <cfif isNumeric(data.height)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nHeight = #data.height#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
                        
                <cfif isNumeric(data.width)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nwidth = #data.width#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif> 

            <!--- Double Line Circle --->
            <cfelseif txtTownmarkShape IS "Double Line Circle">
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('DLC-', "#txtRawStateData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(';', "#txtRawStateData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                    <cfset data.cleanData = data.Value>

                    <cfcatch type="any">
                        <!--- do noithing --->
                    </cfcatch>
                </cftry>

                <cfset data.cleanData = ReReplace(data.cleanData, 'DLC-', '', "ALL")>
                <cfset data.cleanData = ReReplace(data.cleanData, 'DLC--', '', "ALL")>

                <!--- Find Width --->                
                <cfset data.width = data.cleanData>

                <cfif !isNumeric(data.width)>
                    <!--- Data might be seperated by comma instead of semi-colon --->
                    <cftry>
                        <cfset data.BeginPoint = FINDNOCASE('DLC-', "#txtRawStateData#", 1)>
                        <cfset data.EndPoint = FINDNOCASE(',', "#txtRawStateData#", data.BeginPoint)>
                        <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                        <cfset data.Value = MID(txtRawStateData, data.BeginPoint, data.CharCount)>
                        <cfset data.cleanData = data.Value>

                        <cfcatch type="any">
                            <!--- do noithing --->
                        </cfcatch>
                    </cftry>

                    <cfset data.cleanData = ReReplace(data.cleanData, 'DLC-', '', "ALL")>
                    <cfset data.cleanData = ReReplace(data.cleanData, 'DLC--', '', "ALL")>

                </cfif>
                        
                <cfif isNumeric(data.height)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nHeight = #data.height#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif>
                        
                <cfif isNumeric(data.width)>
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	nwidth = #data.width#
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>
                </cfif> 
            </cfif>
        </cfloop>

		<cfreturn data> 
	</cffunction> 
</cfcomponent> 
