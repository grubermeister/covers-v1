<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Create Search Session ---> 
	<cffunction name="createSearchSession" returntype="boolean" output="no">
		<cflock name="stamp-search" type="exclusive" timeout="20">
			<cfscript>
			session.search = structNew();
			session.search.stateID = 205521;
            session.search.town = "";
			session.search.beginYear = "1700";
            session.search.endYear = "1870";
            session.search.type = "all";
            session.search.color = "all";
			session.search.resultIDs = "";
            session.search.includeManuscripts = 1;
            session.search.imagesOnly = 0;
            session.search.Loaded = 1;
            session.search.withoutYear = 1;
            session.search.subsearchValue = "";
			</cfscript>
		</cflock> 

		<cfreturn true>
	</cffunction>
	
	<!--- Clear Search Session --->
	<cffunction name="clearSearchSession" returntype="boolean" output="no">
		<cflock name="stamp-search" type="exclusive" timeout="20">
			<cfscript>
			session.search.stateID = 205521;
            session.search.town = "";
			session.search.beginYear = "1700";
            session.search.endYear = "1870";
            session.search.type = "all";
            session.search.color = "all";
			session.search.resultIDs = "";
            session.search.includeManuscripts = 1;
            session.search.imagesOnly = 0;
            session.search.Loaded = 1;
            session.search.withoutYear = 1;
            session.search.subsearchValue = "";
			</cfscript>
		</cflock> 

		<cfreturn true>
	</cffunction> 
        
	<!--- Update Search Session --->
	<cffunction name="updateSearchSession" returntype="boolean" output="no">
        
        <cfif IsDefined("arguments.stateID")>
            <cfset session.search.stateID = arguments.stateID>
        </cfif>

        <cfif IsDefined("arguments.town")>
            <cfset session.search.town = arguments.town>
        </cfif>

        <cfif IsDefined("arguments.beginYear")>
            <cfset session.search.beginYear = arguments.beginYear>
        </cfif>

        <cfif IsDefined("arguments.endYear")>
            <cfset session.search.endYear = arguments.endYear>
        </cfif>

        <cfif IsDefined("arguments.type")>
            <cfset session.search.type = arguments.type>
        </cfif>

        <cfif IsDefined("arguments.color")>
            <cfset session.search.color = arguments.color>
        </cfif>
            
        <cfif IsDefined("arguments.includeManuscripts")>
            <cfset session.search.includeManuscripts = arguments.includeManuscripts>
        </cfif>
            
        <cfif IsDefined("arguments.imagesOnly")>
            <cfset session.search.imagesOnly = arguments.imagesOnly>
        </cfif>
        <cfset session.search.subsearchValue = ''> 
        <cfif IsDefined("arguments.subsearchValue")>
            <cfset session.search.subsearchValue = arguments.subsearchValue>
        </cfif>

        <!--- <cfset session.search.withoutYear = 1>  --->
        <!--- <cfdump var="#arguments.WITHOUTYEAR#" abort="true"> --->
        <cfif IsDefined('arguments.WITHOUTYEAR') and arguments.WITHOUTYEAR EQ 1>
            <cfset session.search.withoutYear = 1>
        <cfelse>
            <cfset session.search.withoutYear = 0>
        </cfif> 
        
        <cfset session.search.resultIDs = "1">
		
		<cfreturn true>
	</cffunction>
            
	<!--- Get Pagination IDs --->
	<cffunction name="getPaginationIDs" returntype="struct" output="no">
        <cfargument name="currentID" required="true" type="numeric" default="0">
        <cfargument name="ResultIDsList" required="true" type="string" default="">
    
        <cfset var data = structNew()>
        <cfset data.currentID = arguments.currentID>
        <cfset data.currentPosition = 0>
        <cfset data.nextPostion = 0>
        <cfset data.previousID = 0>
        <cfset data.prevPostion = 0>
        <cfset data.nextID = 0>
        <cfset data.totalIDs = 0>
        <cfset data.totalIDs = ListLen(arguments.ResultIDsList)>
        
        <cfset data.currentPosition = ListFind(arguments.ResultIDsList,data.currentID)> 

        <!--- Get Next ID --->
        <cfset data.nextPostion = data.currentPosition + 1>

        <cfif data.nextPostion GT data.totalIDs>
            <cfset data.nextID =  0>
        <cfelse>
            <cfset data.nextID =  ListGetAt(arguments.ResultIDsList, data.nextPostion)>
        </cfif>
            
        <!--- Get Previous ID --->
        <cfset data.prevPostion = data.currentPosition - 1>

        <cfif data.prevPostion LTE 0>
            <cfset data.previousID =  0>
        <cfelse>
            <cfset data.previousID =  ListGetAt(arguments.ResultIDsList, data.prevPostion)>    
        </cfif>

		<cfreturn data>
	</cffunction> 
</cfcomponent> 