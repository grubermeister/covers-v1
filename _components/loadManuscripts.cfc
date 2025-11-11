<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
                
	<!--- Parse Date --->
	<cffunction name="parseData" returntype="struct" output="no">
		<cfargument name="RawStateData" required="true" type="string" default="">

        <cfset var qry = "">
        <cfset var data = structNew()>
            
        <cfset data.DataReversed = Trim(Reverse(arguments.RawStateData))>
        <cfset data.BeginPoint = 0>
        <cfset data.EndPoint = 0>
        <cfset data.CharCount = 0>
        <cfset data.ValueLen = 0>
        <cfset data.TrimLen = 0>
        <cfset data.returnedValue = "">
        <cfset data.returnedYears = "">
        <cfset data.returnedTown = "">
        <cfset data.NewValue = "">
            
        <!--- Get Town ---> 
        <cftry>
            <cfset data.BeginPoint = 1>
            <cfif Left(TRIM(arguments.RawStateData),1) IS "(">
                <cfset data.EndPoint = FINDNOCASE('1', "#arguments.RawStateData#", data.BeginPoint+3)-1>
            <cfelse> 
                <cfset data.EndPoint = FINDNOCASE('1', "#arguments.RawStateData#", data.BeginPoint)-1>
            </cfif>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
            <cfset data.returnedTown = MID(arguments.RawStateData, data.BeginPoint, data.CharCount)>

            <cfcatch type="Any"> 
                <cftry>
                    <cfset data.BeginPoint = 1>
                    <cfset data.EndPoint = FINDNOCASE('-', "#arguments.RawStateData#", data.BeginPoint)-1>
                    <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
                    <cfset data.returnedTown = MID(arguments.RawStateData, data.BeginPoint, data.CharCount)>

                    <cfcatch type="Any"> 
                        <cfset data.returnedTown = "error">
                    </cfcatch>
                </cftry>
            </cfcatch>
        </cftry>
                
        <!--- Get Years ---> 
        <cftry>
            <cfset data.BeginPoint = data.EndPoint + 1>
            <cfset data.EndPoint = FINDNOCASE(' ', "#arguments.RawStateData#", data.BeginPoint)-1>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
            <cfset data.returnedYears = MID(arguments.RawStateData, data.BeginPoint, data.CharCount)>

            <cfcatch type="Any"> 
                <cfset data.returnedYears = "">
            </cfcatch>
        </cftry>

        <!--- Get Value ---> 
        <cftry>
            <cfset data.BeginPoint = 1>
            <cfset data.EndPoint = FINDNOCASE(' ', "#data.DataReversed#", data.BeginPoint)-1>
            <cfset data.CharCount = data.EndPoint - data.BeginPoint + 1>
            <cfset data.returnedValue = MID(data.DataReversed, data.BeginPoint, data.CharCount)>
            <cfset data.returnedValue = Trim(Reverse(data.returnedValue))>

            <cfcatch type="Any"> 
                <cfset data.returnedValue = "error">
            </cfcatch>
        </cftry>
                
		<cfreturn data> 
	</cffunction> 
</cfcomponent> 