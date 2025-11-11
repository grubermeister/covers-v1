<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>

	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="StateID" required="false" type="numeric" default="0">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nStateID, txtState, txtStateAbv, nMarkings, txtImageDirectory, 
                    txtFilename, txtPDF, memCleanHTML, memManuscriptHTML, ynCompleted, 
                    ynDeleted, ynActive, dtEntered, dtUpdated
        FROM        tblStates
        WHERE		ynActive = 1
        <cfif arguments.StateID NEQ 0>
        AND			nStateID = #arguments.StateID#
		</cfif>
		ORDER BY	txtState
        </cfquery>
        
		<cfreturn qry> 
	</cffunction> 

	<!--- Get List With Count --->
	<cffunction name="getListWithCount" returntype="query" output="no">
        <cfset var qry = "">

        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		s.nStateID, s.txtState, s.txtStateAbv, s.nMarkings, s.txtFilename, 
                    s.txtPDF, s.memCleanHTML, s.memManuscriptHTML, s.ynCompleted, 
                    s.ynDeleted, s.ynActive, s.dtEntered, s.dtUpdated, 
                        (SELECT COUNT(m.nRawStateDataID)
                        FROM 	tblRawStateData m
                        WHERE 	m.ynDeleted = 0
                        AND     m.nStateID = s.nStateID) AS TotalMarkings
        FROM        tblStates s
        WHERE		s.ynActive = 1
		ORDER BY	s.txtState
        </cfquery>

		<cfreturn qry> 
	</cffunction> 
    
    <!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblStates
		SET 	<cfif ParameterExists(arguments.txtState)>txtState = '#arguments.txtState#',</cfif>
                <cfif ParameterExists(arguments.txtStateAbv)>txtStateAbv = '#arguments.txtStateAbv#',</cfif>
                <cfif ParameterExists(arguments.memCleanHTML)>memCleanHTML = '#arguments.memCleanHTML#',</cfif>
                <cfif ParameterExists(arguments.memManuscriptHTML)>memManuscriptHTML = '#arguments.memManuscriptHTML#',</cfif>
                <cfif ParameterExists(arguments.txtImageDirectory)>txtImageDirectory = '#arguments.txtImageDirectory#',</cfif>
                <cfif ParameterExists(arguments.ynCompleted)>ynCompleted = #arguments.ynCompleted#,</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
                <cfif ParameterExists(arguments.ynDeleted)>ynDeleted = #arguments.ynDeleted#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nStateID = #arguments.nStateID# 
		</cfquery>
  
        <cfif arguments.ynRemoveFile EQ 1>
            <cfquery datasource="#request.worldcoversDSN#"> 
            UPDATE	tblStates
            SET		txtFilename = ''
            WHERE 	nStateID = #arguments.nStateID#
            </cfquery>
        </cfif>

        <cfif ParameterExists(arguments.txtFilename)>
            <cfif arguments.txtFilename IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtFilename"
                        destination     =   "#request.drivepath#\_data\states\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "#arguments.txtState#.#file.ServerFileExt#">

                <cfif NewFileName IS NOT file.clientfile>
                    <cffile action      =    "RENAME"
                            source      =    "#request.drivepath#\_data\states\#file.clientfile#"
                            destination =    "#request.drivepath#\_data\states\#NewFileName#">
                </cfif>

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblStates
                SET		txtFilename = '#NewFileName#'
                WHERE 	nStateID = #arguments.nStateID#
                </cfquery>
            </cfif>
        </cfif>

        <cfif ParameterExists(arguments.txtPDF)>
            <cfif arguments.txtPDF IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtPDF"
                        destination     =   "#request.drivepath#\_data\states\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "#arguments.txtState#.#file.ServerFileExt#">

                <cfif NewFileName IS NOT file.clientfile>
                    <cffile action      =    "RENAME"
                            source      =    "#request.drivepath#\_data\states\#file.clientfile#"
                            destination =    "#request.drivepath#\_data\states\#NewFileName#">
                </cfif>

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblStates
                SET		txtPDF = '#NewFileName#'
                WHERE 	nStateID = #arguments.nStateID#
                </cfquery>
            </cfif>
        </cfif>

		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="StateInsert">
		INSERT INTO tblStates (
			<cfif ParameterExists(arguments.txtState)>txtState,</cfif>
            <cfif ParameterExists(arguments.txtStateAbv)>txtStateAbv,</cfif>
            <cfif ParameterExists(arguments.memCleanHTML)>memCleanHTML,</cfif>
            <cfif ParameterExists(arguments.memManuscriptHTML)>memManuscriptHTML,</cfif>
            <cfif ParameterExists(arguments.txtImageDirectory)>txtImageDirectory,</cfif>
            <cfif ParameterExists(arguments.ynCompleted)>ynCompleted,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
            <cfif ParameterExists(arguments.ynDeleted)>ynDeleted,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
			<cfif ParameterExists(arguments.txtState)>'#arguments.txtState#',</cfif>
            <cfif ParameterExists(arguments.txtStateAbv)>'#arguments.txtStateAbv#',</cfif>
            <cfif ParameterExists(arguments.memCleanHTML)>'#arguments.memCleanHTML#',</cfif>
            <cfif ParameterExists(arguments.memManuscriptHTML)>'#arguments.memManuscriptHTML#',</cfif>
            <cfif ParameterExists(arguments.txtImageDirectory)>'#arguments.txtImageDirectory#',</cfif>
            <cfif ParameterExists(arguments.ynCompleted)>#arguments.ynCompleted#,</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
            <cfif ParameterExists(arguments.ynDeleted)>#arguments.ynDeleted#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
        <!--- 
        <cfset TheDirectory = request.drivepath & '_images\markings\' & txtImageDirectory & '\'>

        <cfif DirectoryExists('#TheDirectory#') EQ FALSE>
            <cfdirectory action="create" directory="#TheDirectory#">
        </cfif>
        --->
                
        <cfif ParameterExists(arguments.txtFilename)>
            <cfif arguments.txtFilename IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtFilename"
                        destination     =   "#request.drivepath#\_data\states\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "#arguments.txtState#.#file.ServerFileExt#">

                <cfif NewFileName IS NOT file.clientfile>
                    <cffile action      =    "RENAME"
                            source      =    "#request.drivepath#\_data\states\#file.clientfile#"
                            destination =    "#request.drivepath#\_data\states\#NewFileName#">
                </cfif>

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblStates
                SET		txtFilename = '#NewFileName#'
                WHERE 	nStateID = #arguments.nStateID#
                </cfquery>
            </cfif>
        </cfif>

        <cfif ParameterExists(arguments.txtPDF)>
            <cfif arguments.txtPDF IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtPDF"
                        destination     =   "#request.drivepath#\_data\states\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "#arguments.txtState#.#file.ServerFileExt#">

                <cfif NewFileName IS NOT file.clientfile>
                    <cffile action      =    "RENAME"
                            source      =    "#request.drivepath#\_data\states\#file.clientfile#"
                            destination =    "#request.drivepath#\_data\states\#NewFileName#">
                </cfif>

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblStates
                SET		txtPDF = '#NewFileName#'
                WHERE 	nStateID = #arguments.nStateID#
                </cfquery>
            </cfif>
        </cfif>

		<cfreturn true>
	</cffunction>

	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="StateID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblStates
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nStateID = #arguments.StateID#
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 