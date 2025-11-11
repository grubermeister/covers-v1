<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>

    <!---
    Moved to parseShape.cfc 
    --->
        
    <!--- Get Values --->
	<cffunction name="getValues" returntype="struct" output="no">
        <cfargument name="ShapeSizeText" required="true" type="string" default="">
        <cfargument name="WorkingData" required="true" type="string" default="">
        
        <cfset var data = structNew()>
        <cfset data.BeginPoint = "">
        <cfset data.EndPoint = "">
        <cfset data.CharCount = "">
        <cfset data.Value = "">
        <cfset data.NewShapeValue = ""> 

        <cftry> 
            <cfset data.BeginPoint = FINDNOCASE('#arguments.ShapeSizeText#', "#arguments.workingData#", 1)>
            <cfset data.EndPoint = FINDNOCASE(',', "#arguments.workingData#", data.BeginPoint)>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint>
            <cfset data.Value = MID(arguments.workingData, data.BeginPoint, data.CharCount)>
            <cfset data.NewShapeValue = data.tempValue>

            <cfcatch type="any">
                <cftry>
                    <cfset data.BeginPoint = FINDNOCASE('#arguments.ShapeSizeText#', "#arguments.workingData#", 1)>
                    <cfset data.EndPoint = FINDNOCASE(';', "#arguments.workingData#", data.BeginPoint)>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                    <cfset data.Value = MID(arguments.workingData, data.BeginPoint, data.CharCount)>
                    <cfset data.NewShapeValue = data.Value>

                    <cfcatch type="any">
                        <cftry>
                            <cfset data.BeginPoint = FINDNOCASE('#arguments.ShapeSizeText#', "#arguments.workingData#", 1)>
                            <cfset data.EndPoint = FINDNOCASE(')', "#arguments.workingData#", data.BeginPoint)>
                            <cfset data.CharCount = data.EndPoint - data.BeginPoint>
                            <cfset data.Value = MID(arguments.workingData, data.BeginPoint, data.CharCount)>
                            <cfset data.NewShapeValue = data.Value>

                            <cfcatch type="any">
                                <cfrethrow>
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
                                
        <!--- Find Width --->
        <cftry>
            <cfset data.BeginPoint = Len(arguments.ShapeSizeText) + 1>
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
                            
		<cfreturn data> 
	</cffunction> 
</cfcomponent>