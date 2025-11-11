<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nCoverID) AS totalCovers
        FROM    tblCovers
		WHERE 	ynDeleted = 0
		</cfquery>

		<cfreturn qry.totalCovers> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="UserID" required="false" type="numeric" default="0">
        <cfargument name="CoverID" required="false" type="numeric" default="0">
        <cfargument name="CoverKeyID" required="false" type="string" default="">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		c.nCoverID, c.nUserID, c.txtCoverKeyID, c.txtStateAbv, c.txtTerritory, c.txtTown, c.txtTownmarkShape, 
                    c.txtLettering, c.memASCCText, c.memNotes, c.txtTownmarkFraming, c.txtDateFormat, 
                    c.txtRate, c.txtRateText, c.txtSecondRate, c.nWidth, c.nHeight, c.txtColor, 
                    c.nEarliestUseDay, c.nEarliestUseMonth, c.nEarliestUseYear, 
                    c.nLatestUseDay, c.nLatestUseMonth, c.nLatestUseYear, 
                    c.memOtherChar, c.nEstimatedValue, c.txtPublishedID, c.txtDefaultImage, 
                    c.nOrder, c.ynActive, c.ynDeleted, c.dtEntered, c.dtUpdated, 
                    u.txtFirstName, u.txtLastName
        FROM        tblCovers c, tblUsers u
        WHERE		c.nUserID = u.nUserID
        AND         c.ynDeleted = 0
		<cfif arguments.ActiveOnly EQ 1>
			AND 	c.ynActive = 1
		</cfif>
        <cfif arguments.CoverID NEQ 0>
        AND			c.nCoverID = #arguments.CoverID#
		</cfif>
        <cfif arguments.UserID NEQ 0>
        AND			c.nUserID = #arguments.UserID#
		</cfif>
        <cfif arguments.CoverKeyID IS NOT "">
        AND			c.txtCoverKeyID = '#arguments.CoverKeyID#'
		</cfif>
		ORDER BY	c.ynActive DESC, c.txtStateAbv
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblCovers
		SET 	<cfif ParameterExists(arguments.nUserID)>nUserID = #arguments.nUserID#,</cfif>
                <cfif ParameterExists(arguments.txtCoverKeyID)>txtCoverKeyID = '#arguments.txtCoverKeyID#',</cfif>
                <cfif ParameterExists(arguments.txtStateAbv)>txtStateAbv = '#arguments.txtStateAbv#',</cfif>
                <cfif ParameterExists(arguments.txtTerritory)>txtTerritory = '#arguments.txtTerritory#',</cfif>
                <cfif ParameterExists(arguments.txtTown)>txtTown = '#arguments.txtTown#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape = '#arguments.txtTownmarkShape#',</cfif>
                <cfif ParameterExists(arguments.txtLettering)>txtLettering = '#arguments.txtLettering#',</cfif>
                <cfif ParameterExists(arguments.memASCCText)>memASCCText = '#arguments.memASCCText#',</cfif>
                <cfif ParameterExists(arguments.memNotes)>memNotes = '#arguments.memNotes#',</cfif>
                <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming = '#arguments.txtTownmarkFraming#',</cfif>
                <cfif ParameterExists(arguments.txtDateFormat)>txtDateFormat = '#arguments.txtDateFormat#',</cfif>
                <cfif ParameterExists(arguments.txtRate)>txtRate = '#arguments.txtRate#',</cfif>
                <cfif ParameterExists(arguments.txtRateText)>txtRateText = '#arguments.txtRateText#',</cfif>
                <cfif ParameterExists(arguments.txtSecondRate)>txtSecondRate = '#arguments.txtSecondRate#',</cfif>
                <cfif ParameterExists(arguments.nWidth)>
                    <cfif isNumeric(arguments.nWidth)>nWidth = #arguments.nWidth#,<cfelse>nWidth = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.nHeight)>
                    <cfif isNumeric(arguments.nHeight)>nHeight = #arguments.nHeight#,<cfelse>nHeight = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.txtColor)>txtColor = '#arguments.txtColor#',</cfif>
                <cfif ParameterExists(arguments.nEarliestUseDay)>
                    <cfif isNumeric(arguments.nEarliestUseDay)>nEarliestUseDay = #arguments.nEarliestUseDay#,<cfelse>nEarliestUseDay = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.nEarliestUseMonth)>
                    <cfif isNumeric(arguments.nEarliestUseMonth)>nEarliestUseMonth = #arguments.nEarliestUseMonth#,<cfelse>nEarliestUseMonth = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.nEarliestUseYear)>
                    <cfif isNumeric(arguments.nEarliestUseYear)>nEarliestUseYear = #arguments.nEarliestUseYear#,<cfelse>nEarliestUseYear = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.nLatestUseDay)>
                    <cfif isNumeric(arguments.nLatestUseDay)>nLatestUseDay = #arguments.nLatestUseDay#,<cfelse>nLatestUseDay = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.nLatestUseMonth)>
                    <cfif isNumeric(arguments.nLatestUseMonth)>nLatestUseMonth = #arguments.nLatestUseMonth#,<cfelse>nLatestUseMonth = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.nLatestUseYear)>
                    <cfif isNumeric(arguments.nLatestUseYear)>nLatestUseYear = #arguments.nLatestUseYear#,<cfelse>nLatestUseYear = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.memOtherChar)>memOtherChar = '#arguments.memOtherChar#',</cfif>
                <cfif ParameterExists(arguments.nEstimatedValue)>
                    <cfif isNumeric(arguments.nEstimatedValue)>nEstimatedValue = #arguments.nEstimatedValue#,<cfelse>nEstimatedValue = NULL,</cfif>
                </cfif> 
                <cfif ParameterExists(arguments.txtPublishedID)>txtPublishedID = '#arguments.txtPublishedID#',</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nCoverID = #arguments.nCoverID# 
		</cfquery>
                    
        <cfif arguments.ynRemoveImage1 EQ 1>
            <cfquery datasource="#request.worldcoversDSN#"> 
            UPDATE	tblCovers
            SET		txtDefaultImage = ''
            WHERE 	nCoverID = #arguments.nCoverID# 
            </cfquery>
        </cfif>
                    
        <cfif ParameterExists(arguments.txtDefaultImage)>
            <cfif arguments.txtDefaultImage IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtDefaultImage"
                        destination     =   "#request.drivepath#\_images\covers\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "Cover-#arguments.nCoverID#-1.#file.ServerFileExt#">

                <cffile action="RENAME"
                        source="#request.drivepath#\_images\covers\#file.clientfile#"
                        destination="#request.drivepath#\_images\covers\#NewFileName#">

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblCovers
                SET		txtDefaultImage = '#NewFileName#'
                WHERE	nCoverID = #arguments.nCoverID#
                </cfquery>
            </cfif>
        </cfif>
                    
		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var local.newKey = "">
            
        <cfinvoke 	component       =    "_components.util" 
                    method          =    "generateUniqueKey" 
                    returnvariable  =    "local.newKey">
        </cfinvoke> 
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="CoverInsert">
		INSERT INTO tblCovers (
			<cfif ParameterExists(arguments.nUserID)>nUserID,</cfif> 
            <cfif ParameterExists(arguments.txtCoverKeyID)>txtCoverKeyID,</cfif>
            <cfif ParameterExists(arguments.txtStateAbv)>txtStateAbv,</cfif>
            <cfif ParameterExists(arguments.txtTerritory)>txtTerritory,</cfif>
            <cfif ParameterExists(arguments.txtTown)>txtTown,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkShape)>txtTownmarkShape,</cfif>
            <cfif ParameterExists(arguments.txtLettering)>txtLettering,</cfif>
            <cfif ParameterExists(arguments.memASCCText)>memASCCText,</cfif>
            <cfif ParameterExists(arguments.memNotes)>memNotes,</cfif>
            <cfif ParameterExists(arguments.txtTownmarkFraming)>txtTownmarkFraming,</cfif>
            <cfif ParameterExists(arguments.txtDateFormat)>txtDateFormat,</cfif>
            <cfif ParameterExists(arguments.txtRate)>txtRate,</cfif>
            <cfif ParameterExists(arguments.txtRateText)>txtRateText,</cfif>
            <cfif ParameterExists(arguments.txtSecondRate)>txtSecondRate,</cfif>
            <cfif ParameterExists(arguments.txtTown)>nWidth,</cfif>
            <cfif ParameterExists(arguments.nHeight)>nHeight,</cfif>
            <cfif ParameterExists(arguments.txtColor)>txtColor,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseDay)>nEarliestUseDay,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseMonth)>nEarliestUseMonth,</cfif>
            <cfif ParameterExists(arguments.nEarliestUseYear)>nEarliestUseYear,</cfif>
            <cfif ParameterExists(arguments.nLatestUseDay)>nLatestUseDay,</cfif>
            <cfif ParameterExists(arguments.nLatestUseMonth)>nLatestUseMonth,</cfif>
            <cfif ParameterExists(arguments.nLatestUseYear)>nLatestUseYear,</cfif>
            <cfif ParameterExists(arguments.memOtherChar)>memOtherChar,</cfif>
            <cfif ParameterExists(arguments.nEstimatedValue)>nEstimatedValue,</cfif>
            <cfif ParameterExists(arguments.txtPublishedID)>txtPublishedID,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
			dtUpdated,
            dtEntered
		)
		VALUES (
			<cfif ParameterExists(arguments.nUserID)>#arguments.nUserID#,</cfif>
            <cfif ParameterExists(arguments.txtCoverKeyID)>'#arguments.txtCoverKeyID#',</cfif>
            <cfif ParameterExists(arguments.txtStateAbv)>'#arguments.txtStateAbv#',</cfif>
            <cfif ParameterExists(arguments.txtTerritory)>'#arguments.txtTerritory#',</cfif>
            <cfif ParameterExists(arguments.txtTown)>'#arguments.txtTown#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkShape)>'#arguments.txtTownmarkShape#',</cfif>
            <cfif ParameterExists(arguments.txtLettering)>'#arguments.txtLettering#',</cfif>
            <cfif ParameterExists(arguments.memASCCText)>'#arguments.memASCCText#',</cfif>
            <cfif ParameterExists(arguments.memNotes)>'#arguments.memNotes#',</cfif>
            <cfif ParameterExists(arguments.txtTownmarkFraming)>'#arguments.txtTownmarkFraming#',</cfif>
            <cfif ParameterExists(arguments.txtDateFormat)>'#arguments.txtDateFormat#',</cfif>
            <cfif ParameterExists(arguments.txtRate)>'#arguments.txtRate#',</cfif>
            <cfif ParameterExists(arguments.txtRateText)>'#arguments.txtRateText#',</cfif>
            <cfif ParameterExists(arguments.txtSecondRate)>'#arguments.txtSecondRate#',</cfif>
            <cfif ParameterExists(arguments.nWidth)>
                <cfif isNumeric(arguments.nWidth)>#arguments.nWidth#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nHeight)>
                <cfif isNumeric(arguments.nHeight)>#arguments.nHeight#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtColor)>'#arguments.txtColor#',</cfif>
            <cfif ParameterExists(arguments.nEarliestUseDay)>
                <cfif isNumeric(arguments.nEarliestUseDay)>#arguments.nEarliestUseDay#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nEarliestUseMonth)>
                <cfif isNumeric(arguments.nEarliestUseMonth)>#arguments.nEarliestUseMonth#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nEarliestUseYear)>
                <cfif isNumeric(arguments.nEarliestUseYear)>#arguments.nEarliestUseYear#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nLatestUseDay)>
                <cfif isNumeric(arguments.nLatestUseDay)>#arguments.nLatestUseDay#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nLatestUseMonth)>
                <cfif isNumeric(arguments.nLatestUseMonth)>#arguments.nLatestUseMonth#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.nLatestUseYear)>
                <cfif isNumeric(arguments.nLatestUseYear)>#arguments.nLatestUseYear#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.memOtherChar)>'#arguments.memOtherChar#',</cfif>
            <cfif ParameterExists(arguments.nEstimatedValue)>
                <cfif isNumeric(arguments.nEstimatedValue)>#arguments.nEstimatedValue#,<cfelse>NULL,</cfif>
            </cfif>
            <cfif ParameterExists(arguments.txtPublishedID)>'#arguments.txtPublishedID#',</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery>
                
        <cfif ParameterExists(arguments.txtDefaultImage)>
            <cfif arguments.txtDefaultImage IS NOT "">
                <cffile action          =   "UPLOAD"
                        filefield       =   "txtDefaultImage"
                        destination     =   "#request.drivepath#\_images\covers\"
                        nameconflict    =   "OVERWRITE">

                <!--- Rename Image --->
                <cfset NewFileName = "Cover-#CoverInsert.GeneratedKey#-1.#file.ServerFileExt#">

                <cffile action="RENAME"
                        source="#request.drivepath#\_images\covers\#file.clientfile#"
                        destination="#request.drivepath#\_images\covers\#NewFileName#">

                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblCovers
                SET		txtDefaultImage = '#NewFileName#'
                WHERE	nCoverID = #CoverInsert.GeneratedKey#
                </cfquery>
            </cfif>
        </cfif>

		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="CoverID" required="true" type="numeric" default="0">
        <cfargument name="CoverKeyID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblCovers
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nCoverID = '#arguments.CoverID#'
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 