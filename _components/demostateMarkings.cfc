<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
    <cffunction name="setSessionSubsearchValue" access="remote" returntype="string">
        <cfset session.search.subsearchValue = subsearchValue>
        
        <cfdump var="#subsearchValue#" abort="true">
        <cfreturn true>
    </cffunction>
    
    <cffunction name="setSessionSortingValue" access="remote" returntype="string">
        <cfset session.search.columnName = setcolumnName>
        <cfset session.search.columnDirection = setcolumnDirection>
       
            <cfdump var="#setcolumnName#" abort="true">
        <cfreturn true>
    </cffunction>  
    
    
	<!--- Get Cached Search --->
	<cffunction name="getCachedSearch" returntype="query" output="no">
	
        <cfargument name="StateID" required="false" type="numeric" default="50">
        <cfargument name="Town" required="false" type="string" default="">
        <cfargument name="BeginYear" required="false" type="numeric" default="1700">
        <cfargument name="EndYear" required="false" type="numeric" default="1870">
        <cfargument name="Type" required="false" type="string" default="0">
        <cfargument name="Color" required="false" type="string" default="all">
        <cfargument name="WithoutYear" required="false" type="numeric" default="1">


            <cfif NOT StructKeyExists(session.search, 'columnDirection')>
                
                <cfset session.search.columnDirection = ''>
            </cfif>
            <cfif NOT StructKeyExists(session.search, 'columnName')>
                
                <cfset session.search.columnName = ''>
            </cfif>
         
        <cfset var qrySearchCached = "">
         <!---
        <cfquery name="qrySearchCached" datasource="#request.worldcoversDSN#" cachedwithin="#CreateTimeSpan(1,0,0,0)#">
        --->
        <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
            <!--- <cfquery name="qrySearchCached" datasource="#request.worldcoversDSN#" >
                SELECT TOP 10 * from tblTownmarkImages  ORDER BY nRawStateDataID DESC
            </cfquery>--->
            <!--- <cfdump var="#session.search#" abort="true"> --->
         </cfif> 
            <cftry>
            
        <cfquery name="qrySearchCached" datasource="#request.worldcoversDSN#" > 
            SELECT		d.txtPostmark, d.txtDatesSeen, d.txtSizes, d.txtRatesText, d.txtColors, 
                        d.nRawStateDataID, d.nRawStateDataID_parent, d.txtRawStateData,  
                        d.txtTownPostmark, d.txtTown, d.txtTerritory, d.nStateID, 
                        d.txtEarliestUseMonth, d.nEarliestUseDay, d.txtEarliestUseYear, d.nEarliestUseYear,
                        d.txtLatestUseMonth, d.nLatestUseDay, d.txtLatestUseYear, d.nLatestUseYear,
                        d.txtEarliestUseYear, d.txtLatestUseYear, nHeight, nWidth, 
                        d.txtTownmarkColor, d.txtTownmarkShape, d.txtDefaultImage, d.nImageCount, 
                        d.txtValue, d.ynManuscriptTownmarks, d.ynManuscript, 
                        d.txtReasonForReview, d.txtMarkedBy, d.dtMarkedForReview, d.approve_status,d.txtTownmarkRateValue,d.txtRates,d.request_status,
                        s.txtState, s.txtImageDirectory
            FROM        tblRawStateData d, tblStates s
            WHERE		d.nStateID = s.nStateID 
            AND         d.ynDeleted = 0
            AND (
                (d.request_status = 'External Record Update' AND d.approve_status = 'Pending' and d.ynDeleted = 0)
                OR d.approve_status = 'Approved'
            )

            <cfif (session.search.stateID NEQ 0) AND (session.search.stateID NEQ '')>
                <cfif (isArray(session.search.stateID) AND ArrayContains(session.search.stateID, "205521")) OR session.search.stateID EQ "205521">
                    AND 1 = 0 
                <cfelse>
                    <cfif isArray(session.search.stateID)>
                        AND d.nStateID IN (#ListChangeDelims(EncodeForSQL(session.search.stateID), ',')#)
                    <cfelse>
                        AND d.nStateID IN (#session.search.stateID#)
                    </cfif>
                </cfif>
            </cfif>         

            <cfif session.search.imagesOnly EQ 1>
                AND         d.txtDefaultImage <> ''
            </cfif>
            <cfif session.search.includeManuscripts EQ 0>
                AND         d.ynManuscriptTownmarks = 0
                AND         d.ynManuscript = 0
            </cfif> 
            <cfif TRIM(session.search.town) IS NOT "">
                AND     (d.txtTownPostmark LIKE '%#TRIM(session.search.town)#%'
                        OR d.txtPostmark LIKE '%#TRIM(session.search.town)#%'
                        OR d.txtTown LIKE '%#TRIM(session.search.town)#%'
                        )
            </cfif>
            <cfif TRIM(session.search.type) IS NOT "all">
                AND     d.txtTownmarkShape LIKE '%#TRIM(session.search.type)#%'
            </cfif> 
        
            <cfif session.search.withoutYear EQ 0 >
                AND     (d.nEarliestUseYear BETWEEN #session.search.beginYear# AND #session.search.endYear#
                        OR d.nLatestUseYear BETWEEN #session.search.beginYear# AND #session.search.endYear#)
            </cfif>
                
            <cfif TRIM(session.search.color) IS NOT "all">
                AND         (d.txtColors LIKE '%#TRIM(session.search.color)#%'
                            OR d.txtTownmarkColor LIKE '%#TRIM(session.search.color)#%')
            </cfif>
            
            <cfif TRIM(session.search.subsearchValue) NEQ ''>
                    AND (
                        (d.txtColors LIKE '%#TRIM(session.search.color)#%'
                        OR d.txtTownmarkColor LIKE '%#TRIM(session.search.color)#%'
                        OR d.txtTownPostmark LIKE '%#TRIM(session.search.subsearchValue)#%'
                        OR s.txtState LIKE '%#TRIM(session.search.subsearchValue)#%'
                        OR d.txtTown LIKE '%#TRIM(session.search.subsearchValue)#%'                    
                        OR d.txtEarliestUseYear LIKE '%#TRIM(session.search.subsearchValue)#%'
                        OR d.nLatestUseDay LIKE '%#TRIM(session.search.subsearchValue)#%'
                        OR d.nHeight LIKE '%#TRIM(session.search.subsearchValue)#%')
                    )
            </cfif>

            <cfif TRIM(session.search.columnDirection) NEQ '' >
                <cfif  TRIM(session.search.columnDirection) EQ 'desc'>
                    ORDER BY
                    <cfif session.search.columnName EQ 'Town'> d.txtTown DESC  </cfif>
                    <cfif session.search.columnName EQ 'NEARLIESTUSEYEAR'> d.NEARLIESTUSEYEAR DESC  </cfif>
                    <cfif session.search.columnName EQ 'Colors'> d.txtColors DESC </cfif>
                    <cfif session.search.columnName EQ 'Size'> d.txtSizes DESC </cfif>
                    <cfif session.search.columnName EQ 'State'> s.txtState DESC </cfif>
                    <cfif session.search.columnName EQ 'Postmark'> d.txtTownPostmark DESC </cfif>
                    <cfif session.search.columnName EQ 'Territory'> d.txtTerritory DESC </cfif>
                    <cfif session.search.columnName EQ 'Shape'> d.txtTownmarkShape DESC </cfif>
                    <cfif session.search.columnName EQ 'Rate Text'> d.txtRates DESC </cfif>
                    <cfif session.search.columnName EQ 'Rate Value'> d.txtValue DESC </cfif>
                    <cfif session.search.columnName EQ 'Raw Data'> d.txtRawStateData DESC </cfif>
                    <cfif session.search.columnName EQ 'Date Seen'> d.txtDatesSeen DESC </cfif>
                <cfelseif TRIM(session.search.columnDirection) EQ 'asc'>
                    ORDER BY
                    <cfif session.search.columnName EQ 'Town'> d.txtTown ASC </cfif>
                    <cfif session.search.columnName EQ 'NEARLIESTUSEYEAR'> d.NEARLIESTUSEYEAR ASC </cfif>
                    <cfif session.search.columnName EQ 'Colors'> d.txtColors ASC </cfif>
                    <cfif session.search.columnName EQ 'Size'> d.txtSizes ASC </cfif>
                    <cfif session.search.columnName EQ 'State'> s.txtState ASC </cfif>
                    <cfif session.search.columnName EQ 'Postmark'> d.txtTownPostmark ASC </cfif>
                    <cfif session.search.columnName EQ 'Territory'> d.txtTerritory ASC </cfif>
                    <cfif session.search.columnName EQ 'Shape'> d.txtTownmarkShape ASC </cfif>
                    <cfif session.search.columnName EQ 'Rate Text'> d.txtRates ASC </cfif>
                    <cfif session.search.columnName EQ 'Rate Value'> d.txtValue ASC </cfif>
                    <cfif session.search.columnName EQ 'Raw Data'> d.txtRawStateData ASC </cfif>
                    <cfif session.search.columnName EQ 'Date Seen'> d.txtDatesSeen ASC </cfif>
                </cfif> 
            <cfelse>
                ORDER BY d.txtTownPostmark ASC
            </cfif> 
            
    </cfquery>
    <cfcatch>
        <cfdump var="#cfcatch#" abort="true">
    </cfcatch>
    </cftry>
           <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>
             <cfdump var="#qrySearchCached#" abort="true">
         </cfif>  --->
        <!--- -- ORDER BY d.nRawStateDataID, d.nRawStateDataID_parent DESC --->
        <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196' >
            <cfdump var="#qrySearchCached#" abort="true">
        </cfif> --->

<!--- <cfset recordCount = qrySearchCached.recordCount> --->
<!--- <cfdump var="#recordCount#" abort="true"> --->

        <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
           
            <cfdump var="#qrySearchCached#" abort="true">
        </cfif>  --->
        <cfset session.search.resultIDs = ValueList(qrySearchCached.nRawStateDataID)>
          <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>
             <cfdump var="#qrySearchCached#" abort="true">
         </cfif>  --->
		<cfreturn qrySearchCached>
	</cffunction> 
        
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfargument name="StateID" required="false" type="numeric" default="0">

        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nRawStateDataID) AS totalMarkings
        FROM    tblRawStateData
		WHERE 	ynDeleted = 0
        <cfif arguments.StateID NEQ 0>
        AND		nStateID = #arguments.StateID#
		</cfif>
		</cfquery>

		<cfreturn qry.totalMarkings> 
	</cffunction>
            
	<!--- Get Count Without Town --->
	<cffunction name="getCountWithoutTown" returntype="numeric" output="no">
        <cfargument name="StateID" required="false" type="numeric" default="0">

        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nRawStateDataID) AS totalMarkings
        FROM    tblRawStateData
		WHERE 	ynDeleted = 0
        <cfif arguments.StateID NEQ 0>
        AND		nStateID = #arguments.StateID#
		</cfif>
        AND     (txtTown = '' OR txtTown IS NULL)
		</cfquery>

		<cfreturn qry.totalMarkings> 
	</cffunction>
            
	<!--- Get Count Without Images --->
	<cffunction name="getCountWithoutImage" returntype="numeric" output="no">
        <cfargument name="StateID" required="false" type="numeric" default="0">

        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nRawStateDataID) AS totalMarkings
        FROM    tblRawStateData
		WHERE 	ynDeleted = 0
        <cfif arguments.StateID NEQ 0>
        AND		nStateID = #arguments.StateID#
		</cfif>
        AND     (txtDefaultImage = '' OR txtDefaultImage IS NULL)
		</cfquery>

		<cfreturn qry.totalMarkings> 
	</cffunction>
            
	<!--- Get Count Without Dates --->
	<cffunction name="getCountWithoutDates" returntype="numeric" output="no">
        <cfargument name="StateID" required="false" type="numeric" default="0">

        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nRawStateDataID) AS totalMarkings
        FROM    tblRawStateData
		WHERE 	ynDeleted = 0
        <cfif arguments.StateID NEQ 0>
        AND		nStateID = #arguments.StateID#
		</cfif>
        AND     (nLatestUseYear IS NULL AND nEarliestUseYear IS NULL)
		</cfquery>

		<cfreturn qry.totalMarkings>  
	</cffunction>
            
	<!--- Get Previous Next Info for Detail Page --->
	<cffunction name="getPrevNext" returntype="struct" output="no">
        <cfargument name="CurrentID" required="true" type="numeric" default="0">
        <cfargument name="StateID" required="true" type="numeric" default="#session.admin.currentStateID#">

        <cfset var qry = "">  
        <cfset var nextInfo = "">
        <cfset var prevInfo = "">
        <cfset var data = structNew()>

        <cfset data.IDlist = "">
        <cfset data.IDCount = 0>
        <cfset data.CurrentPosition = 0>
        <cfset data.NextPosition = 0>
        <cfset data.NextID = 0>
        <cfset data.NextRawData = "">
        <cfset data.PrevPosition = 0>
        <cfset data.PrevID = 0>
        <cfset data.PrevRawData = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nRawStateDataID
        FROM        tblRawStateData
        WHERE		ynDeleted = 0
        AND			nStateID = #arguments.StateID#
        ORDER BY    nRawStateDataID, nRawStateDataID_parent
        </cfquery>

        <cfset data.IDlist = ValueList(qry.nRawStateDataID)>
        <cfset data.IDCount = ListLen(data.IDlist)>
            
        <!--- find current ID --->
        <cfset data.CurrentPosition = ListFind(data.IDlist, arguments.CurrentID)>
            
        <!--- Get Next --->
        <!--- If last, no next --->
        <cfif data.CurrentPosition NEQ data.IDCount>
            <cfset data.NextPosition = data.CurrentPosition + 1>
            <cfset data.NextID = ListGetAt(data.IDlist, data.NextPosition)>
                
            <cfinvoke component         =    "_components.stateMarkings" 
                      method            =    "getList" 
                      ActiveOnly        =    "0" 
                      RawStateDataID    =    "#data.NextID#" 
                      returnvariable    =    "nextInfo">
            </cfinvoke>
            <cfset data.NextRawData = nextInfo.txtRawStateData>
        </cfif>
                
        <!--- Get Previous --->
        <!--- If last, no next --->
        <cfif data.CurrentPosition NEQ 1>
            <cfset data.PrevPosition = data.CurrentPosition - 1>
            <!--- Added condition (Naveed) --->
            <cfif data.PrevPosition GT 0>
            <cfset data.PrevID = ListGetAt(data.IDlist, data.PrevPosition)>
                
            <cfinvoke component         =    "_components.stateMarkings" 
                      method            =    "getList" 
                      ActiveOnly        =    "0" 
                      RawStateDataID    =    "#data.PrevID#" 
                      returnvariable    =    "prevInfo">
            </cfinvoke>
            <cfset data.PrevRawData = prevInfo.txtRawStateData>
         </cfif>

        </cfif>

		<cfreturn data> 
	</cffunction>
            
	<!--- Get Cached List ---> 
	<cffunction name="getCachedList" returntype="query" output="no">
        <cfargument name="ClearCache" required="false" type="numeric" default="0">
        
        <cfset var qryMarkingsCached = "">
        <cfset var local.CachedWithin = CreateTimeSpan(7,0,0,0)>

        <cfif arguments.ClearCache EQ 1>
            <cfset local.CachedWithin = CreateTimeSpan(0,0,0,-1)>
        </cfif>

        <cfquery name="qryMarkingsCached" datasource="#request.worldcoversDSN#" cachedwithin="#local.CachedWithin#"> 
        SELECT		d.txtPostmark, d.txtDatesSeen, d.txtSizes, d.txtRatesText, d.txtColors, 
                    d.nRawStateDataID, d.nRawStateDataID_parent, d.txtRawStateData,  
                    d.txtTownPostmark, d.txtTown, d.txtTerritory, d.nStateID, 
                    d.txtEarliestUseMonth, d.nEarliestUseDay, d.txtEarliestUseYear, d.nEarliestUseYear,
                    d.txtLatestUseMonth, d.nLatestUseDay, d.txtLatestUseYear, d.nLatestUseYear,
                    d.txtEarliestUseYear, d.txtLatestUseYear, nHeight, nWidth, 
                    d.txtTownmarkColor, d.txtTownmarkShape, d.txtDefaultImage, d.nImageCount, 
                    d.txtValue, d.ynManuscriptTownmarks, d.ynManuscript, 
                    d.txtReasonForReview, d.txtMarkedBy, d.dtMarkedForReview,
                    s.txtState, s.txtImageDirectory
        FROM        tblRawStateData d, tblStates s
        WHERE		d.nStateID = s.nStateID 
        AND         d.ynDeleted = 0
		ORDER BY	d.nRawStateDataID, d.nRawStateDataID_parent 
        </cfquery>
            
        <cfif qryMarkingsCached.getMetaData().getExtendedMetaData().cached IS False>
            <cfset application.LastCached.Markings = Now()>
        </cfif> 
        <!--- qryMarkingsCached.getMetaData().getExtendedMetaData().ExecutionTime --->

		<cfreturn qryMarkingsCached>
	</cffunction> 
	
	
  

	<!--- Get List Search Form --->
	<cffunction name="getListSearch" returntype="query" output="no">
        <cfargument name="StateID" required="false" type="numeric" default="0">

        <cfset var qry = ""> 

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		d.nRawStateDataID, d.nRawStateDataID_parent, d.txtRawStateData, 
                    d.txtTownPostmark, d.txtTown, d.txtTerritory, d.nStateID, 
                    d.txtDatesSeen, d.txtEarliestUseYear, d.txtLatestUseYear,
                    d.txtSizes, d.txtColors, d.txtTownmarkShape, d.txtDefaultImage, 
                    d.ynForReview, d.txtReasonForReview, d.txtMarkedBy, d.dtMarkedForReview,
                    d.nImageCount,
                    s.txtState
        FROM        tblRawStateData d, tblStates s
        WHERE		d.nStateID = s.nStateID 
        AND         d.ynDeleted = 0
        AND         d.nStateID <> 1 
        <cfif arguments.StateID NEQ 0>
        AND			nStateID = #arguments.StateID#
		</cfif>
		ORDER BY	d.nRawStateDataID, d.nRawStateDataID_parent
        </cfquery>

		<cfreturn qry>
	</cffunction> 
            
	<!--- Get List ---> 
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="StateID" required="false" type="numeric" default="0">
        <cfargument name="Town" required="false" type="string" default="">
        <cfargument name="MaxRows" required="false" type="numeric" default="100000">
        <cfargument name="RawStateDataID" required="false" type="any" default="0">
        <cfargument name="RawStateDataID_parent" required="false" type="numeric" default="0">
        <cfargument name="Shape" required="false" type="string" default="">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">
        <cfargument name="IncludeManuscripts" required="false" type="numeric" default="2">
        <cfargument name="WithImage" required="false" type="numeric" default="2">
        
        <cfset var qry = ""> 
        <!--- <cfquery name="qrySearchCached" datasource="#request.worldcoversDSN#"> 
            SELECT      *
            FROM        tblRawStateData
            where nRawStateDataID = '10363'
        </cfquery>  --->
        <!--- <cfquery name="qrySearchCachedd" datasource="#request.worldcoversDSN#"> 
            SELECT      *
            FROM        tblStates
        </cfquery>  --->

        <!--- <cfdump var="#qrySearchCached#" > --->
        <!--- <cfdump var="#qrySearchCached#" abort="true"> --->

            <!--- <cfdump var="#session.admin#" abort="true"> --->
                <cfset tableName = 'tblRawStateData'>
                   
                <cfquery name="mainTable" datasource="#request.worldcoversDSN#" >
                    SELECT * FROM tblRawStateData WHERE nRawStateDataID = '#arguments.RawStateDataID#'
                </cfquery>

                <cfif mainTable.approve_status EQ 'Pending' >
                    <cfquery name="tempTable" datasource="#request.worldcoversDSN#" result="temp_res" >
                        SELECT * FROM tblRawStateData_pendingUpdate WHERE nRawStateDataID = #mainTable.nRawStateDataID# and ynDeleted = 0
                    </cfquery>
                    
                    <cfif temp_res.RECORDCOUNT EQ 1 >
                        <cfset tableName = 'tblRawStateData_pendingUpdate'>
                    <cfelse>
                        <cfset tableName = 'tblRawStateData'>
                    </cfif>
                    
                </cfif>
                
                
                
                <cfquery name="qry" datasource="#request.worldcoversDSN#" maxrows="#arguments.MaxRows#">
                    SELECT		r.nRawStateDataID, r.nRawStateDataID_parent, r.nGroupOrder, r.nStateID, r.txtRawStateData, r.txtWorkingData, r.txtPostmark,  
                                r.txtColors, r.txtSizes, r.txtRates, r.txtTown, r.txtTownPostmark, r.txtDatesSeen, r.txtTownmarkColor, r.txtOther, r.txtValue, 
                                r.ynManuscript, r.ynBackstamp, r.ynEarliestKnownDate, r.ynLatestKnownDate, r.txtPDFPage, r.txtRatesText, 
                                r.txtTerritory, r.txtTownmarkShape, r.txtTownmarkLettering, r.txtTownmarkDateFormat,  
                                r.txtTownmarkFraming, r.txtTownmarkRateLocation, r.txtTownmarkRateText, r.txtTownmarkRateValue, 
                                r.nEarliestUseDay, r.txtEarliestUseMonth, r.txtEarliestUseYear, r.nLatestUseDay, r.txtLatestUseMonth, r.txtLatestUseYear,
                                r.nWidth, r.nHeight, r.txtPublishedID, r.txtDefaultImage, r.nImageCount, r.memNotes, 
                                r.ynForReview, r.ynProcessed, r.ynDeleted, r.dtEntered, r.ynManuscriptTownmarks, txtRawStateDataTemp, 
                                r.nEarliestUseYear, r.nLatestUseYear, 
                                r.txtReasonForReview, r.txtMarkedBy, r.dtMarkedForReview, r.approve_status, r.ynEmailCheck, r.txtUserEmail,
                                s.txtState
                    FROM        #tableName# r, tblStates s
                    WHERE		r.nStateID = s.nStateID
                    AND         r.ynDeleted = 0
                    -- AND         r.approve_status = 'External Pending'
                    
                    <cfif tableName EQ 'tblRawStateData'>
                         AND (approve_status IS NULL OR approve_status IN ('Pending', 'Approved', ''))
                         
                    </cfif>
                

                    <cfif arguments.StateID NEQ 0>
                    AND			r.nStateID = #arguments.StateID#
                    </cfif>
                    <cfif arguments.IncludeManuscripts NEQ 2>
                    AND			r.ynManuscriptTownmarks = #arguments.IncludeManuscripts#
                    </cfif>
                    <cfif arguments.WithImage NEQ 2>
                        <cfif arguments.WithImage EQ 1>
                            AND r.txtDefaultImage <> ''
                        <cfelse>
                            AND (r.txtDefaultImage = '' 
                            OR r.txtDefaultImage IS NULL)
                        </cfif>
                    </cfif>
                    <cfif arguments.Town IS NOT "">
                    AND			r.txtTown = '#arguments.Town#'
                    </cfif>
                    <cfif arguments.Shape IS NOT "">
                        <cfif arguments.Shape IS "All">
                            AND			r.txtTownmarkShape <> 'n/a'
                        <cfelse>
                            AND			r.txtTownmarkShape = '#arguments.Shape#'
                        </cfif>
                    </cfif>
                    <cfif arguments.RawStateDataID NEQ 0>
                    AND			r.nRawStateDataID = '#arguments.RawStateDataID#'
                    </cfif>
                    <cfif arguments.RawStateDataID_parent NEQ 0>
                    AND			r.nRawStateDataID_parent = #arguments.RawStateDataID_parent#
                    </cfif>
                    ORDER BY	r.nRawStateDataID, r.nRawStateDataID_parent
                    </cfquery>
                     
                     
                    <!--- <cfreturn qry>  --->
            
           <!--- 

         <cfquery name="qry" datasource="#request.worldcoversDSN#" maxrows="#arguments.MaxRows#">
        SELECT		r.nRawStateDataID, r.nRawStateDataID_parent, r.nGroupOrder, r.nStateID, r.txtRawStateData, r.txtWorkingData, r.txtPostmark,  
                    r.txtColors, r.txtSizes, r.txtRates, r.txtTown, r.txtTownPostmark, r.txtDatesSeen, r.txtTownmarkColor, r.txtOther, r.txtValue, 
                    r.ynManuscript, r.ynBackstamp, r.ynEarliestKnownDate, r.ynLatestKnownDate, r.txtPDFPage, r.txtRatesText, 
                    r.txtTerritory, r.txtTownmarkShape, r.txtTownmarkLettering, r.txtTownmarkDateFormat,  
                    r.txtTownmarkFraming, r.txtTownmarkRateLocation, r.txtTownmarkRateText, r.txtTownmarkRateValue, 
                    r.nEarliestUseDay, r.txtEarliestUseMonth, r.txtEarliestUseYear, r.nLatestUseDay, r.txtLatestUseMonth, r.txtLatestUseYear,
                    r.nWidth, r.nHeight, r.txtPublishedID, r.txtDefaultImage, r.nImageCount, r.memNotes, 
                    r.ynForReview, r.ynProcessed, r.ynDeleted, r.dtEntered, r.ynManuscriptTownmarks, txtRawStateDataTemp, 
                    r.nEarliestUseYear, r.nLatestUseYear, 
                    r.txtReasonForReview, r.txtMarkedBy, r.dtMarkedForReview, r.approve_status,
                    s.txtState
        FROM        tblRawStateData r, tblStates s
        WHERE		r.nStateID = s.nStateID
        AND         r.ynDeleted = 0
        <cfif arguments.StateID NEQ 0>
        AND			r.nStateID = #arguments.StateID#
		</cfif>
        <cfif arguments.IncludeManuscripts NEQ 2>
        AND			r.ynManuscriptTownmarks = #arguments.IncludeManuscripts#
		</cfif>
        <cfif arguments.WithImage NEQ 2>
            <cfif arguments.WithImage EQ 1>
                AND r.txtDefaultImage <> ''
            <cfelse>
                AND (r.txtDefaultImage = '' 
                OR r.txtDefaultImage IS NULL)
            </cfif>
		</cfif>
        <cfif arguments.Town IS NOT "">
        AND			r.txtTown = '#arguments.Town#'
		</cfif>
        <cfif arguments.Shape IS NOT "">
            <cfif arguments.Shape IS "All">
                AND			r.txtTownmarkShape <> 'n/a'
            <cfelse>
                AND			r.txtTownmarkShape = '#arguments.Shape#'
            </cfif>
		</cfif>
        <cfif arguments.RawStateDataID NEQ 0>
        AND			r.nRawStateDataID = #arguments.RawStateDataID#
		</cfif>
        <cfif arguments.RawStateDataID_parent NEQ 0>
        AND			r.nRawStateDataID_parent = #arguments.RawStateDataID_parent#
		</cfif>
		ORDER BY	r.nRawStateDataID, r.nRawStateDataID_parent
        </cfquery> --->
            
        <cfif arguments.WithImage NEQ 2>
            <cfset session.col.Images = 1>
        </cfif>

        
        <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
           <cfdump var="#qry#" abort="true">
        </cfif> --->

		<cfreturn qry> 
	</cffunction> 
            
	<!--- Get Marked for Review ---> 
	<cffunction name="getMarkedForReview" returntype="query" output="no">
        <cfset var qry = ""> 

           <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		r.nRawStateDataID, r.nRawStateDataID_parent, r.nGroupOrder, r.nStateID, r.txtRawStateData, r.txtWorkingData, r.txtPostmark,  
                    r.txtColors, r.txtSizes, r.txtRates, r.txtTown, r.txtTownPostmark, r.txtDatesSeen, r.txtTownmarkColor, r.txtOther, r.txtValue, 
                    r.ynManuscript, r.ynBackstamp, r.ynEarliestKnownDate, r.ynLatestKnownDate, r.txtPDFPage, r.txtRatesText, 
                    r.txtTerritory, r.txtTownmarkShape, r.txtTownmarkLettering, r.txtTownmarkDateFormat,  
                    r.txtTownmarkFraming, r.txtTownmarkRateLocation, r.txtTownmarkRateText, r.txtTownmarkRateValue, 
                    r.nEarliestUseDay, r.txtEarliestUseMonth, r.txtEarliestUseYear, r.nLatestUseDay, r.txtLatestUseMonth, r.txtLatestUseYear,
                    r.nWidth, r.nHeight, r.txtPublishedID, r.txtDefaultImage, r.nImageCount, r.memNotes, 
                    r.ynForReview, r.ynProcessed, r.ynDeleted, r.dtEntered, r.ynManuscriptTownmarks, txtRawStateDataTemp, 
                    r.nEarliestUseYear, r.nLatestUseYear, 
                    r.txtReasonForReview, r.txtMarkedBy, r.dtMarkedForReview, r.request_status,
                    s.txtState
        FROM        tblRawStateData r, tblStates s
        WHERE		r.nStateID = s.nStateID
        -- AND         r.ynForReview = 1
        AND         r.ynDeleted = 0
        -- AND        (r.approve_status = 'Pending' OR r.approve_status IS NULL)
        -- AND         r.request_status != 'Approved' 
        AND         (r.request_status != 'Approved' AND r.request_status != 'Image Deleted')
        AND         r.approve_status  != 'Rejected'
      ORDER BY	r.nRawStateDataID, r.nRawStateDataID_parent
        </cfquery>
         <!---
          <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
           
          
           <cfquery name="createDuplicateTable" datasource="#request.worldcoversDSN#">
                SELECT nTownmarkImageID AS id, * 
                INTO tblTownmarkImages_pendingUpdate
                FROM tblTownmarkImages
                WHERE 1 = 0;
            </cfquery>
           
         
         <cfquery name="alterTable" datasource="#request.worldcoversDSN#">
             ALTER TABLE tblTownmarkImages_pendingUpdate
        ADD id INT IDENTITY(1,1) PRIMARY KEY;
          </cfquery>
        </cfif>
        --->
		<cfreturn qry> 
	</cffunction> 
    
            
	<!--- Get ALL except CT ---> 
	<cffunction name="getListALLexceptCT" returntype="query" output="no">
        <cfargument name="IncludeManuscripts" required="false" type="numeric" default="2">
        <cfargument name="WithImage" required="false" type="numeric" default="2">

        <cfset var qry = "">
		
        <cfquery name="qryALLMarkingsCached" datasource="#request.worldcoversDSN#" cachedwithin="#CreateTimeSpan(0,1,0,0)#">
        SELECT		r.nRawStateDataID, r.nRawStateDataID_parent, r.nGroupOrder, r.nStateID, r.txtRawStateData, r.txtWorkingData,  
                    r.txtColors, r.txtSizes, r.txtRates, r.txtTown, r.txtTownPostmark, r.txtDatesSeen, r.txtTownmarkColor, r.txtOther, r.txtValue, 
                    r.ynManuscript, r.ynBackstamp, r.ynEarliestKnownDate, r.ynLatestKnownDate, r.txtPDFPage, 
                    r.txtTerritory, r.txtTownmarkShape, r.txtTownmarkLettering, r.txtTownmarkDateFormat,  
                    r.txtTownmarkFraming, r.txtTownmarkRateLocation, r.txtTownmarkRateText, r.txtTownmarkRateValue, 
                    r.nEarliestUseDay, r.txtEarliestUseMonth, r.txtEarliestUseYear, r.nLatestUseDay, r.txtLatestUseMonth, r.txtLatestUseYear,
                    r.nWidth, r.nHeight, r.txtPublishedID, r.txtDefaultImage, r.nImageCount, r.memNotes, 
                    r.ynForReview, r.ynProcessed, r.ynDeleted, r.dtEntered, r.ynManuscriptTownmarks, 
                    r.nEarliestUseYear, r.nLatestUseYear, s.txtState
        FROM        tblRawStateData r, tblStates s
        WHERE		r.nStateID = s.nStateID
        AND         r.ynDeleted = 0
        <cfif arguments.IncludeManuscripts NEQ 2>
        AND			r.ynManuscriptTownmarks = #arguments.IncludeManuscripts#
		</cfif>
        <cfif arguments.WithImage NEQ 2>
            <cfif arguments.WithImage EQ 1>
                AND r.txtDefaultImage <> ''
            <cfelse>
                AND (r.txtDefaultImage = '' 
                OR r.txtDefaultImage IS NULL)
            </cfif>
		</cfif>
		ORDER BY	s.txtState, r.nRawStateDataID, r.nRawStateDataID_parent
        </cfquery>
            
        <cfif arguments.WithImage NEQ 2>
            <cfset session.col.Images = 1>
        </cfif>

		<cfreturn qryALLMarkingsCached> 
    </cffunction>
     
    <!--- Delete Record ---> 
    <cffunction name="deleteRecord" returntype="boolean" output="no">

        
            <cfif session.admin.isadmin EQ 0 >
                <cfquery name="qry" datasource="#request.worldcoversDSN#" result="MarkingInsert">
                    INSERT INTO tblRawStateData_pendingUpdate (
                        <cfif ParameterExists(arguments.nStateID)>nStateID,</cfif>
                        nRawStateDataID,
                        <cfif ParameterExists(arguments.nRawStateDataID_parent)>nRawStateDataID_parent,</cfif>
                        <cfif ParameterExists(arguments.txtRawStateData)>txtRawStateData,</cfif>
                        <cfif ParameterExists(arguments.txtWorkingData)>txtWorkingData,</cfif>
                        <cfif ParameterExists(arguments.txtRates)>txtRates,</cfif>
                        <cfif ParameterExists(arguments.txtTerritory)>txtTerritory,</cfif>
                        <cfif ParameterExists(arguments.txtTown)>txtTown,</cfif>
                        <cfif ParameterExists(arguments.txtTownPostmark)>txtTownPostmark,</cfif>
                        <cfif ParameterExists(arguments.txtDatesSeen)>txtDatesSeen,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkLettering)>txtTownmarkLettering,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkDateFormat)>txtTownmarkDateFormat,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkRateLocation)>txtTownmarkRateLocation,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkRateText)>txtTownmarkRateText,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkRateValue)>txtTownmarkRateValue,</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkColor)>txtTownmarkColor,</cfif>
                        <cfif ParameterExists(arguments.txtOther)>txtOther,</cfif>
                        <cfif ParameterExists(arguments.txtValue)>txtValue,</cfif>
                        ynProcessed,
                        ynDeleted,
                        approve_status,
                        txtUserEmail,
                        <cfif ParameterExists(arguments.nWidth)>
                            <cfif TRIM(arguments.nWidth) IS NOT "">
                                nWidth,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.nHeight)>
                            <cfif TRIM(arguments.nHeight) IS NOT "">
                                nHeight,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.ynForReview)>ynForReview,</cfif>
                        <cfif ParameterExists(arguments.memNotes)>memNotes,</cfif>
                        <cfif ParameterExists(arguments.ynEarliestKnownDate)>ynEarliestKnownDate,</cfif>
                        <cfif ParameterExists(arguments.ynLatestKnownDate)>ynLatestKnownDate,</cfif>
                        <cfif ParameterExists(arguments.nEarliestUseDay)>
                            <cfif TRIM(arguments.nEarliestUseDay) IS NOT "">
                                nEarliestUseDay,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.txtEarliestUseMonth)>txtEarliestUseMonth,</cfif>
                        <cfif ParameterExists(arguments.txtEarliestUseYear)>txtEarliestUseYear,</cfif>
                        <cfif ParameterExists(arguments.nLatestUseDay)>
                            <cfif TRIM(arguments.nLatestUseDay) IS NOT "">
                                nLatestUseDay,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.txtLatestUseMonth)>txtLatestUseMonth,</cfif>
                        <cfif ParameterExists(arguments.txtLatestUseYear)>txtLatestUseYear,</cfif>
                        <cfif ParameterExists(arguments.ynBackstamp)>ynBackstamp,</cfif>
                        <cfif ParameterExists(arguments.ynManuscript)>ynManuscript,</cfif>
                        <cfif ParameterExists(arguments.txtPDFPage)>txtPDFPage,</cfif>
                        <cfif ParameterExists(arguments.txtPublishedID)>txtPublishedID,</cfif>
                        <cfif ParameterExists(arguments.ynManuscriptTownmarks)>ynManuscriptTownmarks,</cfif>
                        <cfif ParameterExists(arguments.nEarliestUseYear)>
                            <cfif TRIM(arguments.nEarliestUseYear) IS NOT "">
                                nEarliestUseYear,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.nLatestUseYear)>
                            <cfif TRIM(arguments.nLatestUseYear) IS NOT "">
                                nLatestUseYear,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.txtPostmark)>txtPostmark,</cfif>
                        <cfif ParameterExists(arguments.txtSizes)>txtSizes,</cfif>
                        <cfif ParameterExists(arguments.txtReasonForReview)>txtReasonForReview,</cfif>

                        
                            <cfif ParameterExists(arguments.ynEmailCheck)>ynEmailCheck,</cfif>
                        

                        dtUpdated,
                        dtEntered
                    )
                    VALUES (
                        <cfif ParameterExists(arguments.nStateID)>#arguments.nStateID#,</cfif>
                         #arguments.nRawStateDataID#,
                        <cfif ParameterExists(arguments.nRawStateDataID_parent)>#arguments.nRawStateDataID_parent#,</cfif>
                        <cfif ParameterExists(arguments.txtRawStateData)>'#arguments.txtRawStateData#',</cfif>
                        <cfif ParameterExists(arguments.txtWorkingData)>'#arguments.txtWorkingData#',</cfif>
                        <cfif ParameterExists(arguments.txtRates)>'#arguments.txtRates#',</cfif>
                        <cfif ParameterExists(arguments.txtTerritory)>'#arguments.txtTerritory#',</cfif>
                        <cfif ParameterExists(arguments.txtTown)>'#arguments.txtTown#',</cfif>
                        <cfif ParameterExists(arguments.txtTownPostmark)>'#arguments.txtTownPostmark#',</cfif>
                        <cfif ParameterExists(arguments.txtDatesSeen)>'#arguments.txtDatesSeen#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkShape)>'#arguments.txtTownmarkShape#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkLettering)>'#arguments.txtTownmarkLettering#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkDateFormat)>'#arguments.txtTownmarkDateFormat#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkFraming)>'#arguments.txtTownmarkFraming#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkRateLocation)>'#arguments.txtTownmarkRateLocation#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkRateText)>'#arguments.txtTownmarkRateText#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkRateValue)>'#arguments.txtTownmarkRateValue#',</cfif>
                        <cfif ParameterExists(arguments.txtTownmarkColor)>'#arguments.txtTownmarkColor#',</cfif>
                        <cfif ParameterExists(arguments.txtOther)>'#arguments.txtOther#',</cfif>
                        <cfif ParameterExists(arguments.txtValue)>'#arguments.txtValue#',</cfif>
                          0,
                          0,
                          <cfif session.admin.isadmin EQ 1> 'Approved' <cfelse> 'Pending' </cfif>,
                          <cfif session.admin.isadmin EQ 0> '#session.admin.email#' <cfelse> 'null' </cfif>,
                        <cfif ParameterExists(arguments.nWidth)>
                            <cfif TRIM(arguments.nWidth) IS NOT "">
                                #arguments.nWidth#,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.nHeight)>
                            <cfif TRIM(arguments.nHeight) IS NOT "">
                                #arguments.nHeight#,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.ynForReview)>#arguments.ynForReview#,</cfif>
                        <cfif ParameterExists(arguments.memNotes)>'#arguments.memNotes#',</cfif>
                        <cfif ParameterExists(arguments.ynEarliestKnownDate)>#arguments.ynEarliestKnownDate#,</cfif>
                        <cfif ParameterExists(arguments.ynLatestKnownDate)>#arguments.ynLatestKnownDate#,</cfif>
                        <cfif ParameterExists(arguments.nEarliestUseDay)>
                            <cfif TRIM(arguments.nEarliestUseDay) IS NOT "">
                                #arguments.nEarliestUseDay#,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.txtEarliestUseMonth)>'#arguments.txtEarliestUseMonth#',</cfif>
                        <cfif ParameterExists(arguments.txtEarliestUseYear)>'#arguments.txtEarliestUseYear#',</cfif>
                        <cfif ParameterExists(arguments.nLatestUseDay)>
                            <cfif TRIM(arguments.nLatestUseDay) IS NOT "">
                                #arguments.nLatestUseDay#,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.txtLatestUseMonth)>'#arguments.txtLatestUseMonth#',</cfif>
                        <cfif ParameterExists(arguments.txtLatestUseYear)>'#arguments.txtLatestUseYear#',</cfif>
                        <cfif ParameterExists(arguments.ynBackstamp)>#arguments.ynBackstamp#,</cfif>
                        <cfif ParameterExists(arguments.ynManuscript)>#arguments.ynManuscript#,</cfif>
                        <cfif ParameterExists(arguments.txtPDFPage)>'#arguments.txtPDFPage#',</cfif>
                        <cfif ParameterExists(arguments.txtPublishedID)>'#arguments.txtPublishedID#',</cfif>
                        <cfif ParameterExists(arguments.ynManuscriptTownmarks)>#arguments.ynManuscriptTownmarks#,</cfif>
                        <cfif ParameterExists(arguments.nEarliestUseYear)>
                            <cfif isNumeric(arguments.nEarliestUseYear)>
                                    #arguments.nEarliestUseYear#,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.nLatestUseYear)>
                            <cfif isNumeric(arguments.nLatestUseYear)>
                                    #arguments.nLatestUseYear#,
                            </cfif>
                        </cfif>
                        <cfif ParameterExists(arguments.txtPostmark)>'#arguments.txtPostmark#',</cfif>
                        <cfif ParameterExists(arguments.txtSizes)>'#arguments.txtSizes#',</cfif>
                        <cfif ParameterExists(arguments.txtReasonForReview)>'#arguments.txtReasonForReview#',</cfif>

                        
                            <cfif ParameterExists(arguments.ynEmailCheck)>#arguments.ynEmailCheck#,</cfif>
                        

                        #Now()#,
                        #Now()#
                    )
                    </cfquery>
    
    
                    <cfquery name="changeStatus" datasource="#request.worldcoversDSN#">
                        UPDATE tblRawStateData SET approve_status = 'Pending', request_status = 'Delete Record' WHERE nRawStateDataID = #arguments.nRawStateDataID#;
                    </cfquery>

                    <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
                        SELECT * FROM tblRawStateData  
                        WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.nRawStateDataID#"> 
                        AND ynDeleted = 0
                    </cfquery>
    
                    <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>
                        <cfset recipientEmail = "#arguments.nRawStateDataID#">
                        <cfset emailSubject = "Request for Delete Record">
                        <cfset postmarkValue = "#getApproveTitle.txtTownPostmark#">
                        
                        <cftry>
                            <cfset requestForStatus(recipient=recipientEmail, subject=emailSubject, postmark=postmarkValue)>
                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry>
                    
                    </cfif>

                <cfelse>

                    <cfquery name="qryUpdateee" datasource="#request.worldcoversDSN#" result="updateResForDel" >
                        SELECT TOP 1 * FROM tblRawStateData_pendingUpdate WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0 ORDER BY id DESC 
                     </cfquery>

                     <cfif updateResForDel.RECORDCOUNT  EQ 1 >

                        <cfquery name="forDeltempData" datasource="#request.worldcoversDSN#" >
                            UPDATE tblRawStateData_pendingUpdate SET ynDeleted = 1  WHERE nRawStateDataID = #qryUpdateee.nRawStateDataID# 
                        </cfquery>

                        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                            UPDATE 	tblRawStateData
                            SET ynDeleted = '1', request_status = 'Deleted', approve_status = 'Deleted',
                            dtUpdated = #Now()#
                            WHERE 	nRawStateDataID = #arguments.nRawStateDataID#
                        </cfquery>

                        <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
                            SELECT * FROM tblRawStateData  WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.nRawStateDataID#"> 
                          </cfquery> 
                          
                          

                        <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                            <cfset recipientEmail = "#arguments.nRawStateDataID#">
                            <cfset emailSubject = "Record Deleted">
                            <cfset postmarkValue = "#getApproveTitle.txtTownPostmark#">

                            <cfif qryUpdateee.ynEmailCheck EQ 1 and  qryUpdateee.txtUserEmail NEQ '' >
                                <cftry>
                                    <cfset recordStatus(recipient=recipientEmail, subject=emailSubject, postmark=postmarkValue)>
                                    <cfcatch>
                                        <cfdump var="#cfcatch#" abort="true">
                                    </cfcatch>
                                </cftry>
                            </cfif>
                       <!--- </cfif> --->

                    <cfelse>
                        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                            UPDATE 	tblRawStateData
                            SET ynDeleted = '1', request_status = 'Deleted', approve_status = 'Deleted',
                            dtUpdated = #Now()#
                            WHERE 	nRawStateDataID = #arguments.nRawStateDataID#
                        </cfquery>
                     </cfif>

            </cfif>
        


        <!--- <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET ynDeleted = '1',
            dtUpdated = #Now()#
            WHERE 	nRawStateDataID = #arguments.nRawStateDataID#
        </cfquery> --->
        <cfreturn true> 
    </cffunction> 

    <!--- Update Record Status ---> 
    <cffunction name="updateRecordStatus" returntype="boolean" output="no">

        <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
            <cfdump var="#cgi.REMOTE_ADDR#" abort="true">
        </cfif> --->
        <!--- <cfdump var="#arguments#" abort="true"> --->
    
        <cfset status = (arguments.FORMACTION eq 'approveRecord') ? 'Approved' : 'Rejected'>
    
        
        <cfquery name="qryUpdateee" datasource="#request.worldcoversDSN#" result="updateeRes" >
           SELECT TOP 1 * FROM tblRawStateData_pendingUpdate WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0 ORDER BY id DESC 
        </cfquery>        

        
        <cfif updateeRes.RECORDCOUNT EQ 1 >
            <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
                <cfdump var="StepOnePass" abort="true">
            </cfif> --->
                <cfif status EQ 'Rejected'>

                    
                        <cfset columnsToCompare = [
                            "txtTerritory", 
                            "nRawStateDataID", 
                            "txtTownPostmark", 
                            "txtPostmark", 
                            "txtTown",
                            "txtEarliestUseMonth",
                            "nEarliestUseDay",
                            "nEarliestUseYear",
                            "txtLatestUseMonth",
                            "nLatestUseDay",
                            "nLatestUseYear",
                            "txtTownmarkDateFormat", 
                            "txtSizes",
                            "txtTownmarkShape",
                            "nWidth",
                            "nHeight",
                            "txtTownmarkLettering",
                            "txtTownmarkFraming",
                            "txtRates",
                            "txtTownmarkRateLocation",
                            "txtTownmarkRateText",
                            "txtTownmarkRateValue",
                            "txtOther",
                            "ynBackstamp",
                            "ynManuscript",
                            "txtTownmarkColor",
                            "ynForReview",
                            "txtReasonForReview",
                            "nGroupOrder",
                            "txtEarliestUseYear",
                            "nImageCount",
                            "memNotes",
                            "dtEntered"
                            ]>
                <cfset differencesArray = []>

                <!--- Get the "before" record --->
                <cfquery name="before" datasource="#request.worldcoversDSN#" result="beforeResult">
                    SELECT * FROM tblRawStateData_pendingUpdate WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0  
                </cfquery>

                <!--- Get the "after" record --->
                <cfquery name="after" datasource="#request.worldcoversDSN#" result="afterResult">
                    SELECT * FROM tblRawStateData WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0  
                </cfquery>

                <!--- Loop through columnsToCompare --->
                <cfloop array="#columnsToCompare#" index="columnName">
                    <!--- Check if the values in the specified column are different --->
                    <cfif before[columnName][1] neq after[columnName][1]>
                        <!--- Save the difference in differencesArray --->
                        <cfset difference = {
                            "columnName": columnName,
                            "beforeValue": before[columnName][1],
                            "afterValue": after[columnName][1]
                        }>
                        <cfset arrayAppend(differencesArray, difference)>
                    </cfif>
                </cfloop>

                <!--- Dump the differencesArray for debugging or further analysis --->
                <cfset differencesJSON = serializeJSON(differencesArray)>
                   

                    <cfquery name="deleteTempData" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData_pendingUpdate SET ynDeleted = 1  WHERE nRawStateDataID = #qryUpdateee.nRawStateDataID# 
                    </cfquery>

                    <cfquery name="getImageStatus" datasource="#request.worldcoversDSN#">
                        SELECT * FROM tblTownmarkImages WHERE nRawStateDataID = <cfqueryparam value="#qryUpdateee.nRawStateDataID#" cfsqltype="CF_SQL_INTEGER"> AND ynDeleted = 0
                    </cfquery>

                    <cfset allImagesApproved = true>

                    <cfloop query="getImageStatus">
                        <cfif imageStatus neq 'Approved'>
                            <cfset allImagesApproved = false>
                            <cfbreak>
                        </cfif>
                    </cfloop>
                    
                    <cfquery name="changeRejectDataStatus" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData
                        SET approve_status = <cfqueryparam cfsqltype="cf_sql_varchar" value="Approved">,
                        request_status = <cfif allImagesApproved>'Approved'<cfelse>'Check Images'</cfif>,
                        dtUpdated = #Now()#
                        WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.nRawStateDataID#">
                    </cfquery>

                    <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                     <cfif qryUpdateee.ynEmailCheck EQ 1 and qryUpdateee.txtUserEmail NEQ ''>
                        <cfset user_email = qryUpdateee.txtUserEmail  >
                        <cftry>
                            <cfmail to="#user_email#" from="admin@worldcovers.org"  subject="Record Status" type="html"  server="mail13.ezhostingserver.com"
                                username="admin@worldcovers.org"
                                password="APMCmail1847!"
                                port="587" useTLS="true">

                                <html>
                                    <head>
                                        <style>
                                             body {
                                            padding: 0;
                                            margin: 0;
                                                }
                                                .mail-template {
                                                    background-color: ##e1e1e2;
                                                }
                                                .mail-template .mail-template-container {
                                                    max-width: 700px;
                                                    margin: auto;
                                                    position: relative;
                                                }
                                                .mail-template .mail-template-header {
                                                    padding: 20px;
                                                    background-color: ##5cb85c;
                                                    display: flex;
                                                    align-items: center;
                                                    justify-content: center;
                                                }
                                                .mail-template .logo {
                                                    display: block;
                                                    width: 100%;
                                                }
                                                .mail-template .logo img {
                                                    height: auto;
                                                    width: auto;
                                                }
                                                .mail-template .mail-template-wrapper {
                                                    padding: 20px;
                                                    width: 700px;
                                                    position: absolute;
                                                    top: -50px;
                                                    margin-top: -50px;
                                                }
                                                .mail-template .mail-template-wrapper .template-footer {
                                                    text-align: center;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box {
                                                    border-radius: 8px;
                                                    background-color: ##FFFFFF;
                                                    box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .template-content {
                                                    padding: 30px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .top-header {
                                                    padding: 20px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .template-footer {
                                                    padding: 20px 0;
                                                    background-color: ##5cb85c;
                                                    border-bottom-left-radius: 5px;
                                                    border-bottom-right-radius: 5px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .template-footer p {
                                                    margin: 0px;
                                                    color: ##fff;
                                                }
                                                p {
                                                    margin-top: 0;
                                                    margin-bottom: 1rem;
                                                    color: ##000;
                                                }
                                                .top-header .checked-logo {
                                                    margin-top: 30px;
                                                    display: block;
                                                    width: 100%;
                                                    text-align: center;
                                                }
                                                .top-header .checked-logo img {
                                                    height: 100px;
                                                    width: 100px;
                                                    border-radius: 50%;
                                                    filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);
                                                }
                                                table {
                                                    border-collapse: collapse;
                                                    width: 100%;
                                                    margin-bottom: 1rem;
                                                    border-radius: 5px;
                                                }

                                                table thead {
                                                    background-color: ##5cb85c;
                                                }

                                                table thead tr th  {
                                                    color: ##fff;
                                                }

                                                th, td {
                                                    padding: 15px;
                                                    text-align: left;
                                                }
                                        </style>
                                    </head>
                                    <body>
                                        <div class="mail-template">
                                            <div class="mail-template-header" style="display: flex;align-items: center;justify-content: center;text-align:center;">
                                                <div class="logo">
                                                    <img src="https://www.worldcovers.org/email-templates/logo.png" alt="logo">
                                                </div>
                                            </div>
                                            <div class="mail-template-container">
                                                <div class="mail-template-wrapper" style="margin-top: -50px;">
                                                    <div class="template-content-box">
                                                        <div class="top-header">
                                                            <div class="checked-logo">
                                                                <img src="https://www.worldcovers.org/email-templates/icon.png" alt="checked" style="filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);">
                                                            </div>
                                                        </div>
                                                        <div class="template-content">
                                                            <p>Dear User, </p>
                                                            <p>Your request for Update record has been Rejected.</p>
                                                            <!--- https://www.worldcovers.org/markingsadmin/markings/details/?RawStateDataID --->
                                                            <p>https://www.worldcovers.org/marking-details/?ID=<cfoutput>#arguments.nRawStateDataID#</cfoutput></p>
                                                            <p> <strong>Town Postmark:</strong> <cfoutput>#after.txtTownPostmark#</cfoutput></p>
                                                                <p>Details of the Rejected changes:</p>
                                                                <table border="1">
                                                                    <thead>
                                                                        <tr>
                                                                            <th>Column Name</th>
                                                                            <th>Old Value</th>
                                                                            <th>Rejected Value</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <cfloop array="#differencesArray#" index="difference">
                                                                            <tr>
                                                                                <td>#difference.columnName#</td>
                                                                                <td>#difference.afterValue#</td>
                                                                                <td>#difference.beforeValue#</td>
                                                                            </tr>
                                                                        </cfloop>
                                                                    </tbody>
                                                                </table>
                                                            <p>Regards,</p>
                                                            <p>Worldcovers</p>
                                                        </div>
                                                        <div class="template-footer">
                                                            <p>© 2024 Worldcovers. All rights reserved.</p>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </body>
                                </html>

                            </cfmail>
                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry>
                      </cfif>
                    <!--- </cfif> --->

                    <cfelse>
                        <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
                            <cfdump var="StepTwoPass" abort="true">
                        </cfif> --->
                        
                        <cfset columnsToCompare = [
                            "txtTerritory", 
                            "nRawStateDataID", 
                            "txtTownPostmark", 
                            "txtPostmark", 
                            "txtTown",
                            "txtEarliestUseMonth",
                            "nEarliestUseDay",
                            "nEarliestUseYear",
                            "txtLatestUseMonth",
                            "nLatestUseDay",
                            "nLatestUseYear",
                            "txtTownmarkDateFormat", 
                            "txtSizes",
                            "txtTownmarkShape",
                            "nWidth",
                            "nHeight",
                            "txtTownmarkLettering",
                            "txtTownmarkFraming",
                            "txtRates",
                            "txtTownmarkRateLocation",
                            "txtTownmarkRateText",
                            "txtTownmarkRateValue",
                            "txtOther",
                            "ynBackstamp",
                            "ynManuscript",
                            "txtTownmarkColor",
                            "ynForReview",
                            "txtReasonForReview",
                            "nGroupOrder",
                            "txtEarliestUseYear",
                            "nImageCount",
                            "memNotes",
                            "dtEntered"
                            ]>
                <cfset differencesArray = []>

                <!--- Get the "before" record --->
                <cfquery name="before" datasource="#request.worldcoversDSN#" result="beforeResult">
                    SELECT * FROM tblRawStateData_pendingUpdate WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0  
                </cfquery>

                <!--- Get the "after" record --->
                <cfquery name="after" datasource="#request.worldcoversDSN#" result="afterResult">
                    SELECT * FROM tblRawStateData WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0  
                </cfquery>

                <!--- Loop through columnsToCompare --->
                <cfloop array="#columnsToCompare#" index="columnName">
                    <!--- Check if the values in the specified column are different --->
                    <cfif before[columnName][1] neq after[columnName][1]>
                        <!--- Save the difference in differencesArray --->
                        <cfset difference = {
                            "columnName": columnName,
                            "beforeValue": before[columnName][1],
                            "afterValue": after[columnName][1]
                        }>
                        <cfset arrayAppend(differencesArray, difference)>
                    </cfif>
                </cfloop>
                <!--- Step3
                    <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
                    <cfdump var="#differencesArray#" abort="true">
                </cfif> --->
                <!--- Dump the differencesArray for debugging or further analysis --->
                <cfset differencesJSON = serializeJSON(differencesArray)>
                 

                <cfquery name="getData" datasource="#request.worldcoversDSN#" >
                    SELECT * FROM tblRawStateData WHERE nRawStateDataID = #qryUpdateee.nRawStateDataID# and ynDeleted = 0 
                </cfquery>

                <cfquery name="getImageStatus" datasource="#request.worldcoversDSN#">
                    SELECT * FROM tblTownmarkImages WHERE nRawStateDataID = <cfqueryparam value="#qryUpdateee.nRawStateDataID#" cfsqltype="CF_SQL_INTEGER"> AND ynDeleted = 0
                </cfquery>

                <cfset allImagesApproved = true>

                <cfloop query="getImageStatus">
                    <cfif imageStatus neq 'Approved'>
                        <cfset allImagesApproved = false>
                        <cfbreak>
                    </cfif>
                </cfloop>

                <cfif getData.request_status EQ 'External Record Update' >
                    <!---Start Today working --->
                    <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'> --->
                        
                        <cfquery name="qry" datasource="#request.worldcoversDSN#">
                            SELECT		nTownmarkImageID, nRawStateDataID, txtFilename
                            FROM        tblTownmarkImages
                            WHERE		ynDeleted = 0                          
                            AND			nRawStateDataID = #arguments.nRawStateDataID#
                        </cfquery>

                        <!--- <cfquery name="qryGetImages" datasource="#request.worldcoversDSN#">
                            SELECT		nTownmarkImageID, nRawStateDataID, txtFilename, ynMainImage, imageStatus
                            FROM        tblTownmarkImages
                            WHERE		ynDeleted = 0                           
                            AND			nRawStateDataID = #arguments.nRawStateDataID#
                            ORDER BY	ynMainImage
                        </cfquery>

                        <cfdump var="#qry#" abort="true">
                        <cfdump var="#qryGetImages.TXTFILENAME#" abort="true"> --->
                        <cfif after.nStateID neq before.nStateID>
                        
                            <cfquery name="qryAfter" datasource="#request.worldcoversDSN#">
                                SELECT		nStateID, txtState
                                FROM        tblStates
                                WHERE		ynActive = 1                            
                                AND			nStateID = #after.nStateID#
                            </cfquery>
    
                            <cfquery name="qryBefore" datasource="#request.worldcoversDSN#">
                                SELECT		nStateID, txtState
                                FROM        tblStates
                                WHERE		ynActive = 1                            
                                AND			nStateID = #before.nStateID#
                            </cfquery>
    
                            <cfset sourceDirectory = "/_images/markings/#qryAfter.txtState#">
                            <cfset targetDirectory = "/_images/markings/#qryBefore.txtState#">

                            <cfloop query="qry">
                                <cfset fileName = qry.TXTFILENAME>
                                <cfset sourcePath = ExpandPath(sourceDirectory & "/" & fileName)>
                                <cfset targetPath = ExpandPath(targetDirectory & "/" & fileName)>
                                
                                <cfif FileExists(sourcePath)>
                                    <cftry>
                                        <cfset FileMove(sourcePath, targetPath)>
                                        <!--- <cfoutput>
                                            Successfully moved file: #fileName# from #sourceDirectory# to #targetDirectory#.<br>
                                        </cfoutput> --->
                                        <cfcatch type="any">
                                            <cfoutput>
                                                Error moving file: #fileName#. Error: #cfcatch.message#<br>
                                            </cfoutput>
                                        </cfcatch>
                                    </cftry>
                                <!--- <cfelse>
                                    <cfoutput>
                                        Image does not exist in the source directory: #sourceDirectory#.<br>
                                    </cfoutput> --->
                                </cfif>
                            </cfloop>
                            
                            <!--- <cfdump var="#qry.TXTFILENAME#" abort="true"> --->
                            
                            
                            <!--- <cfloop query="qry">
                            
                                <cfset fileName = '#qry.TXTFILENAME#'>
                                <cfset sourcePath = ExpandPath(sourceDirectory & "/" & fileName)>
                                <cfset targetPath = ExpandPath(targetDirectory & "/" & fileName)>    
                                <cfif FileExists(sourcePath)>                               
                                    <cfset FileMove(sourcePath, targetPath)> 
                                <cfelse>
                                    <cfoutput>
                                        Image does not exist in the source directory: #sourceDirectory#.
                                    </cfoutput>
                                </cfif>
                            </cfloop> --->


                            
                        </cfif>


                    <!--- </cfif> --->
                    <!---End Today working --->


                    <cfquery name="updateExternalData" datasource="#request.worldcoversDSN#">
                        UPDATE 	tblRawStateData
                        SET  

                        nStateID = #qryUpdateee.nStateID#,
                        txtTownPostmark = <cfqueryparam value="#qryUpdateee.txtTownPostmark#" cfsqltype="CF_SQL_VARCHAR">,
                        txtTownmarkShape = '#qryUpdateee.txtTownmarkShape#',
                        approve_status = 'Approved',
                        request_status = <cfif allImagesApproved>'Approved'<cfelse>'Check Images'</cfif>,
                        ynDeleted = '#qryUpdateee.ynDeleted#',
                        ynForReview = #qryUpdateee.ynForReview#,
                        txtDatesSeen = '#qryUpdateee.txtDatesSeen#',
                        -- /txtUserEmail = '#qryUpdateee.txtUserEmail#',
                        <cfif isNumeric(qryUpdateee.nEarliestUseDay)>
                                nEarliestUseDay = '#qryUpdateee.nEarliestUseDay#',
                            <cfelse>
                                nEarliestUseDay = NULL,
                            </cfif>
                        txtEarliestUseMonth = '#qryUpdateee.txtEarliestUseMonth#',
                            <cfif isNumeric(qryUpdateee.nEarliestUseYear)>
                                nEarliestUseYear = '#qryUpdateee.nEarliestUseYear#',
                            <cfelse>
                                nEarliestUseYear = NULL,
                            </cfif>
                            <cfif isNumeric(qryUpdateee.nLatestUseDay)>
                                nLatestUseDay = '#qryUpdateee.nLatestUseDay#',
                            <cfelse>
                                nLatestUseDay = NULL,
                            </cfif>
                            txtLatestUseMonth = '#qryUpdateee.txtLatestUseMonth#',
                            <cfif isNumeric(qryUpdateee.nLatestUseYear)>
                                nLatestUseYear = '#qryUpdateee.nLatestUseYear#',
                            <cfelse>
                                nLatestUseYear = NULL,
                            </cfif>
                            txtTown =  <cfqueryparam value="#qryUpdateee.txtTown#" cfsqltype="CF_SQL_VARCHAR">,
                            txtTownmarkColor = '#qryUpdateee.txtTownmarkColor#',
                            txtUserEmail = '#qryUpdateee.txtUserEmail#'

                            WHERE 	nRawStateDataID = #qryUpdateee.nRawStateDataID# 
                    </cfquery>

                <cfelse>
                    <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
                        <cfdump var="testqwe" abort="true">
                    </cfif> --->
                        
                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                        UPDATE 	tblRawStateData
                        SET 	
                                nStateID = #qryUpdateee.nStateID#,
                                txtPostmark = '#qryUpdateee.txtPostmark#',
                                txtColors = '#qryUpdateee.txtColors#',
                                txtSizes = '#qryUpdateee.txtSizes#',
                                txtRates = '#qryUpdateee.txtRates#',
                                txtTerritory = '#qryUpdateee.txtTerritory#',
                                txtTown =  <cfqueryparam value="#qryUpdateee.txtTown#" cfsqltype="CF_SQL_VARCHAR">,
                                txtTownPostmark = <cfqueryparam value="#qryUpdateee.txtTownPostmark#" cfsqltype="CF_SQL_VARCHAR">,
                                approve_status = <cfqueryparam cfsqltype="cf_sql_varchar" value="#status#">,
                                txtDatesSeen = '#qryUpdateee.txtDatesSeen#',
            
                                txtLatestUseMonth = '#qryUpdateee.txtLatestUseMonth#',
                                txtLatestUseYear = '#qryUpdateee.txtLatestUseYear#',
                                ynBackstamp = #qryUpdateee.ynBackstamp#,
                                ynManuscript = #qryUpdateee.ynManuscript#,
                                txtPDFPage = '#qryUpdateee.txtPDFPage#',
                                txtPublishedID = '#qryUpdateee.txtPublishedID#',
            
                                ynManuscriptTownmarks = #qryUpdateee.ynManuscriptTownmarks#,
                                    
                                ynForReview = #qryUpdateee.ynForReview#,
                                txtReasonForReview = '#qryUpdateee.txtReasonForReview#',
                                txtMarkedBy = '#qryUpdateee.txtMarkedBy#',
                                txtTownmarkColor = '#qryUpdateee.txtTownmarkColor#',
            
                                ynDeleted = '#qryUpdateee.ynDeleted#',
            
                                <cfif isNumeric(qryUpdateee.nWidth)>
                                        nWidth = '#qryUpdateee.nWidth#',
                                    <cfelse>
                                        nWidth = NULL,
                                    </cfif>
                                
                                
                                    <cfif isNumeric(qryUpdateee.nHeight)>
                                        nHeight = '#qryUpdateee.nHeight#',
                                    <cfelse>
                                        nHeight = NULL,
                                    </cfif>

                                <cfif isNumeric(qryUpdateee.nEarliestUseYear)>
                                    nEarliestUseYear = '#qryUpdateee.nEarliestUseYear#',
                                <cfelse>
                                    nEarliestUseYear = NULL,
                                </cfif>
                

                                txtEarliestUseMonth = '#qryUpdateee.txtEarliestUseMonth#',
                                txtEarliestUseYear = '#qryUpdateee.txtEarliestUseYear#',
                
                                <cfif isNumeric(qryUpdateee.nLatestUseDay)>
                                    nLatestUseDay = '#qryUpdateee.nLatestUseDay#',
                                <cfelse>
                                    nLatestUseDay = NULL,
                                </cfif>
                            
                                <cfif isNumeric(qryUpdateee.nLatestUseYear)>
                                    nLatestUseYear = '#qryUpdateee.nLatestUseYear#',
                                <cfelse>
                                    nLatestUseYear = NULL,
                                </cfif>
                    

                                ynEarliestKnownDate = '#qryUpdateee.ynEarliestKnownDate#',
                                ynLatestKnownDate = '#qryUpdateee.ynLatestKnownDate#',
                
                                <cfif isNumeric(qryUpdateee.nEarliestUseDay)>
                                    nEarliestUseDay = '#qryUpdateee.nEarliestUseDay#',
                                <cfelse>
                                    nEarliestUseDay = NULL,
                                </cfif>
                    
                                dtMarkedForReview = '#qryUpdateee.dtMarkedForReview#',    
                                
                                dtEntered = '#qryUpdateee.dtEntered#',
                                nImageCount = '#qryUpdateee.nImageCount#',
                                nGroupOrder = '#qryUpdateee.nGroupOrder#',
                                txtTownmarkShape = '#qryUpdateee.txtTownmarkShape#',
                                txtTownmarkFraming = '#qryUpdateee.txtTownmarkFraming#',
                                txtTownmarkLettering = '#qryUpdateee.txtTownmarkLettering#',
                                txtTownmarkDateFormat = '#qryUpdateee.txtTownmarkDateFormat#',
                                txtTownmarkRateLocation = '#qryUpdateee.txtTownmarkRateLocation#',
                                txtValue = '#qryUpdateee.txtValue#',
                                txtOther = '#qryUpdateee.txtOther#',
                                txtTownmarkRateText = '#qryUpdateee.txtTownmarkRateText#',
                                txtTownmarkRateValue = '#qryUpdateee.txtTownmarkRateValue#',
                                request_status = <cfif allImagesApproved>'Approved'<cfelse>'Check Images'</cfif>      
                                
                        WHERE 	nRawStateDataID = '#qryUpdateee.nRawStateDataID#' 
                        </cfquery>

                        </cfif>

                        <cfquery name="deleteTempData" datasource="#request.worldcoversDSN#" >
                            UPDATE tblRawStateData_pendingUpdate SET ynDeleted = 1  WHERE 	nRawStateDataID = #qryUpdateee.nRawStateDataID#
                        </cfquery>

                    <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
                        <cfdump var="Checking" abort="true">
                    </cfif> --->
                    <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> Working--->
                      <cfif qryUpdateee.ynEmailCheck EQ 1  and qryUpdateee.txtUserEmail NEQ '' >  
                        <cfset user_email = qryUpdateee.txtUserEmail>

                         <cftry>
                            <cfmail to="#user_email#" from="admin@worldcovers.org"  subject="Record Status" type="html"  server="mail13.ezhostingserver.com"
                                username="admin@worldcovers.org"
                                password="APMCmail1847!"
                                port="587" useTLS="true">

                                <html>
                                    <head>
                                        <style>
                                             body {
                                            padding: 0;
                                            margin: 0;
                                                }
                                                .mail-template {
                                                    background-color: ##e1e1e2;
                                                }
                                                .mail-template .mail-template-container {
                                                    max-width: 700px;
                                                    margin: auto;
                                                    position: relative;
                                                }
                                                .mail-template .mail-template-header {
                                                    padding: 20px;
                                                    background-color: ##5cb85c;
                                                    display: flex;
                                                    align-items: center;
                                                    justify-content: center;
                                                }
                                                .mail-template .logo {
                                                    display: block;
                                                    width: 100%;
                                                }
                                                .mail-template .logo img {
                                                    height: auto;
                                                    width: auto;
                                                }
                                                .mail-template .mail-template-wrapper {
                                                    padding: 20px;
                                                    width: 700px;
                                                    position: absolute;
                                                    top: -50px;
                                                    margin-top: -50px;
                                                }
                                                .mail-template .mail-template-wrapper .template-footer {
                                                    text-align: center;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box {
                                                    border-radius: 8px;
                                                    background-color: ##FFFFFF;
                                                    box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .template-content {
                                                    padding: 30px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .top-header {
                                                    padding: 20px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .template-footer {
                                                    padding: 20px 0;
                                                    background-color: ##5cb85c;
                                                    border-bottom-left-radius: 5px;
                                                    border-bottom-right-radius: 5px;
                                                }
                                                .mail-template .mail-template-wrapper .template-content-box .template-footer p {
                                                    margin: 0px;
                                                    color: ##fff;
                                                }
                                                p {
                                                    margin-top: 0;
                                                    margin-bottom: 1rem;
                                                    color: ##000;
                                                }
                                                .top-header .checked-logo {
                                                    margin-top: 30px;
                                                    display: block;
                                                    width: 100%;
                                                    text-align: center;
                                                }
                                                .top-header .checked-logo img {
                                                    height: 100px;
                                                    width: 100px;
                                                    border-radius: 50%;
                                                    filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);
                                                }
                                                table {
                                                    border-collapse: collapse;
                                                    width: 100%;
                                                    margin-bottom: 1rem;
                                                    border-radius: 5px;
                                                }

                                                table thead {
                                                    background-color: ##5cb85c;
                                                }

                                                table thead tr th  {
                                                    color: ##fff;
                                                }

                                                th, td {
                                                    padding: 15px;
                                                    text-align: left;
                                                }
                                        </style>
                                    </head>
                                    <body>
                                        <div class="mail-template">
                                            <div class="mail-template-header" style="display: flex;align-items: center;justify-content: center;text-align:center;">
                                                <div class="logo">
                                                    <img src="https://www.worldcovers.org/email-templates/logo.png" alt="logo">
                                                </div>
                                            </div>
                                            <div class="mail-template-container">
                                                <div class="mail-template-wrapper" style="margin-top: -50px;">
                                                    <div class="template-content-box">
                                                        <div class="top-header">
                                                            <div class="checked-logo">
                                                                <img src="https://www.worldcovers.org/email-templates/icon.png" alt="checked" style="filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);">
                                                            </div>
                                                        </div>
                                                        <div class="template-content">
                                                            <p>Dear User, </p>
                                                            <p>Your request for Update record has been Approved.</p>
                                                            <!--- https://www.worldcovers.org/markingsadmin/markings/details/?RawStateDataID --->
                                                            <p>https://www.worldcovers.org/marking-details/?ID=<cfoutput>#arguments.nRawStateDataID#</cfoutput></p>
                                                            <p> <strong>Town Postmark:</strong> <cfoutput>#after.txtTownPostmark#</cfoutput></p>
                                                                <p>Details of the Approved changes:</p>
                                                                <table border="1">
                                                                    <thead>
                                                                        <tr>
                                                                            <th>Column Name</th>
                                                                            <th>Old Value</th>
                                                                            <th>Approved Value</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <cfloop array="#differencesArray#" index="difference">
                                                                            <tr>
                                                                                <td>#difference.columnName#</td>
                                                                                <td>#difference.afterValue#</td>
                                                                                <td>#difference.beforeValue#</td>
                                                                            </tr>
                                                                        </cfloop>
                                                                    </tbody>
                                                                </table>
                                                            <p>Regards,</p>
                                                            <p>Worldcovers</p>
                                                        </div>
                                                        <div class="template-footer">
                                                            <p>© 2024 Worldcovers. All rights reserved.</p>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </body>
                                </html>

                            </cfmail>
                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry>
                      </cfif>
                    <!--- </cfif> --->

                </cfif>
    <cfelse>

        <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
            <cfdump var="testabc" abort="true">
        </cfif> --->
        <cfset approvedBy = 0>
        <cfif session.admin.isadmin EQ 1>
            <cfset approvedBy = session.admin.id>
            <!---
            APPROVERID SUBMITTERID
             --->
        </cfif>

 
        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE tblRawStateData 
            SET approve_status = <cfqueryparam cfsqltype="cf_sql_varchar" value="#status#">,
            <cfif status EQ 'Approved'>
                request_status = 'Approved',
                <cfelse>
                    request_status = 'Data Rejected',
            </cfif>
            approverId = #approvedBy#,
            dtUpdated = #Now()#
            WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.nRawStateDataID#">
        </cfquery>

        <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#" >
            SELECT * FROM tblRawStateData  WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.nRawStateDataID#"> and ynDeleted = 0
        </cfquery>

        
            <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                <cfif status EQ 'Approved' >
                    <cfif getApproveTitle.ynEmailCheck EQ 1 and getApproveTitle.txtUserEmail NEQ ''>
                        <cfset recipientEmail = "#arguments.nRawStateDataID#">
                        <cfset emailSubject = "Approved">
                        <cfset postmarkValue = "#getApproveTitle.txtTownPostmark#">

                        <cftry>
                            <cfset recordStatus(recipient=recipientEmail, subject=emailSubject, postmark=postmarkValue)>

                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry>
                  </cfif>
             </cfif>
         <!--- </cfif> --->





        <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
         <cfif status EQ 'Rejected' >
            <cfif getApproveTitle.ynEmailCheck EQ 1 and getApproveTitle.txtUserEmail NEQ '' >
                <cfset recipientEmail = "#arguments.nRawStateDataID#">
                <cfset emailSubject = "Rejected">
                <cfset postmarkValue = "#getApproveTitle.txtTownPostmark#">

            <cftry>
                <cfset recordStatus(recipient=recipientEmail, subject=emailSubject, postmark=postmarkValue)>
                    <cfcatch>
                        <cfdump var="#cfcatch#" abort="true">
                    </cfcatch>
                </cftry>
         </cfif>
        </cfif>
     <!--- </cfif> --->



    </cfif>


        <cfreturn true>
    </cffunction>
    
    
    <!--- Update Record ---> 
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var getOld = ""> 
        <cfset var qryUpdateReview = ""> 
        <cfset var qryUpdate = ""> 
            
        <cfquery name="getOld" datasource="#request.worldcoversDSN#">
            SELECT	ynForReview
            FROM 	tblRawStateData
            WHERE 	nRawStateDataID = #arguments.nRawStateDataID# 
        </cfquery>
            
        <cfif getOld.ynForReview EQ 0 AND arguments.ynForReview EQ 1>
            <cfset arguments.txtMarkedBy = session.admin.name>
            <cfset arguments.dtMarkedForReview = Now()>
        </cfif>

        <cfif session.admin.isadmin EQ 0>
            
            <cfquery name="qry" datasource="#request.worldcoversDSN#" result="MarkingInsert">
                INSERT INTO tblRawStateData_pendingUpdate (
                    <cfif ParameterExists(arguments.nStateID)>nStateID,</cfif>
                    nRawStateDataID,
                
                    <cfif ParameterExists(arguments.nRawStateDataID_parent)>nRawStateDataID_parent,</cfif>
                    <cfif ParameterExists(arguments.txtRawStateData)>txtRawStateData,</cfif>
                    <cfif ParameterExists(arguments.txtWorkingData)>txtWorkingData,</cfif>
                    <cfif ParameterExists(arguments.txtRates)>txtRates,</cfif>
                    <cfif ParameterExists(arguments.txtTerritory)>txtTerritory,</cfif>
                    <cfif ParameterExists(arguments.txtTown)>txtTown,</cfif>
                    <cfif ParameterExists(arguments.txtTownPostmark)>txtTownPostmark,</cfif>
                    <cfif ParameterExists(arguments.txtDatesSeen)>txtDatesSeen,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkLettering)>txtTownmarkLettering,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkDateFormat)>txtTownmarkDateFormat,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkRateLocation)>txtTownmarkRateLocation,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkRateText)>txtTownmarkRateText,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkRateValue)>txtTownmarkRateValue,</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkColor)>txtTownmarkColor,</cfif>
                    <cfif ParameterExists(arguments.txtOther)>txtOther,</cfif>
                    <cfif ParameterExists(arguments.txtValue)>txtValue,</cfif>
                    ynProcessed,
                    ynDeleted,
                    approve_status,
                    txtUserEmail,

                    
                        <cfif ParameterExists(arguments.ynEmailCheck)>ynEmailCheck,</cfif>
                    

                    <cfif ParameterExists(arguments.nWidth)>
                        <cfif TRIM(arguments.nWidth) IS NOT "">
                            nWidth,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.nHeight)>
                        <cfif TRIM(arguments.nHeight) IS NOT "">
                            nHeight,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.ynForReview)>ynForReview,</cfif>
                    <cfif ParameterExists(arguments.memNotes)>memNotes,</cfif>
                    <cfif ParameterExists(arguments.ynEarliestKnownDate)>ynEarliestKnownDate,</cfif>
                    <cfif ParameterExists(arguments.ynLatestKnownDate)>ynLatestKnownDate,</cfif>
                    <cfif ParameterExists(arguments.nEarliestUseDay)>
                        <cfif TRIM(arguments.nEarliestUseDay) IS NOT "">
                            nEarliestUseDay,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.txtEarliestUseMonth)>txtEarliestUseMonth,</cfif>
                    <cfif ParameterExists(arguments.txtEarliestUseYear)>txtEarliestUseYear,</cfif>
                    <cfif ParameterExists(arguments.nLatestUseDay)>
                        <cfif TRIM(arguments.nLatestUseDay) IS NOT "">
                            nLatestUseDay,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.txtLatestUseMonth)>txtLatestUseMonth,</cfif>
                    <cfif ParameterExists(arguments.txtLatestUseYear)>txtLatestUseYear,</cfif>
                    <cfif ParameterExists(arguments.ynBackstamp)>ynBackstamp,</cfif>
                    <cfif ParameterExists(arguments.ynManuscript)>ynManuscript,</cfif>
                    <cfif ParameterExists(arguments.txtPDFPage)>txtPDFPage,</cfif>
                    <cfif ParameterExists(arguments.txtPublishedID)>txtPublishedID,</cfif>
                    <cfif ParameterExists(arguments.ynManuscriptTownmarks)>ynManuscriptTownmarks,</cfif>
                    <cfif ParameterExists(arguments.nEarliestUseYear)>
                        <cfif TRIM(arguments.nEarliestUseYear) IS NOT "">
                            nEarliestUseYear,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.nLatestUseYear)>
                        <cfif TRIM(arguments.nLatestUseYear) IS NOT "">
                            nLatestUseYear,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.txtPostmark)>txtPostmark,</cfif>
                    <cfif ParameterExists(arguments.txtSizes)>txtSizes,</cfif>
                    <cfif ParameterExists(arguments.txtReasonForReview)>txtReasonForReview,</cfif>
                    dtUpdated,
                    dtEntered
                )
                VALUES (
                    <cfif ParameterExists(arguments.nStateID)>#arguments.nStateID#,</cfif>
                     #arguments.nRawStateDataID#,
                
                    <cfif ParameterExists(arguments.nRawStateDataID_parent)>#arguments.nRawStateDataID_parent#,</cfif>
                    <cfif ParameterExists(arguments.txtRawStateData)>'#arguments.txtRawStateData#',</cfif>
                    <cfif ParameterExists(arguments.txtWorkingData)>'#arguments.txtWorkingData#',</cfif>
                    <cfif ParameterExists(arguments.txtRates)>'#arguments.txtRates#',</cfif>
                    <cfif ParameterExists(arguments.txtTerritory)>'#arguments.txtTerritory#',</cfif>
                    <cfif ParameterExists(arguments.txtTown)>'#arguments.txtTown#',</cfif>
                    <cfif ParameterExists(arguments.txtTownPostmark)>'#arguments.txtTownPostmark#',</cfif>
                    <cfif ParameterExists(arguments.txtDatesSeen)>'#arguments.txtDatesSeen#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkShape)>'#arguments.txtTownmarkShape#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkLettering)>'#arguments.txtTownmarkLettering#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkDateFormat)>'#arguments.txtTownmarkDateFormat#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkFraming)>'#arguments.txtTownmarkFraming#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkRateLocation)>'#arguments.txtTownmarkRateLocation#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkRateText)>'#arguments.txtTownmarkRateText#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkRateValue)>'#arguments.txtTownmarkRateValue#',</cfif>
                    <cfif ParameterExists(arguments.txtTownmarkColor)>'#arguments.txtTownmarkColor#',</cfif>
                    <cfif ParameterExists(arguments.txtOther)>'#arguments.txtOther#',</cfif>
                    <cfif ParameterExists(arguments.txtValue)>'#arguments.txtValue#',</cfif>
                      0,
                      0,
                      <cfif session.admin.isadmin EQ 1> 'Approved' <cfelse> 'Pending' </cfif>,
                      <cfif session.admin.isadmin EQ 0> '#session.admin.email#' <cfelse> 'null' </cfif>,

                        
                             <cfif ParameterExists(arguments.ynEmailCheck)>#arguments.ynEmailCheck#,</cfif>
                        
                    <cfif ParameterExists(arguments.nWidth)>
                        <cfif TRIM(arguments.nWidth) IS NOT "">
                            #arguments.nWidth#,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.nHeight)>
                        <cfif TRIM(arguments.nHeight) IS NOT "">
                            #arguments.nHeight#,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.ynForReview)>#arguments.ynForReview#,</cfif>
                    <cfif ParameterExists(arguments.memNotes)>'#arguments.memNotes#',</cfif>
                    <cfif ParameterExists(arguments.ynEarliestKnownDate)>#arguments.ynEarliestKnownDate#,</cfif>
                    <cfif ParameterExists(arguments.ynLatestKnownDate)>#arguments.ynLatestKnownDate#,</cfif>
                    <cfif ParameterExists(arguments.nEarliestUseDay)>
                        <cfif TRIM(arguments.nEarliestUseDay) IS NOT "">
                            #arguments.nEarliestUseDay#,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.txtEarliestUseMonth)>'#arguments.txtEarliestUseMonth#',</cfif>
                    <cfif ParameterExists(arguments.txtEarliestUseYear)>'#arguments.txtEarliestUseYear#',</cfif>
                    <cfif ParameterExists(arguments.nLatestUseDay)>
                        <cfif TRIM(arguments.nLatestUseDay) IS NOT "">
                            #arguments.nLatestUseDay#,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.txtLatestUseMonth)>'#arguments.txtLatestUseMonth#',</cfif>
                    <cfif ParameterExists(arguments.txtLatestUseYear)>'#arguments.txtLatestUseYear#',</cfif>
                    <cfif ParameterExists(arguments.ynBackstamp)>#arguments.ynBackstamp#,</cfif>
                    <cfif ParameterExists(arguments.ynManuscript)>#arguments.ynManuscript#,</cfif>
                    <cfif ParameterExists(arguments.txtPDFPage)>'#arguments.txtPDFPage#',</cfif>
                    <cfif ParameterExists(arguments.txtPublishedID)>'#arguments.txtPublishedID#',</cfif>
                    <cfif ParameterExists(arguments.ynManuscriptTownmarks)>#arguments.ynManuscriptTownmarks#,</cfif>
                    <cfif ParameterExists(arguments.nEarliestUseYear)>
                        <cfif isNumeric(arguments.nEarliestUseYear)>
                                #arguments.nEarliestUseYear#,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.nLatestUseYear)>
                        <cfif isNumeric(arguments.nLatestUseYear)>
                                #arguments.nLatestUseYear#,
                        </cfif>
                    </cfif>
                    <cfif ParameterExists(arguments.txtPostmark)>'#arguments.txtPostmark#',</cfif>
                    <cfif ParameterExists(arguments.txtSizes)>'#arguments.txtSizes#',</cfif>
                    <cfif ParameterExists(arguments.txtReasonForReview)>'#arguments.txtReasonForReview#',</cfif>
                    #Now()#,
                    #Now()#
                )
                </cfquery>


                    <cfif ParameterExists(arguments.txtDefaultImage)>
                        <cfif arguments.txtDefaultImage IS NOT "">
                            <cffile action          =   "UPLOAD"
                                    filefield       =   "txtDefaultImage"
                                    destination     =   "#request.drivepath#\_images\markings\"
                                    nameconflict    =   "OVERWRITE">

                            <!--- Rename Image --->
                            <cfset NewFileName = "Marking-#MarkingInsert.GeneratedKey#-1.#file.ServerFileExt#">

                            <cffile action="RENAME"
                                    source="#request.drivepath#\_images\markings\#file.clientfile#"
                                    destination="#request.drivepath#\_images\markings\#NewFileName#">

                            <cfquery datasource="#request.worldcoversDSN#"> 
                            UPDATE	tblRawStateData
                            SET		txtDefaultImage = '#NewFileName#'
                            WHERE	nRawStateDataID = #MarkingInsert.GeneratedKey#
                            </cfquery>
                        </cfif>
                    </cfif>


                <cfquery name="changeStatus" datasource="#request.worldcoversDSN#" >
                    UPDATE tblRawStateData SET approve_status = 'Pending', request_status = 'Update Record', txtUserEmail = '#session.admin.email#' WHERE nRawStateDataID = #arguments.nRawStateDataID#;
                </cfquery>

                

                <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>

                    <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
                        SELECT * FROM tblRawStateData  
                        WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.nRawStateDataID#"> 
                        AND ynDeleted = 0
                    </cfquery>

                        <cfset recipientEmail = "#arguments.nRawStateDataID#">
                        <cfset emailSubject = "Request for Update Record">
                        <cfset postmarkValue = "#getApproveTitle.txtTownPostmark#">

                       
                      <cftry>
                        <cfset requestForStatus(recipient=recipientEmail, subject=emailSubject, postmark=postmarkValue)>
                          <cfcatch>
                              <cfdump var="#cfcatch#" abort="true">
                          </cfcatch>
                      </cftry>
                 </cfif>
                 
               

            <cfelse>

                <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196' > --->
                    <cfquery name="getRecordStatus" datasource="#request.worldcoversDSN#" >
                            SELECT * FROM tblRawStateData WHERE nRawStateDataID = #arguments.nRawStateDataID# and ynDeleted = 0
                    </cfquery>

             <cfif getRecordStatus.approve_status EQ 'Pending' >

                    <cfquery name="updateRecordStatus" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData SET approve_status = 'Approved', request_status = 'Approved' WHERE nRawStateDataID = #arguments.nRawStateDataID#
                    </cfquery>

                    <cfquery name="deleteRecordStatus" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData_pendingUpdate SET ynDeleted = 1 WHERE nRawStateDataID = #arguments.nRawStateDataID#
                    </cfquery>

                    
                <!--- </cfif> --->

                <cfelse>

		<cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
		UPDATE 	tblRawStateData
		SET 	<cfif ParameterExists(arguments.nStateID)>nStateID = #arguments.nStateID#,</cfif>
                <cfif ParameterExists(arguments.nRawStateDataID_parent)>nRawStateDataID_parent = #arguments.nRawStateDataID_parent#,</cfif>
                <cfif ParameterExists(arguments.txtRawStateData)>txtRawStateData = '#arguments.txtRawStateData#',</cfif>
                <cfif ParameterExists(arguments.txtWorkingData)>
                    txtWorkingData = <cfqueryparam value="#arguments.txtWorkingData#" cfsqltype="CF_SQL_VARCHAR">,
                </cfif>
                <cfif ParameterExists(arguments.txtPostmark)>txtPostmark = '#arguments.txtPostmark#',</cfif>
                <cfif ParameterExists(arguments.txtColors)>txtColors = '#arguments.txtColors#',</cfif>
                <cfif ParameterExists(arguments.txtSizes)>txtSizes = '#arguments.txtSizes#',</cfif>
                <cfif ParameterExists(arguments.txtRates)>txtRates = '#arguments.txtRates#',</cfif>
                <cfif ParameterExists(arguments.txtTerritory)>txtTerritory = '#arguments.txtTerritory#',</cfif>
                <cfif ParameterExists(arguments.txtTown)>
                    txtTown =  <cfqueryparam value="#arguments.txtTown#" cfsqltype="CF_SQL_VARCHAR">,
                </cfif>
                <cfif ParameterExists(arguments.txtTownPostmark)>
                    txtTownPostmark = <cfqueryparam value="#arguments.txtTownPostmark#" cfsqltype="CF_SQL_VARCHAR">,
                </cfif> 
                <cfif ParameterExists(arguments.txtDatesSeen)>txtDatesSeen = '#arguments.txtDatesSeen#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape = '#arguments.txtTownmarkShape#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkLettering)>txtTownmarkLettering = '#arguments.txtTownmarkLettering#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkDateFormat)>txtTownmarkDateFormat = '#arguments.txtTownmarkDateFormat#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming = '#arguments.txtTownmarkFraming#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkRateLocation)>txtTownmarkRateLocation = '#arguments.txtTownmarkRateLocation#',</cfif>
                <cfif ParameterExists(arguments.txtRatesText)>txtRatesText = '#arguments.txtRatesText#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkRateText)>txtTownmarkRateText = '#arguments.txtTownmarkRateText#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkRateValue)>txtTownmarkRateValue = '#arguments.txtTownmarkRateValue#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkColor)>txtTownmarkColor = '#arguments.txtTownmarkColor#',</cfif>
                <cfif ParameterExists(arguments.txtOther)>txtOther = '#arguments.txtOther#',</cfif>
                <cfif ParameterExists(arguments.txtValue)>txtValue = '#arguments.txtValue#',</cfif>
                <cfif ParameterExists(arguments.nWidth)>
					<cfif isNumeric(arguments.nWidth)>
						nWidth = #arguments.nWidth#,
					<cfelse>
						nWidth = NULL,
					</cfif>
                </cfif>
                <cfif ParameterExists(arguments.nHeight)>
					<cfif isNumeric(arguments.nHeight)>
						nHeight = #arguments.nHeight#,
					<cfelse>
						nHeight = NULL,
					</cfif>
                </cfif>

                <cfif ParameterExists(arguments.memNotes)>memNotes = '#arguments.memNotes#',</cfif>
                <cfif ParameterExists(arguments.ynEarliestKnownDate)>ynEarliestKnownDate = #arguments.ynEarliestKnownDate#,</cfif>
                <cfif ParameterExists(arguments.ynLatestKnownDate)>ynLatestKnownDate = #arguments.ynLatestKnownDate#,</cfif>
                <cfif ParameterExists(arguments.nEarliestUseDay)>
					<cfif isNumeric(arguments.nEarliestUseDay)>
						nEarliestUseDay = #arguments.nEarliestUseDay#,
					<cfelse>
						nEarliestUseDay = NULL,
					</cfif>
                </cfif>
                <cfif ParameterExists(arguments.txtEarliestUseMonth)>txtEarliestUseMonth = '#arguments.txtEarliestUseMonth#',</cfif>
                <cfif ParameterExists(arguments.txtEarliestUseYear)>txtEarliestUseYear = '#arguments.txtEarliestUseYear#',</cfif>
                <cfif ParameterExists(arguments.nLatestUseDay)>
					<cfif isNumeric(arguments.nLatestUseDay)>
						nLatestUseDay = #arguments.nLatestUseDay#,
					<cfelse>
						nLatestUseDay = NULL,
					</cfif>
                </cfif>
                <cfif ParameterExists(arguments.txtLatestUseMonth)>txtLatestUseMonth = '#arguments.txtLatestUseMonth#',</cfif>
                <cfif ParameterExists(arguments.txtLatestUseYear)>txtLatestUseYear = '#arguments.txtLatestUseYear#',</cfif>
                <cfif ParameterExists(arguments.ynBackstamp)>ynBackstamp = #arguments.ynBackstamp#,</cfif>
                <cfif ParameterExists(arguments.ynManuscript)>ynManuscript = #arguments.ynManuscript#,</cfif>
                <cfif ParameterExists(arguments.txtPDFPage)>txtPDFPage = '#arguments.txtPDFPage#',</cfif>
                <cfif ParameterExists(arguments.txtPublishedID)>txtPublishedID = '#arguments.txtPublishedID#',</cfif>
                <cfif ParameterExists(arguments.nEarliestUseYear)>
					<cfif isNumeric(arguments.nEarliestUseYear)>
						nEarliestUseYear = #arguments.nEarliestUseYear#,
					<cfelse>
						nEarliestUseYear = NULL,
					</cfif>
                </cfif>
                <cfif ParameterExists(arguments.nLatestUseYear)>
					<cfif isNumeric(arguments.nLatestUseYear)>
						nLatestUseYear = #arguments.nLatestUseYear#,
					<cfelse>
						nLatestUseYear = NULL,
					</cfif>
                </cfif>
                <cfif ParameterExists(arguments.ynManuscriptTownmarks)>ynManuscriptTownmarks = #arguments.ynManuscriptTownmarks#,</cfif>
                    
                <cfif ParameterExists(arguments.ynForReview)>ynForReview = #arguments.ynForReview#,</cfif>
                <cfif ParameterExists(arguments.txtReasonForReview)>txtReasonForReview = '#arguments.txtReasonForReview#',</cfif>
                <cfif ParameterExists(arguments.txtMarkedBy)>txtMarkedBy = '#arguments.txtMarkedBy#',</cfif>
                <cfif ParameterExists(arguments.dtMarkedForReview)>dtMarkedForReview = #arguments.dtMarkedForReview#,</cfif>
                 
                <cfif ParameterExists(arguments.ynDeleted)>ynDeleted = #arguments.ynDeleted#,</cfif>


                <cfif ParameterExists(arguments.dtEntered)>dtEntered = #arguments.dtEntered#,</cfif>
                <cfif ParameterExists(arguments.nImageCount)>nImageCount = #arguments.nImageCount#,</cfif>
                <cfif ParameterExists(arguments.nGroupOrder)>nGroupOrder = #arguments.nGroupOrder#,</cfif>
                request_status = 'Approved',
			    dtUpdated = #Now()# 
		WHERE 	nRawStateDataID = #arguments.nRawStateDataID# 
		</cfquery>

        
                    
        <cfif ParameterExists(arguments.ynForReview)>
            <cfif arguments.ynForReview EQ 0>
                <cfquery name="qryUpdateReview" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtReasonForReview = NULL,
                        txtMarkedBy = NULL,
                        dtMarkedForReview = NULL
                WHERE 	nRawStateDataID = #arguments.nRawStateDataID# 
                </cfquery>
            </cfif>
        </cfif>
        
        <cfif ParameterExists(arguments.txtDefaultImage)> 
            <cfif arguments.txtDefaultImage IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtDefaultImage"
                        destination     =   "#request.drivepath#\_images\markings\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "Marking-#arguments.nRawStateDataID#-1.#file.ServerFileExt#">

                <cffile action="RENAME"
                        source="#request.drivepath#\_images\markings\#file.clientfile#"
                        destination="#request.drivepath#\_images\markings\#NewFileName#">

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblRawStateData
                SET		txtDefaultImage = '#NewFileName#'
                WHERE 	nRawStateDataID = #arguments.nRawStateDataID# 
                </cfquery>
            </cfif>
        </cfif> 
                    
        <cfinvoke 	component       =    "_components.townmarkImages" 
                    method          =    "updateImageCount" 
                    RawStateDataID  =    "#arguments.nRawStateDataID#"
                    returnvariable  =    "countDone">
        </cfinvoke>

      </cfif>

     </cfif>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">

		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="MarkingInsert">
		INSERT INTO tblRawStateData (
			<cfif ParameterExists(arguments.nStateID)>nStateID,</cfif>
            <cfif ParameterExists(arguments.nRawStateDataID_parent)>nRawStateDataID_parent,</cfif>
            <cfif ParameterExists(arguments.txtRawStateData)>txtRawStateData,</cfif>
            <cfif ParameterExists(arguments.txtWorkingData)>txtWorkingData,</cfif>
            <cfif ParameterExists(arguments.txtRates)>txtRates,</cfif>
            <cfif ParameterExists(arguments.txtTerritory)>txtTerritory,</cfif>
            <cfif ParameterExists(arguments.txtTown)>txtTown,</cfif>
            <cfif ParameterExists(arguments.txtTownPostmark)>txtTownPostmark,</cfif>
            <cfif ParameterExists(arguments.txtDatesSeen)>txtDatesSeen,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkLettering)>txtTownmarkLettering,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkDateFormat)>txtTownmarkDateFormat,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkRateLocation)>txtTownmarkRateLocation,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkRateText)>txtTownmarkRateText,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkRateValue)>txtTownmarkRateValue,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkColor)>txtTownmarkColor,</cfif>
            <cfif ParameterExists(arguments.txtOther)>txtOther,</cfif>
            <cfif ParameterExists(arguments.txtValue)>txtValue,</cfif>
            ynProcessed,
            approve_status,
            request_status,
            txtUserEmail,
            <cfif ParameterExists(arguments.nWidth)>
                <cfif TRIM(arguments.nWidth) IS NOT "">
                    nWidth,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.nHeight)>
                <cfif TRIM(arguments.nHeight) IS NOT "">
                    nHeight,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.ynForReview)>ynForReview,</cfif>
            <cfif ParameterExists(arguments.memNotes)>memNotes,</cfif>
            <cfif ParameterExists(arguments.ynEarliestKnownDate)>ynEarliestKnownDate,</cfif>
            <cfif ParameterExists(arguments.ynLatestKnownDate)>ynLatestKnownDate,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseDay)>
                <cfif TRIM(arguments.nEarliestUseDay) IS NOT "">
                    nEarliestUseDay,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtEarliestUseMonth)>txtEarliestUseMonth,</cfif>
            <cfif ParameterExists(arguments.txtEarliestUseYear)>txtEarliestUseYear,</cfif>
            <cfif ParameterExists(arguments.nLatestUseDay)>
                <cfif TRIM(arguments.nLatestUseDay) IS NOT "">
                    nLatestUseDay,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtLatestUseMonth)>txtLatestUseMonth,</cfif>
            <cfif ParameterExists(arguments.txtLatestUseYear)>txtLatestUseYear,</cfif>
            <cfif ParameterExists(arguments.ynBackstamp)>ynBackstamp,</cfif>
            <cfif ParameterExists(arguments.ynManuscript)>ynManuscript,</cfif>
            <cfif ParameterExists(arguments.txtPDFPage)>txtPDFPage,</cfif>
            <cfif ParameterExists(arguments.txtPublishedID)>txtPublishedID,</cfif>
			<cfif ParameterExists(arguments.ynManuscriptTownmarks)>ynManuscriptTownmarks,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseYear)>
                <cfif TRIM(arguments.nEarliestUseYear) IS NOT "">
                    nEarliestUseYear,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.nLatestUseYear)>
                <cfif TRIM(arguments.nLatestUseYear) IS NOT "">
                    nLatestUseYear,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtPostmark)>txtPostmark,</cfif>
            <cfif ParameterExists(arguments.txtSizes)>txtSizes,</cfif>
            <cfif ParameterExists(arguments.txtReasonForReview)>txtReasonForReview,</cfif>

            
                <cfif ParameterExists(arguments.ynEmailCheck)>ynEmailCheck,</cfif>
            

            dtUpdated,
            dtEntered
		)
		VALUES (
			<cfif ParameterExists(arguments.nStateID)>#arguments.nStateID#,</cfif>
            <cfif ParameterExists(arguments.nRawStateDataID_parent)>#arguments.nRawStateDataID_parent#,</cfif>
            <cfif ParameterExists(arguments.txtRawStateData)>'#arguments.txtRawStateData#',</cfif>
            <cfif ParameterExists(arguments.txtWorkingData)>'#arguments.txtWorkingData#',</cfif>
            <cfif ParameterExists(arguments.txtRates)>'#arguments.txtRates#',</cfif>
            <cfif ParameterExists(arguments.txtTerritory)>'#arguments.txtTerritory#',</cfif>
            <cfif ParameterExists(arguments.txtTown)>'#arguments.txtTown#',</cfif>
            <cfif ParameterExists(arguments.txtTownPostmark)>'#arguments.txtTownPostmark#',</cfif>
            <cfif ParameterExists(arguments.txtDatesSeen)>'#arguments.txtDatesSeen#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkShape)>'#arguments.txtTownmarkShape#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkLettering)>'#arguments.txtTownmarkLettering#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkDateFormat)>'#arguments.txtTownmarkDateFormat#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkFraming)>'#arguments.txtTownmarkFraming#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkRateLocation)>'#arguments.txtTownmarkRateLocation#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkRateText)>'#arguments.txtTownmarkRateText#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkRateValue)>'#arguments.txtTownmarkRateValue#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkColor)>'#arguments.txtTownmarkColor#',</cfif>
            <cfif ParameterExists(arguments.txtOther)>'#arguments.txtOther#',</cfif>
            <cfif ParameterExists(arguments.txtValue)>'#arguments.txtValue#',</cfif>
              0,
              <cfif session.admin.isadmin EQ 1> 'Approved' <cfelse> 'Pending' </cfif>,
              <cfif session.admin.isadmin EQ 0> 'New Record' <cfelse> 'Approved' </cfif>,
              <cfif session.admin.isadmin EQ 0> '#session.admin.email#' <cfelse> 'null' </cfif>,

            <cfif ParameterExists(arguments.nWidth)>
                <cfif TRIM(arguments.nWidth) IS NOT "">
                    #arguments.nWidth#,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.nHeight)>
                <cfif TRIM(arguments.nHeight) IS NOT "">
                    #arguments.nHeight#,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.ynForReview)>#arguments.ynForReview#,</cfif>
            <cfif ParameterExists(arguments.memNotes)>'#arguments.memNotes#',</cfif>
            <cfif ParameterExists(arguments.ynEarliestKnownDate)>#arguments.ynEarliestKnownDate#,</cfif>
            <cfif ParameterExists(arguments.ynLatestKnownDate)>#arguments.ynLatestKnownDate#,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseDay)>
                <cfif TRIM(arguments.nEarliestUseDay) IS NOT "">
                    #arguments.nEarliestUseDay#,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtEarliestUseMonth)>'#arguments.txtEarliestUseMonth#',</cfif>
            <cfif ParameterExists(arguments.txtEarliestUseYear)>'#arguments.txtEarliestUseYear#',</cfif>
            <cfif ParameterExists(arguments.nLatestUseDay)>
                <cfif TRIM(arguments.nLatestUseDay) IS NOT "">
                    #arguments.nLatestUseDay#,
                </cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtLatestUseMonth)>'#arguments.txtLatestUseMonth#',</cfif>
            <cfif ParameterExists(arguments.txtLatestUseYear)>'#arguments.txtLatestUseYear#',</cfif>
            <cfif ParameterExists(arguments.ynBackstamp)>#arguments.ynBackstamp#,</cfif>
            <cfif ParameterExists(arguments.ynManuscript)>#arguments.ynManuscript#,</cfif>
            <cfif ParameterExists(arguments.txtPDFPage)>'#arguments.txtPDFPage#',</cfif>
            <cfif ParameterExists(arguments.txtPublishedID)>'#arguments.txtPublishedID#',</cfif>
            <cfif ParameterExists(arguments.ynManuscriptTownmarks)>#arguments.ynManuscriptTownmarks#,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseYear)>
                <cfif isNumeric(arguments.nEarliestUseYear)>
						#arguments.nEarliestUseYear#,
				</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nLatestUseYear)>
                <cfif isNumeric(arguments.nLatestUseYear)>
						#arguments.nLatestUseYear#,
				</cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtPostmark)>'#arguments.txtPostmark#',</cfif>
            <cfif ParameterExists(arguments.txtSizes)>'#arguments.txtSizes#',</cfif>
            <cfif ParameterExists(arguments.txtReasonForReview)>'#arguments.txtReasonForReview#',</cfif>

           
                <cfif ParameterExists(arguments.ynEmailCheck)>#arguments.ynEmailCheck#,</cfif>
            

			#Now()#,
            #Now()#
		)
		</cfquery>

        
        
        <cfif ParameterExists(arguments.txtDefaultImage)>
            <cfif arguments.txtDefaultImage IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtDefaultImage"
                        destination     =   "#request.drivepath#\_images\markings\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "Marking-#MarkingInsert.GeneratedKey#-1.#file.ServerFileExt#">

                <cffile action="RENAME"
                        source="#request.drivepath#\_images\markings\#file.clientfile#"
                        destination="#request.drivepath#\_images\markings\#NewFileName#">

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblRawStateData
                SET		txtDefaultImage = '#NewFileName#'
                WHERE	nRawStateDataID = #MarkingInsert.GeneratedKey#
                </cfquery>
            </cfif>
        </cfif>

        <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
          <!--- <cfif session.admin.isadmin EQ 0 >
            <cfset user_email = session.admin.email>
            
            
            <cftry>
                <cfset templateContent = fileRead(expandPath('/email-templates/recordUploadRequest.cfm'))>
                <cfmail to="#user_email#" from="admin@worldcovers.org"  subject="Record Status" type="html" 
                    server="mail13.ezhostingserver.com"
                    username="admin@worldcovers.org"
                    password="APMCmail1847!"
                    port="587" useTLS="true">
    
                    #templateContent#
    
                </cfmail>
                <cfcatch>
                    <cfdump var="#cfcatch#" abort="true">
                </cfcatch>
            </cftry>
         
        </cfif> --->
     <!--- </cfif> --->
                
		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="RawStateDataID" required="true" type="numeric" default="0">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblRawStateData
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nRawStateDataID = #arguments.RawStateDataID#
		</cfquery>

		<cfreturn true> 
	</cffunction>
            
	<!--- Duplicate Record --->
	<cffunction name="duplicateData" returntype="numeric" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">

        <cfset var qry = "">
        <cfset var qNewID = "">
            
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  RawStateDataID    =    "#arguments.RawStateDataID#" 
                  returnvariable    =    "qry">
        </cfinvoke>

        <cfif qry.RecordCount EQ 1>
            <cfquery name="qNewID" datasource="#request.worldcoversDSN#" result="MarkingInsert">
            INSERT INTO tblRawStateData (
                nRawStateDataID_parent,
                txtRawStateData,
                txtWorkingData,
                txtTown,
                txtColors,
                txtRates, 
                txtTerritory, 
                txtTownPostmark,
                txtTownmarkShape, 
                txtTownmarkLettering, 
                txtTownmarkDateFormat,  
                txtTownmarkFraming, 
                txtTownmarkRateLocation, 
                txtTownmarkRateText, 
                txtTownmarkRateValue, 
                txtPublishedID, 
                txtDefaultImage, 
                txtDatesSeen,
                txtTownmarkColor,
                txtOther,
                txtValue,
                nWidth, 
                nHeight, 
                ynForReview, 
                memNotes,
                ynEarliestKnownDate,
                ynLatestKnownDate,
                nEarliestUseDay, 
                txtEarliestUseMonth, 
                txtEarliestUseYear, 
                nLatestUseDay, 
                txtLatestUseMonth, 
                txtLatestUseYear,
                ynBackstamp,
                ynManuscript,
                nEarliestUseDay, 
                txtEarliestUseMonth, 
                txtEarliestUseYear, 
                nLatestUseDay, 
                txtLatestUseMonth, 
                txtLatestUseYear, 
                dtUpdated,
                dtEntered
            )
            VALUES (
                #qry.nRawStateDataID#,
                '#qry.txtRawStateData#',
                '#qry.txtWorkingData#',
                '#qry.txtTown#', 
                '#qry.txtColors#', 
                '#qry.txtRates#', 
                '#qry.txtTerritory#',
                '#qry.txtTownPostmark#',
                '#qry.txtTownmarkShape#',
                '#qry.txtTownmarkLettering#',
                '#qry.txtTownmarkDateFormat#',
                '#qry.txtTownmarkFraming#',
                '#qry.txtTownmarkRateLocation#',
                '#qry.txtTownmarkRateText#',
                '#qry.txtTownmarkRateValue#',
                '#qry.txtPublishedID#',
                '#qry.txtDefaultImage#',
                '#qry.txtDatesSeen#',
                '#qry.txtTownmarkColor#',
                '#qry.txtOther#',
                '#qry.txtValue#',
                #qry.nWidth#,
                #qry.nHeight#,
                #qry.ynForReview#,
                '#qry.memNotes#',
                #qry.ynEarliestKnownDate#,
                #qry.ynLatestKnownDate#,
                #qry.nEarliestUseDay#, 
                '#qry.txtEarliestUseMonth#', 
                #qry.txtEarliestUseYear#, 
                #qry.nLatestUseDay#, 
                '#qry.txtLatestUseMonth#', 
                #qry.txtLatestUseYear#, 
                #qry.ynBackstamp#,
                #qry.ynManuscript#,
                #qry.nEarliestUseDay#,
                '#qry.txtEarliestUseMonth#', 
                #qry.txtEarliestUseYear#,
                #qry.nLatestUseDay#,
                '#qry.txtLatestUseMonth#', 
                #qry.txtLatestUseYear#,
                #Now()#,
                #Now()#
            )
            </cfquery>
            
            <cfreturn MarkingInsert.GeneratedKey>
        </cfif>

		<cfreturn 0>
	</cffunction>



    

    
	<cffunction name="recordStatus" returntype="void" output="no" access="remote">

        <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
            SELECT * FROM tblRawStateData  
            WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#form.nRawStateDataID#"> 
        </cfquery>

        <cfset user_email = getApproveTitle.txtUserEmail>

        
    
        <!-- Use cfsavecontent to capture the email body -->
        <cfsavecontent variable="emailBody">
            <!DOCTYPE html>
            <html>
                <head>
                    <style>
                        body {
                            padding: 0;
                            margin: 0;
                        }
                        .mail-template {
                            background-color: #e1e1e2;
                            height: 100vh;
                        }
                        .mail-template .mail-template-container {
                            max-width: 700px;
                            margin: auto;
                            position: relative;
                        }
                        .mail-template .mail-template-header {
                            padding: 20px;
                            background-color: #5cb85c;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                        }
                        .mail-template .logo {
                            display: block;
                            width: 100%;
                        }
                        .mail-template .logo img {
                            height: auto;
                            width: auto;
                        }
                        .mail-template .mail-template-wrapper {
                            padding: 20px;
                            width: 700px;
                            position: absolute;
                            top: -50px;
                            margin-top: -50px;
                        }
                        .mail-template .mail-template-wrapper .template-footer {
                            text-align: center;
                        }
                        .mail-template .mail-template-wrapper .template-content-box {
                            border-radius: 8px;
                            background-color: #FFFFFF;
                            box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .template-content {
                            padding: 30px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .top-header {
                            padding: 20px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .template-footer {
                            padding: 20px 0;
                            background-color: #5cb85c;
                            border-bottom-left-radius: 5px;
                            border-bottom-right-radius: 5px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .template-footer p {
                            margin: 0px;
                            color: #fff;
                        }
                        p {
                            margin-top: 0;
                            margin-bottom: 1rem;
                            color: #000;
                        }
                        .top-header .checked-logo {
                            margin-top: 30px;
                            display: block;
                            width: 100%;
                            text-align: center;
                        }
                        .top-header .checked-logo img {
                            height: 100px;
                            width: 100px;
                            border-radius: 50%;
                            filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);
                        }
                    </style>
                </head>
                <body>
                    <div class="mail-template">
                        <div class="mail-template-header" style="display: flex;align-items: center;justify-content: center;text-align:center;">
                            <div class="logo">
                                <img src="https://www.worldcovers.org/email-templates/logo.png" alt="logo">
                            </div>
                        </div>
                        <div class="mail-template-container">
                            <div class="mail-template-wrapper" style="margin-top: -50px;">
                                <div class="template-content-box">
                                    <div class="top-header">
                                        <div class="checked-logo">
                                            <img src="https://www.worldcovers.org/email-templates/icon.png" alt="checked" style="filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);">
                                        </div>
                                    </div>
                                    <div class="template-content">
                                        <p>Dear User, </p>
                                        <p>Your following Record has been <cfoutput>#getApproveTitle.approve_status#</cfoutput>.</p>
                                        <p><strong>Postmark:</strong> <cfoutput>#getApproveTitle.txtTownPostmark#</cfoutput>.</p>
                                        <cfif getApproveTitle.approve_status EQ 'Approved' >
                                            <!--- https://www.worldcovers.org/markingsadmin/markings/details/?RawStateDataID --->
                                        <p>https://www.worldcovers.org/marking-details/?ID=<cfoutput>#getApproveTitle.nRawStateDataID#</cfoutput></p>
                                        </cfif>
                                        <p>Regards,</p>
                                        <p>Worldcovers</p>
                                    </div>
                                    <div class="template-footer">
                                        <p>© 2024 Worldcovers. All rights reserved.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </body>
            </html>
        </cfsavecontent>
    
        <!-- Send email using cfmail -->
        <cfmail to="#user_email#" 
                from="admin@worldcovers.org" 
                subject="Record Status" 
                type="html" 
                server="mail13.ezhostingserver.com"
                username="admin@worldcovers.org"
                password="APMCmail1847!"
                port="587" 
                useTLS="true">
    
            <!-- Include the template content directly -->
            #emailBody#
    
        </cfmail>
    <!--- <cfdump var="test" abort="true"> --->
    </cffunction>






    <cffunction name="requestForStatus" returntype="void" output="no" access="remote">

        <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
            SELECT * FROM tblRawStateData  
            WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#form.nRawStateDataID#"> 
            AND ynDeleted = 0
        </cfquery>

            <cfset user_email = session.admin.email>
    
        <!-- Use cfsavecontent to capture the email body -->
        <cfsavecontent variable="emailBody">
            <!DOCTYPE html>
            <html>
                <head>
                    <style>
                        body {
                            padding: 0;
                            margin: 0;
                        }
                        .mail-template {
                            background-color: #e1e1e2;
                            height: 100vh;
                        }
                        .mail-template .mail-template-container {
                            max-width: 700px;
                            margin: auto;
                            position: relative;
                        }
                        .mail-template .mail-template-header {
                            padding: 20px;
                            background-color: #5cb85c;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                        }
                        .mail-template .logo {
                            display: block;
                            width: 100%;
                        }
                        .mail-template .logo img {
                            height: auto;
                            width: auto;
                        }
                        .mail-template .mail-template-wrapper {
                            padding: 20px;
                            width: 700px;
                            position: absolute;
                            top: -50px;
                            margin-top: -50px;
                        }
                        .mail-template .mail-template-wrapper .template-footer {
                            text-align: center;
                        }
                        .mail-template .mail-template-wrapper .template-content-box {
                            border-radius: 8px;
                            background-color: #FFFFFF;
                            box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .template-content {
                            padding: 30px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .top-header {
                            padding: 20px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .template-footer {
                            padding: 20px 0;
                            background-color: #5cb85c;
                            border-bottom-left-radius: 5px;
                            border-bottom-right-radius: 5px;
                        }
                        .mail-template .mail-template-wrapper .template-content-box .template-footer p {
                            margin: 0px;
                            color: #fff;
                        }
                        p {
                            margin-top: 0;
                            margin-bottom: 1rem;
                            color: #000;
                        }
                        .top-header .checked-logo {
                            margin-top: 30px;
                            display: block;
                            width: 100%;
                            text-align: center;
                        }
                        .top-header .checked-logo img {
                            height: 100px;
                            width: 100px;
                            border-radius: 50%;
                            filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);
                        }
                    </style>
                </head>
                <body>
                    <div class="mail-template">
                        <div class="mail-template-header" style="display: flex;align-items: center;justify-content: center;text-align:center;">
                            <div class="logo">
                                <img src="https://www.worldcovers.org/email-templates/logo.png" alt="logo">
                            </div>
                        </div>
                        <div class="mail-template-container">
                            <div class="mail-template-wrapper" style="margin-top: -50px;">
                                <div class="template-content-box">
                                    <div class="top-header">
                                        <div class="checked-logo">
                                            <img src="https://www.worldcovers.org/email-templates/icon.png" alt="checked" style="filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);">
                                        </div>
                                    </div>
                                    <div class="template-content">
                                        <p>Dear User, </p>
                                        <p>Your request for <cfoutput>#getApproveTitle.request_status#</cfoutput> has been submitted for review. After the review process, you will be notified about the record status via email.</p>
                                        <p><strong>Postmark:</strong> <cfoutput>#getApproveTitle.txtTownPostmark#</cfoutput>.</p>
                                        <!--- https://www.worldcovers.org/markingsadmin/markings/details/?RawStateDataID --->
                                        <p>https://www.worldcovers.org/marking-details/?ID=<cfoutput>#getApproveTitle.nRawStateDataID#</cfoutput></p>
                                                            
                                        <p>Regards,</p>
                                        <p>Worldcovers</p>
                                    </div>
                                    <div class="template-footer">
                                        <p>© 2024 Worldcovers. All rights reserved.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </body>
            </html>
        </cfsavecontent>
    
        <!-- Send email using cfmail -->
        <cfmail to="#user_email#" 
                from="admin@worldcovers.org" 
                subject="Record Status" 
                type="html" 
                server="mail13.ezhostingserver.com"
                username="admin@worldcovers.org"
                password="APMCmail1847!"
                port="587" 
                useTLS="true">
    
            <!-- Include the template content directly -->
            #emailBody#
    
        </cfmail>
    <!--- <cfdump var="test" abort="true"> --->
    </cffunction>

    <cffunction name="getSubmitterandApprover" returntype="struct" output="no" access="remote">
       
        <cfargument name="recordId" required="false" default="0">

        <cfset stakeHolders = {
            'submitterFullName': "NA",
            'approverFullName': "NA"
        }>
        <cfquery name="getRecord" datasource="#request.worldcoversDSN#" >
            SELECT submitterId,approverId FROM tblRawStateData where NRAWSTATEDATAID = #arguments.recordId#;
        </cfquery>

        <cfif getRecord.recordCount>

            <cfif getRecord.SUBMITTERID NEQ "" AND getRecord.SUBMITTERID NEQ 0>
                <cfquery name="clientData" datasource="#request.worldcoversDSN#">
                    SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS FULL_NAME  from tblClients where id = #getRecord.SUBMITTERID#;
                </cfquery>
                <cfset stakeHolders.submitterFullName = clientData.FULL_NAME>
            </cfif>

            <cfif getRecord.approverId NEQ "" AND getRecord.approverId NEQ 0>
                <cfquery name="adminData" datasource="#request.worldcoversDSN#">
                    select CONCAT(TXTFIRSTNAME, ' ', TXTLASTNAME) AS FULL_NAME from tblUsers where nUserID = #getRecord.approverId#;
                </cfquery>
                
                <cfset stakeHolders.submitterFullName = clientData.FULL_NAME>
                <cfset stakeHolders.approverFullName = adminData.FULL_NAME> 
            </cfif>
        </cfif>
        <cfreturn stakeHolders> 
    </cffunction>
</cfcomponent> 