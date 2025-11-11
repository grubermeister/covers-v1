<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>

	<!--- Parse Shape --->
	<cffunction name="updateShape" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">

        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = ""> 
        <cfset data.NewValue = arguments.RawStateData> 
        <cfset data.workingData = arguments.RawStateData>
            
            <cfif data.workingData CONTAINS "Arc-">
                <cfset data.returnedData = "Arc"> 

            <cfelseif data.workingData CONTAINS "DC-">
                <cfset data.returnedData = "Double Circle"> 
                    
            <cfelseif data.workingData CONTAINS "DLC-">
                <cfset data.returnedData = "Double Line Circle"> 
                    
            <cfelseif data.workingData CONTAINS "DLDC-">
                <cfset data.returnedData = "Double Line Double Circle"> 
                    
            <cfelseif data.workingData CONTAINS "DO-">
                <cfset data.returnedData = "Double Oval"> 
                    
            <cfelseif data.workingData CONTAINS "DLO-">
                <cfset data.returnedData = "Double Line Oval"> 
                    
            <cfelseif data.workingData CONTAINS "fancy">
                <cfset data.returnedData = "Fancy/morticed"> 
                    
            <cfelseif data.workingData CONTAINS "O-">
                <cfset data.returnedData = "Oval"> 
                    
            <cfelseif data.workingData CONTAINS "SL-">
                <cfset data.returnedData = "Straight line"> 
                    
            <cfelseif data.workingData CONTAINS "C-">
                <cfset data.returnedData = "Circle"> 

            <cfelse>
                <cfset data.returnedData = ""> 
            </cfif>
            
        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkShape = '#data.returnedData#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID#
            </cfquery>
        </cfif> 

		<cfreturn data> 
	</cffunction> 
                
    <!--- Update Size ---> 
	<cffunction name="updateShapeSize" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="WorkingData" required="true" type="string" default="">
        <cfargument name="ListOfColor" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">

        <cfset var data = structNew()>
        <cfset data.returnedData = "n/a"> 
        <cfset data.TownmarkShape = arguments.TownmarkShape>
        <cfset data.ShapeSizeText = "">
        <cfset data.MethodUsed = 0>
        <cfset data.ShapeMethodUsed = 0>
        <cfset data.BeginPoint = "">
        <cfset data.EndPoint = "">
        <cfset data.CharCount = "">
        <cfset data.Value = "">
        <cfset data.SizeBeginPoint = "">
        <cfset data.SizeEndPoint = "">
        <cfset data.SizeCharCount = "">
        <cfset data.SizeValue = "">
        <cfset data.NewValue = arguments.WorkingData> 
        <cfset data.NewShapeValue = arguments.WorkingData> 
        <cfset data.WorkingData = arguments.WorkingData>
        <cfset data.width = "">
        <cfset data.height = "">
        <cfset data.tempShapeSize = "">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 

        <!--- Arc--->
        <cfif arguments.TownmarkShape IS "Arc">
            <cfset data.ShapeSizeText = "Arc-">
                
        <!--- Straight line--->
        <cfelseif arguments.TownmarkShape IS "Straight line">
            <cfset data.ShapeSizeText = "SL-">
                
        <!--- Double Oval --->
        <cfelseif arguments.TownmarkShape IS "Double Oval">
            <cfset data.ShapeSizeText = "DO-">
                
        <!--- Double Circle --->
        <cfelseif arguments.TownmarkShape IS "Double Circle">
            <cfset data.ShapeSizeText = "DC-">
                
        <!--- Double Line Circle --->
        <cfelseif arguments.TownmarkShape IS "Double Line Circle">
            <cfset data.ShapeSizeText = "DLC-">
                
        <!--- Oval --->
        <cfelseif arguments.TownmarkShape IS "Oval"> 
            <cfset data.ShapeSizeText = "O-">
                
        <!--- Octagon--->
        <cfelseif arguments.TownmarkShape IS "Octagon"> 
            <cfset data.ShapeSizeText = "Octagon-">
                
        <!--- Circle--->
        <cfelseif arguments.TownmarkShape IS "Circle"> 
            <cfset data.ShapeSizeText = "C-">
                
        </cfif>
            
        <!--- Get Values --->
        <cfif arguments.TownmarkShape IS NOT "">
            <cfinvoke component         =    "_components.parseShapeSizes" 
                      method            =    "getValues" 
                      ShapeSizeText     =    "#data.ShapeSizeText#"
                      WorkingData       =    "#data.WorkingData#"
                      returnvariable    =    "valueInfo">
            </cfinvoke>
            
            <cfset data.MethodUsed = valueInfo.MethodUsed>
            <cfset data.ShapeMethodUsed = valueInfo.ShapeMethodUsed>
            <cfset data.BeginPoint = valueInfo.BeginPoint>
            <cfset data.EndPoint = valueInfo.EndPoint>
            <cfset data.CharCount = valueInfo.CharCount>
            <cfset data.Value = valueInfo.Value>
                
            <cfset data.SizeBeginPoint = valueInfo.SizeBeginPoint>
            <cfset data.SizeEndPoint = valueInfo.SizeEndPoint>
            <cfset data.SizeCharCount = valueInfo.SizeCharCount>
            <cfset data.SizeValue = valueInfo.SizeValue>

            <cfset data.height = valueInfo.height>
            <cfset data.width = valueInfo.width> 
            <cfset data.NewShapeValue = valueInfo.NewShapeValue> 
            <cfset data.NewValue = valueInfo.NewValue> 
        </cfif>

        <cfif arguments.UpdateData EQ 1>
            <cfif isNumeric(data.height)>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	nHeight = #data.height#
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery>
                
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(data.NewValue)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery> 
            </cfif>

            <cfif isNumeric(data.width)>
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	nWidth = #data.width#
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery>
                
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(data.NewValue)#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID#
                </cfquery> 
            </cfif>
        </cfif>

		<cfreturn data> 
	</cffunction> 
                        
    <!--- Update Size --->
	<cffunction name="updateShapeSizeOLD" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">
        <cfargument name="RawStateData" required="true" type="string" default="">
        <cfargument name="ListOfColor" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">

        <cfset var data = structNew()>
        <cfset data.workingData = "">
        <cfset data.returnedData = ""> 
        <cfset data.NewValue = arguments.RawStateData> 
        <cfset data.NewShapeValue = arguments.RawStateData> 
        <cfset data.workingData = arguments.RawStateData>
        <cfset data.width = "">
        <cfset data.height = "">
        <cfset data.tempShapeSize = "">
        <cfset var qry = "">
        <cfset var qryUpdate = ""> 
            
        <!--- Arc--->
        <cfif arguments.TownmarkShape IS "Arc">
            <!-- no sizes --->

        <!--- Straight line--->
        <cfelseif arguments.TownmarkShape IS "Straight line">
            <cftry>
                <cfset data.tempShapeSize = "SL-">
                <cfset data.BeginPoint = FINDNOCASE('SL-', "#data.workingData#", 1)>
                <cfset data.EndPoint = FINDNOCASE(',', "#txtRawStateData#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                <cfset data.NewShapeValue = data.Value>

                <cfcatch type="any">
                    <cftry>
                        <cfset data.BeginPoint = FINDNOCASE('SL-', "#data.workingData#", 1)>
                        <cfset data.EndPoint = FINDNOCASE(';', "#data.workingData#", data.BeginPoint)>
                        <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                        <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                        <cfset data.NewShapeValue = data.Value>

                        <cfcatch type="any">
                            <cfset data.NewValue = "ERROR">
                        </cfcatch>
                    </cftry>
                </cfcatch>
            </cftry>

            <!--- Find Width --->
            <cftry>
                <cfset data.BeginPoint =  1>
                <cfset data.EndPoint = FINDNOCASE('x', "#data.NewShapeValue#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                <cfset data.Value = MID(data.NewShapeValue, data.BeginPoint, data.CharCount)>
                <cfset data.width = data.Value>

                <cfcatch type="any">
                    <cfset data.width = "E">
                </cfcatch>
            </cftry>

            <!--- Find Height --->
            <cftry>
                <cfset data.BeginPoint = FINDNOCASE('x', "#data.NewShapeValue#", data.BeginPoint) + 1>
                <cfset data.EndPoint = Len(data.NewShapeValue)>
                <cfset data.CharCount = (data.EndPoint - data.BeginPoint) + 1>
                <cfset data.Value = MID(data.NewShapeValue, data.BeginPoint, data.CharCount)>
                <cfset data.height = data.Value>

                <cfcatch type="any">
                    <cfset data.height = "E">
                </cfcatch> 
            </cftry>
                    
            <cfif isNumeric(data.width) AND isNumeric(data.height)>
                <cfset data.tempShapeSize = data.tempShapeSize & data.width & "x" & data.height>
            <cfelseif isNumeric(data.width)>
                <cfset data.tempShapeSize = data.tempShapeSize & data.width>
            <cfelseif isNumeric(data.height)>
                <cfset data.tempShapeSize = data.tempShapeSize & data.height>
            </cfif>
            <cfset data.NewValue = ReReplace(data.NewValue, '#data.tempShapeSize#', '', "ALL")>

        <!--- Double Oval--->
        <cfelseif arguments.TownmarkShape IS "Double Oval">
            <cftry>
                <cfset data.BeginPoint = FINDNOCASE('DO-', "#data.workingData#", 1)>
                <cfset data.EndPoint = FINDNOCASE(';', "#data.workingData#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                <cfset data.NewShapeValue = data.Value>

                <cfcatch type="any">
                    <cftry>
                        <cfset data.BeginPoint = FINDNOCASE('DO-', "#data.workingData#", 1)>
                        <cfset data.EndPoint = FINDNOCASE(',', "#data.workingData#", data.BeginPoint)>
                        <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                        <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                        <cfset data.NewShapeValue = data.Value>

                        <cfcatch type="any">
                            <cfset data.NewShapeValue = "ERROR">
                        </cfcatch>
                    </cftry>
                </cfcatch>
            </cftry>

            <cfset data.NewValue = Replace(data.NewValue, 'DO-', '', "ALL")>
            <cfset data.NewValue = Replace(data.NewValue, 'DO--', '', "ALL")>

            <!--- Find Width --->
            <cftry>
                <cfset data.BeginPoint =  1>
                <cfset data.EndPoint = FINDNOCASE('x', "#data.NewValue#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                <cfset data.Value = MID(data.NewValue, data.BeginPoint, data.CharCount)>
                <cfset data.width = data.Value>

                <cfcatch type="any">
                    <cfset data.width = "E">
                </cfcatch>
            </cftry>

            <!--- Find Height --->
            <cftry>
                <cfset data.BeginPoint = FINDNOCASE('x', "#data.NewValue#", data.BeginPoint) + 1>
                <cfset data.EndPoint = Len(data.NewValue)>
                <cfset data.CharCount = (data.EndPoint - data.BeginPoint) + 1>
                <cfset data.Value = MID(data.NewValue, data.BeginPoint, data.CharCount)>
                <cfset data.height = data.Value>

                <cfcatch type="any">
                    <cfset data.height = "E">
                </cfcatch> 
            </cftry>

        <!--- Double Circle --->
        <cfelseif arguments.TownmarkShape IS "Double Circle">
            <cftry>
                <cfset data.BeginPoint = FINDNOCASE('DC-', "#data.workingData#", 1)>
                <cfset data.EndPoint = FINDNOCASE(';', "#data.workingData#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                <cfset data.NewShapeValue = data.Value>

                <cfcatch type="any">
                    <!--- do noithing --->
                </cfcatch>
            </cftry>

            <cfset data.NewValue = Replace(data.NewValue, 'DC-', '', "ALL")>
            <cfset data.NewValue = Replace(data.NewValue, 'DC--', '', "ALL")>

            <!--- Find Width --->                
            <cfset data.width = data.NewValue>

            <cfif !isNumeric(data.width)>
                <!--- Data might be seperated by comma instead of semi-colon --->
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('DC-', "#data.workingData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(',', "#data.workingData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                    <cfset data.NewShapeValue = data.Value>

                    <cfcatch type="any">
                        <!--- do noithing --->
                    </cfcatch>
                </cftry>

                <cfset data.NewValue = ReReplace(data.NewValue, 'DC-', '', "ALL")>
                <cfset data.NewValue = ReReplace(data.NewValue, 'DC--', '', "ALL")>

            </cfif>

        <!--- Double Line Circle --->
        <cfelseif arguments.TownmarkShape IS "Double Line Circle">
            <cftry>
                <cfset data.BeginPoint = FINDNOCASE('DLC-', "#data.workingData#", 1)>
                <cfset data.EndPoint = FINDNOCASE(';', "#data.workingData#", data.BeginPoint)>
                <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                <cfset data.NewShapeValue = data.Value>

                <cfcatch type="any">
                    <!--- do noithing --->
                </cfcatch>
            </cftry>

            <cfset data.NewValue = ReReplace(data.NewValue, 'DLC-', '', "ALL")>
            <cfset data.NewValue = ReReplace(data.NewValue, 'DLC--', '', "ALL")>

            <!--- Find Width --->                
            <cfset data.width = data.NewValue>

            <cfif !isNumeric(data.width)>
                <!--- Data might be seperated by comma instead of semi-colon --->
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('DLC-', "#data.workingData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(',', "#data.workingData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(data.workingData, data.BeginPoint, data.CharCount)>
                    <cfset data.NewShapeValue = data.Value>

                    <cfcatch type="any">
                        <!--- do noithing --->
                    </cfcatch>
                </cftry>

                <cfset data.NewValue = ReReplace(data.NewValue, 'DLC-', '', "ALL")>
                <cfset data.NewValue = ReReplace(data.NewValue, 'DLC--', '', "ALL")>
            </cfif>
        </cfif>

        <cfif arguments.UpdateData EQ 1>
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
                SET 	nWidth = #data.width#
                WHERE 	nRawStateDataID = #nRawStateDataID#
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