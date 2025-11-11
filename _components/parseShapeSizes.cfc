<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <!--- Get Values ---> 
	<cffunction name="getValues" returntype="struct" output="no">
        <cfargument name="ShapeSizeText" required="true" type="string" default="">
        <cfargument name="WorkingData" required="true" type="string" default="">
        
        <cfset var data = structNew()>
        <cfset data.MethodUsed = 0>
        <cfset data.BeginPoint = "">
        <cfset data.EndPoint = "">
        <cfset data.CharCount = "">
        <cfset data.Value = "">
        <cfset data.SizeBeginPoint = "">
        <cfset data.SizeEndPoint = "">
        <cfset data.SizeCharCount = "">
        <cfset data.SizeValue = ""> 
        <cfset data.FindBothSizes = 0>
        <cfset data.Width = "">
        <cfset data.Height = "">
        <cfset data.ShapeSizeText = arguments.ShapeSizeText> 
        <cfset data.NewShapeValue = ""> 
        <cfset data.ShapeMethodUsed = 0>

        <cftry> 
            <cfset data.MethodUsed = 1>
            <cfset data.BeginPoint = FINDNOCASE('#arguments.ShapeSizeText#', "#arguments.workingData#", 0)>
            <cfset data.BeginPoint = data.BeginPoint + Len(data.ShapeSizeText)>
            <cfset data.EndPoint = FINDNOCASE(';', "#arguments.workingData#", 1)>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint>
            <cfset data.Value = MID(arguments.workingData, data.BeginPoint, data.CharCount)>
            <cfset data.NewShapeValue = data.Value>

            <cfcatch type="any">
                <cftry> 
                    <cfset data.MethodUsed = 2>
                    <cfset data.BeginPoint = FINDNOCASE('#arguments.ShapeSizeText#', "#arguments.workingData#", 0)>
                    <cfset data.BeginPoint = data.BeginPoint + Len(data.ShapeSizeText)>
                    <cfset data.EndPoint = FINDNOCASE(',', "#arguments.workingData#", 1)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(arguments.workingData, data.BeginPoint, data.CharCount)>
                    <cfset data.NewShapeValue = data.Value>
                        
                    <cfcatch type="any">
                        <cftry> 
                            <cfset data.MethodUsed = 3>
                            <cfset data.BeginPoint = FINDNOCASE('#arguments.ShapeSizeText#', "#arguments.workingData#", 0)>
                            <cfset data.BeginPoint = data.BeginPoint + Len(data.ShapeSizeText)>
                            <cfset data.EndPoint = FINDNOCASE(')', "#arguments.workingData#", 1)>
                            <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                            <cfset data.Value = MID(arguments.workingData, data.BeginPoint, data.CharCount)>
                            <cfset data.NewShapeValue = data.Value>

                            <cfcatch type="any">
                                <cfset data.NewShapeValue = "ERROR">
                            </cfcatch>
                        </cftry>
                    </cfcatch>
                </cftry>
            </cfcatch>
        </cftry>
                                
        <!--- Clearup NewShapeValue  --->
        <cfif data.NewShapeValue IS NOT "ERROR">
            <cfset data.NewShapeValue = Replace(data.NewShapeValue, ',', '', "ALL")>
            <cfset data.NewShapeValue = Replace(data.NewShapeValue, ';', '', "ALL")>
            <cfset data.NewShapeValue = Replace(data.NewShapeValue, ')', '', "ALL")>
            <cfset data.NewShapeValue = Replace(data.NewShapeValue, '(', '', "ALL")>
        </cfif>
                                
                
        <!--- IF NewShapeValue is numeric then no need finding height --->
        <cfif isNumeric(data.NewShapeValue)>
            <cfset data.ShapeMethodUsed = 1>
            <cfset data.width = data.NewShapeValue>
            <cfset data.height = ""> 
        <cfelse>
            <!--- Find Width --->
            <cftry>
                <cfset data.ShapeMethodUsed = 2>
                <cfset data.SizeBeginPoint = 1>
                <cfset data.SizeEndPoint = FINDNOCASE('x', "#data.NewShapeValue#", data.SizeBeginPoint)>
                <cfset data.SizeCharCount = data.SizeEndPoint - data.SizeBeginPoint>
                <cfset data.SizeValue = MID(data.NewShapeValue, data.SizeBeginPoint, data.SizeCharCount)>
                <cfset data.width = data.SizeValue>

                <cfcatch type="any">
                    <cfset data.width = "E">
                </cfcatch>
            </cftry>
                    
            <cfif isNumeric(TRIM(data.width))>
                <cfset data.NewShapeValue = Replace(data.NewShapeValue, '#data.SizeValue#', '', "ALL")>
                <cfset data.NewShapeValue = Replace(data.NewShapeValue, 'x', '', "ALL")>
            </cfif>
            
            <!--- Find Height --->
            <cftry>
                <cfset data.ShapeMethodUsed = 2>
                <cfset data.SizeBeginPoint = FINDNOCASE('x', "#data.NewShapeValue#", data.SizeBeginPoint) + 1>
                <cfset data.SizeEndPoint = Len(data.NewShapeValue)>
                <cfset data.SizeCharCount = (data.SizeEndPoint - data.SizeBeginPoint) + 1>
                <cfset data.SizeValue = MID(data.NewShapeValue, data.SizeBeginPoint, data.SizeCharCount)>
                <cfset data.height = data.SizeValue>

                <cfcatch type="any">
                    <cfset data.height = "E">
                </cfcatch> 
            </cftry>
        </cfif>
        
        <cfif isNumeric(data.width) AND isNumeric(data.height)>
            <cfset data.ShapeSizeText = arguments.ShapeSizeText & data.width & "x" & data.height>
        <cfelseif isNumeric(data.height)>
            <cfset data.ShapeSizeText = arguments.ShapeSizeText & data.height>
        <cfelseif isNumeric(data.width)>
            <cfset data.ShapeSizeText = arguments.ShapeSizeText & data.width>

        </cfif> 

        <cfset data.NewValue = Replace(arguments.workingData, '#data.ShapeSizeText#', '', "ALL")>
                            
		<cfreturn data> 
	</cffunction>
            
    <!--- Get Values ---> 
	<cffunction name="getValuesFromX" returntype="struct" output="no">
        <cfargument name="WorkingData" required="true" type="string" default="">
        
        <cfset var data = structNew()>
        <cfset data.SizeBeginPoint = "">
        <cfset data.SizeEndPoint = "">
        <cfset data.SizeCharCount = "">
        <cfset data.SizeValue = "">
        <cfset data.Width = "">
        <cfset data.Height = "">
        <cfset data.NewShapeValue = "">
            
        <cfset data.NewShapeValue = arguments.WorkingData>
        <cfset data.NewShapeValue = Replace(data.NewShapeValue, '(', '', "ALL")>
        <cfset data.NewShapeValue = Replace(data.NewShapeValue, ')', '', "ALL")>
            
        <cfif FINDNOCASE('x', "#data.NewShapeValue#", 1) EQ 0> 
            <!--- if one value: set to width and SL --->
            <cftry>
                <cfset data.NewShapeValue = Replace(data.NewShapeValue, '(', '', "ALL")>
                <cfset data.NewShapeValue = TRIM(Replace(data.NewShapeValue, ')', '', "ALL"))>

                <cfif isNumeric(data.NewShapeValue)>
                    <cfset data.width = data.NewShapeValue>
                </cfif>
                    
                <cfcatch type="any">
                    <cfset data.width = "No">
                    <cfset data.height = "No">
                </cfcatch>
            </cftry>
        <cfelse> 

            <!--- Find Width --->
            <cftry>
                <cfset data.SizeBeginPoint = 1>
                <cfset data.SizeEndPoint = FINDNOCASE('x', "#data.NewShapeValue#", data.SizeBeginPoint)>
                <cfset data.SizeCharCount = data.SizeEndPoint - data.SizeBeginPoint>
                <cfset data.SizeValue = MID(data.NewShapeValue, data.SizeBeginPoint, data.SizeCharCount)>
                <cfset data.width = data.SizeValue>

                <cfcatch type="any">
                    <cfset data.width = "E">
                </cfcatch>
            </cftry>

            <cfif isNumeric(TRIM(data.width))>
                <cfset data.NewShapeValue = Replace(data.NewShapeValue, '#data.SizeValue#', '', "ALL")>
                <cfset data.NewShapeValue = Replace(data.NewShapeValue, 'x', '', "ALL")>
            </cfif>

            <!--- Find Height --->
            <cftry>
                <cfset data.SizeBeginPoint = FINDNOCASE('x', "#data.NewShapeValue#", data.SizeBeginPoint) + 1>
                <cfset data.SizeEndPoint = Len(data.NewShapeValue)>
                <cfset data.SizeCharCount = (data.SizeEndPoint - data.SizeBeginPoint) + 1>
                <cfset data.SizeValue = MID(data.NewShapeValue, data.SizeBeginPoint, data.SizeCharCount)>
                <cfset data.height = data.SizeValue>

                <cfcatch type="any">
                    <cfset data.height = "E">
                </cfcatch> 
            </cftry>
        </cfif>

		<cfreturn data> 
	</cffunction>
</cfcomponent> 