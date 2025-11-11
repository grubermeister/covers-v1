<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Write To Database --->
	<cffunction name="writeToDatabase" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        <cfargument name="MarkingsHTML" required="true" type="string" default="">
	
        <cftry>
            <cfloop list="#arguments.MarkingsHTML#" delimiters="|" index="adder">
                <cfquery name="dataInsert" datasource="#request.worldcoversDSN#">  
                INSERT INTO tblRawStateData (nStateID, txtRawStateData, txtWorkingData, dtEntered)
                VALUES (#arguments.StateID#, '#adder#', '#adder#', #Now()#)
                </cfquery>
            </cfloop>

            <cfcatch type="Any">
               <cfrethrow>
            </cfcatch>
        </cftry>

		<cfreturn true> 
	</cffunction> 
            
	<!--- Delete State Records ---> 
	<cffunction name="deleteStateData" returntype="boolean" output="no">
		<cfargument name="StateID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblRawStateData
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nStateID = #arguments.StateID#
		</cfquery>

		<cfreturn true>
	</cffunction>
                        
	<!--- Clear Updates --->
	<cffunction name="clearUpdates" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblRawStateData
		SET 	ynEarliestKnownDate = 0,
                ynLatestKnownDate = 0,
				dtUpdated = #Now()#
		WHERE 	nStateID = #arguments.StateID#
		</cfquery>
            
		<cfreturn true>
	</cffunction> 
            
    <!--- Move Remaining Text to Notes ---> 
	<cffunction name="move2Notes" returntype="boolean" output="no"> 
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var qryUpdate = "">
        <cfset var qryUpdateNull = "">
        <cfset var markings = "">
        <cfset var local.newNote = "">

        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>

        <cfloop query="markings">
            <cfif TRIM(txtWorkingData) IS NOT "">
                <cfif txtOther IS "">
                    <cfset local.newNote = txtWorkingData>
                <cfelse>
                    <cfset local.newNote = txtOther & '. ' & txtWorkingData>
                </cfif>
            </cfif>
            
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtOther = '#local.newNote#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
                        
            <cfquery name="qryUpdateNull" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = NULL
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction>
            
    <!--- Set Parent IDs ---> 
	<cffunction name="setParentIDs" returntype="boolean" output="no"> 
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">

        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings"> 
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	nRawStateDataID_parent = #nRawStateDataID#
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction>
            
	<!---clearExtraText --->
	<cffunction name="clearExtraText" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings">
            <cfset local.cleanData = txtWorkingData>
                
            <cfif TRIM(local.cleanData) IS "(">
                <cfset local.cleanData = "">
            <cfelseif TRIM(local.cleanData) IS ")">
                <cfset local.cleanData = "">
            </cfif>

            <cfset local.cleanData = Replace(local.cleanData, '( ', '(', "ALL")> 
            <cfset local.cleanData = Replace(local.cleanData, '(;', '(', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '(,;', '(', "ALL")>
            
            <cfset local.cleanData = Replace(local.cleanData, ' )', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, ',)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, ';,)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, ';)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '; )', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '; ,)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, ';, )', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, ';,,)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '; ,,)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, ';, ,)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '; ,,,)', ')', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '()', '', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '(,)', '', "ALL")>
            <cfset local.cleanData = Replace(local.cleanData, '(, ', '(', "ALL")>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(local.cleanData)#'
            WHERE 	nRawStateDataID = #nRawStateDataID# 
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction> 
            
    <!---clearDoubleParas --->
	<cffunction name="clearDoubleParas" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings">
            <cfset local.cleanData = txtWorkingData>

            <cfset local.cleanData = Replace(local.cleanData, '()', '', "ALL")>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(local.cleanData)#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction> 
                
    <!---removeSemiColons --->
	<cffunction name="removeParaColon" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">

        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings"> 
            <cfset local.cleanData = txtWorkingData>

            <cfset local.cleanData = Replace(local.cleanData, '(,)', '', "ALL")>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(local.cleanData)#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction>
                
    <!---removeSemiColons --->
	<cffunction name="removeSemiColons" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings">
            <cfset local.cleanData = txtWorkingData>

            <cfset local.cleanData = Replace(local.cleanData, '(;', '(', "ALL")>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(local.cleanData)#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>
            
		<cfreturn true> 
	</cffunction>

	<!--- Update Town Postmark --->
	<cffunction name="updateTownPostmark" returntype="boolean" output="no"> 
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
        <cfset var markings = "">
        <cfset var data = structNew()>
            
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.Value = "">
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = "">
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings">
            <cfif TRIM(txtTownPostmark) IS ""> 
                <cftry>
                    <cfset data.BeginPoint = 1>
                    <cfset data.EndPoint = FINDNOCASE('(', "#txtWorkingData#", data.BeginPoint)-1>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
                    <cfset data.Value = MID(txtWorkingData, data.BeginPoint, data.CharCount)>
                        
                    <cfset data.NewValue = ReReplace(txtWorkingData, '#data.Value#', '', "one")>
                        
                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtTownPostmark = '#data.Value#',
                            txtWorkingData = '#data.NewValue#'
                    WHERE 	nRawStateDataID = #nRawStateDataID#
                    </cfquery>

                    <cfcatch type="Any"> 
                        <cfset data.Value = "error">
                        <cfrethrow>
                    </cfcatch>
                </cftry>
            </cfif>
        </cfloop>

		<cfreturn true> 
	</cffunction> 

	<!--- Update Manuscript --->
	<cffunction name="updateManuscript" returntype="boolean" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings">
            <cfif txtWorkingData CONTAINS "Ms;">
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	ynManuscript = 1
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>
            </cfif>
            
            <cfset local.cleanData = txtWorkingData>
                
            <cfset local.cleanData = ReReplace(local.cleanData, 'Ms;', '', "ALL")>
            
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#TRIM(local.cleanData)#'
            WHERE 	nRawStateDataID = #nRawStateDataID#
            </cfquery>
        </cfloop>

		<cfreturn true> 
	</cffunction> 
                
    <!--- Update Values --->
	<cffunction name="updateValues" returntype="struct" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
        <cfset var qry = "">
        <cfset var data = structNew()>
            
        <cfset data.DataReversed = "">
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.Value = "">
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = "">
        
        <cfset var local.cleanData = "">
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>

        <cfloop query="markings">
            <cfif TRIM(txtValue) IS NOT "">
                <cfset data.DataReversed = Trim(Reverse(txtWorkingData))>

                <cftry>
                    <cfset data.BeginPoint = 1>
                    <cfset data.EndPoint = FINDNOCASE(' ', "#data.DataReversed#", data.BeginPoint)-1>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
                    <cfset data.Value = MID(data.DataReversed, data.BeginPoint, data.CharCount)>
                    <cfset data.Value = Reverse(data.Value)>
                        
                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtValue = '#data.Value#'
                    WHERE 	nRawStateDataID = #nRawStateDataID# 
                    </cfquery>

                    <cfcatch type="Any"> 
                        <cfset data.Value = "error">
                    </cfcatch>
                </cftry>

                <cftry>
                    <cfset data.ValueLen = Len(data.Value)> 
                    <cfset data.TrimLen = Len(txtWorkingData) - data.ValueLen>
                    <cfset data.NewValue = Left(txtWorkingData,data.TrimLen)>

                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblRawStateData
                    SET 	txtWorkingData = '#data.NewValue#'
                    WHERE 	nRawStateDataID = #nRawStateDataID# 
                    </cfquery>
                    
                    <cfcatch type="Any"> 
                        <cfset data.Value = "error">
                    </cfcatch>
                </cftry>
                    
            </cfif>
            

        </cfloop> 

		<cfreturn data> 
	</cffunction> 
    
    <!--- Update Colors --->
	<cffunction name="updateColors" returntype="struct" output="no">
        <cfargument name="StateID" required="true" type="numeric" default="0">
        
        <cfset var local.cleanData = "">
        <cfset var data = structNew()>
            
        <cfset data.RawData = "">
        <cfset data.RawDataLower = "">
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.Value = "">
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = ""> 
	
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getList" 
                    StateID         =    "#arguments.StateID#" 
                    returnvariable  =    "markings">
        </cfinvoke>
            
        <cfloop query="markings">
            <cfset data.RawData = txtWorkingData>
            <cfset data.RawDataLower = LCase(txtWorkingData)>
            
            <cftry>
                <cfif data.RawDataLower CONTAINS ";black" OR data.RawDataLower CONTAINS "; black" OR data.RawDataLower CONTAINS "(black)">
                    <cfset data.Value = "Black">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";red" OR data.RawDataLower CONTAINS "; red" OR data.RawDataLower CONTAINS "(red)">
                    <cfset data.Value = "Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";blue" OR data.RawDataLower CONTAINS "; blue" OR data.RawDataLower CONTAINS "(blue)">
                    <cfset data.Value = "Blue">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";brown" OR data.RawDataLower CONTAINS "; brown" OR data.RawDataLower CONTAINS "(brown)">
                    <cfset data.Value = "Brown">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";green" OR data.RawDataLower CONTAINS "; green" OR data.RawDataLower CONTAINS "(green)">
                    <cfset data.Value = "Green">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";purple" OR data.RawDataLower CONTAINS "; purple" OR data.RawDataLower CONTAINS "(purple)">
                    <cfset data.Value = "Purple">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";magenta" OR data.RawDataLower CONTAINS "; magenta" OR data.RawDataLower CONTAINS "(magenta)">
                    <cfset data.Value = "Magenta">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,red" OR data.RawDataLower CONTAINS "; black,red" OR data.RawDataLower CONTAINS ";black, red" OR data.RawDataLower CONTAINS "(black,red)">
                    <cfset data.Value = "Black,Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,blue" OR data.RawDataLower CONTAINS "; black,blue" OR data.RawDataLower CONTAINS "(black,blue)">
                    <cfset data.Value = "Black,Blue">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";brown red" OR data.RawDataLower CONTAINS "; brown red" OR data.RawDataLower CONTAINS "(brown red)">
                    <cfset data.Value = "Brown red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";brown black" OR data.RawDataLower CONTAINS "; brown black" OR data.RawDataLower CONTAINS "(brown black)">
                    <cfset data.Value = "Brown black">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";blue,red" OR data.RawDataLower CONTAINS "; blue,red" OR data.RawDataLower CONTAINS "(blue,red)">
                    <cfset data.Value = "Blue,Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";red,blue" OR data.RawDataLower CONTAINS "; red,blue" OR data.RawDataLower CONTAINS "(red,blue)">
                    <cfset data.Value = "Red,Blue">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";orange,red" OR data.RawDataLower CONTAINS "; orange,red" OR data.RawDataLower CONTAINS "(orange,red)">
                    <cfset data.Value = "Orange,Red">
                </cfif>
                    
                <cfif data.RawDataLower CONTAINS ";black,brown" OR data.RawDataLower CONTAINS "; black,brown" OR data.RawDataLower CONTAINS "(black,brown)">
                    <cfset data.Value = "Black,Brown">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,orange,red" OR data.RawDataLower CONTAINS "; black,orange,red" OR data.RawDataLower CONTAINS "(black,orange,red)">
                    <cfset data.Value = "Black,Orange,Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,blue,red" OR data.RawDataLower CONTAINS "; black,blue,red" OR data.RawDataLower CONTAINS "(black,blue,red)">
                    <cfset data.Value = "Black,Blue,Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,blue,brown" OR data.RawDataLower CONTAINS "; black,blue,brown" OR data.RawDataLower CONTAINS "(black,blue,brown)">
                    <cfset data.Value = "Black,Blue,Brown">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,blue,orange,red" OR data.RawDataLower CONTAINS "; black,blue,orange,red" OR data.RawDataLower CONTAINS "(black,blue,orange,red)">
                    <cfset data.Value = "Black,Blue,Orange,Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,brown,red" OR data.RawDataLower CONTAINS "; black,brown,red" OR data.RawDataLower CONTAINS "(black,brown,red)">
                    <cfset data.Value = "Black,Brown,Red">
                </cfif>

                <cfif data.RawDataLower CONTAINS ";black,blue,brown,red" OR data.RawDataLower CONTAINS "; black,blue,brown,red" OR data.RawDataLower CONTAINS "(black,blue,brown,red)">
                    <cfset data.Value = "Black,Blue,Brown,Red">
                </cfif>

                <cfcatch type="Any"> 
                    <cfset data.Value = "error">
                    <cfrethrow>
                </cfcatch>
            </cftry>

            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkColor = '#data.Value#'
            WHERE 	nRawStateDataID = #nRawStateDataID# 
            </cfquery>

            <cfif 1 EQ 1>
                <cfset local.cleanData = txtWorkingData>
                <cfset local.cleanData = ReReplace(local.cleanData, '#data.Value#', '', "One")>
                    
                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#local.cleanData#'
                WHERE 	nRawStateDataID = #nRawStateDataID# 
                </cfquery>
            </cfif>
        </cfloop>
            
		<cfreturn data> 
	</cffunction> 
                        
	<!--- Parse Value --->
	<cffunction name="parseValue" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="">
		<cfargument name="RawData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        <cfargument name="ClearWorkingData" required="true" type="numeric" default="0">

        <cfset var qry = "">
        <cfset var data = structNew()>
            
        <cfset data.DataReversed = Trim(Reverse(arguments.RawData))>
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.Value = "">
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = "">
            
        <cftry>
            <cfset data.BeginPoint = 1>
            <cfset data.EndPoint = FINDNOCASE(' ', "#data.DataReversed#", data.BeginPoint)-1>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
            <cfset data.Value = MID(data.DataReversed, data.BeginPoint, data.CharCount)>
            <cfset data.Value = Reverse(data.Value)>
            
            <cfcatch type="Any"> 
                <cfset data.Value = "error">
                <cfrethrow>
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtValue = '#data.Value#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
            </cfquery>
        </cfif> 
                
        <cfif arguments.ClearWorkingData EQ 1>
            <cfset data.ValueLen = Len(data.Value)> 
            <cfset data.TrimLen = Len(arguments.RawData) - data.ValueLen>
            <cfset data.NewValue = Left(arguments.RawData,data.TrimLen)>
            
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#data.NewValue#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
            </cfquery>
        </cfif>

		<cfreturn data> 
	</cffunction> 
                
    <!--- Parse Color --->
	<cffunction name="parseColor" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="">
		<cfargument name="RawData" required="true" type="string" default="">
        <cfargument name="UpdateData" required="true" type="numeric" default="0">
        <cfargument name="ClearWorkingData" required="true" type="numeric" default="0">

        <cfset var qry = "">
        <cfset var data = structNew()>
            
        <cfset data.RawData = arguments.RawData>
        <cfset data.RawDataLower = LCase(arguments.RawData)>
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.Value = "">
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.NewValue = ""> 
            
        <cftry>
            <cfif data.RawDataLower CONTAINS ";black" OR data.RawDataLower CONTAINS "; black" OR data.RawDataLower CONTAINS "(black)">
                <cfset data.Value = "Black">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";red" OR data.RawDataLower CONTAINS "; red" OR data.RawDataLower CONTAINS "(red)">
                <cfset data.Value = "Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";blue" OR data.RawDataLower CONTAINS "; blue" OR data.RawDataLower CONTAINS "(blue)">
                <cfset data.Value = "Blue">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";brown" OR data.RawDataLower CONTAINS "; brown" OR data.RawDataLower CONTAINS "(brown)">
                <cfset data.Value = "Brown">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";green" OR data.RawDataLower CONTAINS "; green" OR data.RawDataLower CONTAINS "(green)">
                <cfset data.Value = "Green">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";purple" OR data.RawDataLower CONTAINS "; purple" OR data.RawDataLower CONTAINS "(purple)">
                <cfset data.Value = "Purple">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";magenta" OR data.RawDataLower CONTAINS "; magenta" OR data.RawDataLower CONTAINS "(magenta)">
                <cfset data.Value = "Magenta">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,red" OR data.RawDataLower CONTAINS "; black,red" OR data.RawDataLower CONTAINS ";black, red" OR data.RawDataLower CONTAINS "(black,red)">
                <cfset data.Value = "Black,Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,blue" OR data.RawDataLower CONTAINS "; black,blue" OR data.RawDataLower CONTAINS "(black,blue)">
                <cfset data.Value = "Black,Blue">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";brown red" OR data.RawDataLower CONTAINS "; brown red" OR data.RawDataLower CONTAINS "(brown red)">
                <cfset data.Value = "Brown red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";brown black" OR data.RawDataLower CONTAINS "; brown black" OR data.RawDataLower CONTAINS "(brown black)">
                <cfset data.Value = "Brown black">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";blue,red" OR data.RawDataLower CONTAINS "; blue,red" OR data.RawDataLower CONTAINS "(blue,red)">
                <cfset data.Value = "Blue,Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";red,blue" OR data.RawDataLower CONTAINS "; red,blue" OR data.RawDataLower CONTAINS "(red,blue)">
                <cfset data.Value = "Red,Blue">
            </cfif>
            
            <cfif data.RawDataLower CONTAINS ";orange,red" OR data.RawDataLower CONTAINS "; orange,red" OR data.RawDataLower CONTAINS "(orange,red)">
                <cfset data.Value = "Orange,Red">
            </cfif>
            
            <cfif data.RawDataLower CONTAINS ";black,orange,red" OR data.RawDataLower CONTAINS "; black,orange,red" OR data.RawDataLower CONTAINS "(black,orange,red)">
                <cfset data.Value = "Black,Orange,Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,blue,red" OR data.RawDataLower CONTAINS "; black,blue,red" OR data.RawDataLower CONTAINS "(black,blue,red)">
                <cfset data.Value = "Black,Blue,Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,blue,brown" OR data.RawDataLower CONTAINS "; black,blue,brown" OR data.RawDataLower CONTAINS "(black,blue,brown)">
                <cfset data.Value = "Black,Blue,Brown">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,blue,orange,red" OR data.RawDataLower CONTAINS "; black,blue,orange,red" OR data.RawDataLower CONTAINS "(black,blue,orange,red)">
                <cfset data.Value = "Black,Blue,Orange,Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,brown,red" OR data.RawDataLower CONTAINS "; black,brown,red" OR data.RawDataLower CONTAINS "(black,brown,red)">
                <cfset data.Value = "Black,Brown,Red">
            </cfif>
                
            <cfif data.RawDataLower CONTAINS ";black,blue,brown,red" OR data.RawDataLower CONTAINS "; black,blue,brown,red" OR data.RawDataLower CONTAINS "(black,blue,brown,red)">
                <cfset data.Value = "Black,Blue,Brown,Red">
            </cfif>

            <cfcatch type="Any"> 
                <cfset data.Value = "error">
                <cfrethrow>
            </cfcatch>
        </cftry>
                
        <cfif arguments.UpdateData EQ 1>
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtTownmarkColor = '#data.Value#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
            </cfquery>
        </cfif> 
                
        <cfif arguments.ClearWorkingData EQ 1>
            <cfset data.ValueLen = Len(data.Value)> 
            <cfset data.TrimLen = Len(arguments.RawData) - data.ValueLen>
            <cfset data.NewValue = Left(arguments.RawData,data.TrimLen)>
            
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = '#data.NewValue#'
            WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
            </cfquery>
        </cfif>
            
        <!--- set start end - 8
        <cftry>
            <cfset data.BeginPoint = Len(arguments.RawData) - 8>
            <cfset data.BeginPoint = FINDNOCASE(' ', "#arguments.RawData#", data.BeginPoint)>
            <cfset data.CharCount = (Len(arguments.RawData) - data.BeginPoint) + 1>
            <cfset data.Value = MID(arguments.RawData, data.BeginPoint, data.CharCount)>
            
            <cfcatch type="Any">
                <cfset data.Value = "error">
            </cfcatch>
        </cftry>
         --->
            
		<cfreturn data> 
	</cffunction> 
</cfcomponent> 