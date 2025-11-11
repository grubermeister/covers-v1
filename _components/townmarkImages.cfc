<cfcomponent output="yes">
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
    </cffunction>
    
    <cffunction name="UploadMissingImage" access="remote" output="yes" returnformat="JSON">
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
            SELECT 	COUNT(nTownmarkImageID) AS totalItems
            FROM    tblTownmarkImages
            WHERE 	ynDeleted = 0
            </cfquery>
    
            <cfreturn form.test> 
    </cffunction>

    <cffunction name="UploadMissingImageeeeee" access="remote" returntype="string">
        <cfargument name="file" type="string" required="false">
        <cfargument name="comment" type="string" required="false">
        <cfargument name="submitterName" type="string" required="false">
        <cfargument name="submitterEmail" type="string" required="false">
    

        <cfdump var="#file#" abort="true">
        <!-- Check if required fields are present -->
        <cfif not structKeyExists(arguments, "file") or not structKeyExists(arguments, "comment") or not structKeyExists(arguments, "submitterName") or not structKeyExists(arguments, "submitterEmail")>
            <cfreturn "Missing required fields">
        </cfif>
    
        <cftry>
            <!--- Handle file upload using cffile --->
            <cffile action="UPLOAD"
                fileField="file" <!--- Use the correct form field name --->
                destination="#request.drivepath#\_images\markings\connecticut" 
                allowedExtensions=".png,.jpg,.jpeg"
                nameconflict="OVERWRITE"
                result="fileUploaded"
                >
    
            <!--- Additional processing logic if needed --->
            <!--- You can access form fields using arguments.comment, arguments.submitterName, arguments.submitterEmail --->
            
            <cfset uploadSuccess = true>
        <cfcatch>
            <!--- Handle upload error --->
            <cfset uploadSuccess = false>
            <cfdump var="#cfcatch#" abort="true">
        </cfcatch>
        </cftry>
        <cfdump var="#fileUploaded#" abort="true">
        <cfif uploadSuccess>
            <cfreturn 'true'> <!--- Return a success message or any other response as needed --->
        <cfelse>
            <cfreturn 'Upload failed'> <!--- Return an error message or handle as needed --->
        </cfif>
    </cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfargument name="RawStateDataID" required="false" type="numeric" default="0">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkImageID) AS totalItems
        FROM    tblTownmarkImages
		WHERE 	ynDeleted = 0
        AND     nRawStateDataID = #arguments.RawStateDataID#
		</cfquery>

		<cfreturn qry.totalItems> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
        <cfargument name="TownmarkImageID" required="false" type="numeric" default="0">
        <cfargument name="RawStateDataID" required="false" type="numeric" default="0">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		nTownmarkImageID, nRawStateDataID, txtFilename, txtView, txtDetails, ynMainImage, 
                    nOrder, ynActive, ynDeleted, dtEntered, submitterEmail, submitterName, dtUpdated,imageStatus
        FROM        tblTownmarkImages
        WHERE		ynDeleted = 0
        -- <cfif session.admin.isadmin NEQ 1>
        -- AND         imageStatus != 'Pending'
        -- </cfif>
		<cfif arguments.ActiveOnly EQ 1>
			AND 	ynActive = 1
		</cfif>
        <cfif arguments.TownmarkImageID NEQ 0>
        AND			nTownmarkImageID = #arguments.TownmarkImageID#
		</cfif>
        <cfif arguments.RawStateDataID NEQ 0>
        AND			nRawStateDataID = #arguments.RawStateDataID#
		</cfif>
		ORDER BY	ynMainImage
        </cfquery>

		<cfreturn qry> 
	</cffunction> 
            
	<!--- Update Record --->
	<cffunction name="updateData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="false" type="numeric" default="0">
        <cfargument name="stateDirectory" required="false" type="string" default="">

        <cfset var qry = "">
        <cfset var qryGetFileName = "">
        <cfset var data = structNew()>
        <cfset data.errorMessage = "">
            
        <cfif arguments.ynMainImage EQ 1>
            <!--- clear all --->
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblTownmarkImages
            SET 	ynMainImage = 0
            WHERE 	nRawStateDataID = #arguments.nRawStateDataID#
            </cfquery>
            
            <!--- update main table filename --->
            <cfquery name="qryGetFileName" datasource="#request.worldcoversDSN#">
            SELECT 	txtFilename
            FROM 	tblTownmarkImages
            WHERE 	nTownmarkImageID = #arguments.nTownmarkImageID#
            </cfquery>
            
            <cfquery datasource="#request.worldcoversDSN#"> 
            UPDATE	tblRawStateData
            SET		txtDefaultImage = '#qryGetFileName.txtFilename#'
            WHERE 	nRawStateDataID = #arguments.nRawStateDataID# 
            </cfquery> 
        </cfif>

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkImages
		SET 	<cfif ParameterExists(arguments.txtView)>txtView = '#arguments.txtView#',</cfif>
                <cfif ParameterExists(arguments.txtDetails)>txtDetails = '#arguments.txtDetails#',</cfif>
                <cfif ParameterExists(arguments.ynMainImage)>ynMainImage = #arguments.ynMainImage#,</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nTownmarkImageID = #arguments.nTownmarkImageID# 
		</cfquery>
            
        <cfinvoke 	component       =    "_components.townmarkImages" 
                    method          =    "updateImageCount" 
                    RawStateDataID  =    "#arguments.nRawStateDataID#"
                    returnvariable  =    "countDone">
        </cfinvoke>

		<cfreturn data> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="struct" output="no">
        <cfargument name="RawStateDataID" required="false" type="numeric" default="0">
        <cfargument name="stateDirectory" required="false" type="string" default="">

        

        <cfset var qry = "">
        <cfset var getMaxOrder = "">
        <cfset var data = structNew()>
        <cfset data.errorMessage = "">
        <cfset data.imageOrder = 1>
        <cfset data.NewFileName = "">
            
        <!--- Calculate the next nOrder value --->
		<cfquery name="getMaxOrder" datasource="#request.worldcoversDSN#" maxrows="1">
		SELECT 	    nOrder
		FROM	    tblTownmarkImages
        WHERE       ynDeleted = 0
        AND         nRawStateDataID = #arguments.nRawStateDataID#
        ORDER BY    nOrder DESC
		</cfquery> 
            
        <cfif getMaxOrder.RecordCount EQ 1>
            <cfset data.imageOrder = getMaxOrder.nOrder + 1>
        </cfif>
            
        <cfif arguments.ynMainImage EQ 1>
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblTownmarkImages
            SET 	ynMainImage = 0
            WHERE 	nRawStateDataID = #arguments.nRawStateDataID#
            </cfquery>
        </cfif>
        
        <cftry>

            

		<cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
		INSERT INTO tblTownmarkImages (
            <cfif ParameterExists(arguments.nRawStateDataID)>nRawStateDataID,</cfif>
            <cfif ParameterExists(arguments.txtView)>txtView,</cfif>
            <cfif ParameterExists(arguments.txtDetails)>txtDetails,</cfif>
            <cfif ParameterExists(arguments.ynMainImage)>ynMainImage,</cfif>
            <cfif ParameterExists(arguments.ynActive)>ynActive,</cfif>
            
                <cfif ParameterExists(arguments.ynEmailCheck)>ynEmailCheck,</cfif>
                
            nOrder,
            imageStatus,
            submitterEmail,
            submitterName,
            dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.nRawStateDataID)>#arguments.nRawStateDataID#,</cfif>
            <cfif ParameterExists(arguments.txtView)>'#arguments.txtView#',</cfif>
            <cfif ParameterExists(arguments.txtDetails)>'#arguments.txtDetails#',</cfif>
            <cfif ParameterExists(arguments.ynMainImage)>#arguments.ynMainImage#,</cfif>
            <cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>

           
              <cfif ParameterExists(arguments.ynEmailCheck)>#arguments.ynEmailCheck#,</cfif>
            
            
            #data.imageOrder#,
            <cfif session.admin.isadmin EQ 1> 'Approved' <cfelse> 'Pending' </cfif>, 
            <cfif session.admin.isadmin EQ 0> '#session.admin.email#' <cfelse> 'null' </cfif>, 
            <cfif session.admin.isadmin EQ 0> '#session.admin.name#' <cfelse> 'null' </cfif>, 
            #Now()#,
            #Now()#
		)
		</cfquery>



        <cfcatch>
            <cfdump var="#cfcatch#" abort="true">
        </cfcatch>
        </cftry>

        <cfif session.admin.isadmin EQ 0>
            <cfquery name="changeRecordStatus" datasource="#request.worldcoversDSN#" >
                UPDATE tblRawStateData SET  request_status = 'New Image' WHERE nRawStateDataID = #arguments.nRawStateDataID#;
            </cfquery>

            
                    
         <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                <!--- <cfset user_email = session.admin.email>
                <cftry>
                    <cfset templateContent = fileRead(expandPath('/email-templates/uploadRequest.cfm'))>
                    <cfmail to="#user_email#"
                        from="admin@worldcovers.org" 
                        subject="Record Status" 
                        type="html"                      
                        server="mail13.ezhostingserver.com"
                        username="admin@worldcovers.org"
                        password="APMCmail1847!"
                        port="587" useTLS="true">

                        #templateContent#

                    </cfmail>
                    <cfcatch>
                        <cfdump var="#cfcatch#" abort="true">
                    </cfcatch>
                </cftry> --->
            <!--- </cfif> --->

        </cfif>
            
		<cfquery name="NewItem" datasource="#request.worldcoversDSN#">
		SELECT 	MAX(nTownmarkImageID) AS NewItemNo
		FROM	tblTownmarkImages 
		</cfquery>
            
		<cfif arguments.txtFilename IS NOT ""> 
            <cftry>
                <cffile action             =    "UPLOAD"
                        filefield          =    "txtFilename"
                        destination        =    "#request.drivepath#\_images\markings\_temp" 
                        allowedExtensions  =    ".png,.jpg,.jpeg"
                        nameconflict       =    "OVERWRITE">
                <cfcatch type="Any">
                    <cfset data.errorMessage = "Error Uploading Image. Only png, jpg, and jpeg files are accepted">

                    <cfquery name="updateFilename" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblTownmarkImages
                    SET 	ynDeleted = 1
                    WHERE 	nTownmarkImageID = #NewItem.NewItemNo#
                    </cfquery> 
                        
                    <cfreturn data> 
                 </cfcatch>
            </cftry>

            <cfset data.NewFileName = "Marking-#arguments.nRawStateDataID#-#NewItem.NewItemNo#.#file.ServerFileExt#">

            <cffile action         =    "RENAME"
                    source         =    "#request.drivepath#\_images\markings\_temp\#file.clientfile#"
                    destination    =    "#request.drivepath#\_images\markings\_temp\#data.NewFileName#">

            <cffile action         =    "MOVE"
                    source         =    "#request.drivepath#\_images\markings\_temp\#data.NewFileName#"
                    destination    =    "#request.drivepath#\_images\markings\#arguments.stateDirectory#\"
                    nameconflict   =    "OVERWRITE">

            <cfquery name="updateFilename" datasource="#request.worldcoversDSN#">
            UPDATE 	tblTownmarkImages
            SET 	txtFilename = '#data.NewFileName#'
            WHERE 	nTownmarkImageID = #NewItem.NewItemNo#
            </cfquery> 
                
            <cfif getMaxOrder.RecordCount EQ 0 OR arguments.ynMainImage EQ 1>
                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblTownmarkImages
                SET 	ynMainImage = 1
                WHERE 	nTownmarkImageID = #NewItem.NewItemNo#
                </cfquery>  
                
                <cfquery datasource="#request.worldcoversDSN#"> 
                UPDATE	tblRawStateData
                SET		txtDefaultImage = '#data.NewFileName#'
                WHERE 	nRawStateDataID = #arguments.nRawStateDataID# 
                </cfquery> 
            </cfif>
		</cfif>
                
        <cfinvoke 	component       =    "_components.townmarkImages" 
                    method          =    "updateImageCount" 
                    RawStateDataID  =    "#arguments.nRawStateDataID#"
                    returnvariable  =    "countDone">
        </cfinvoke>

        
        
        <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>
            <cfset recipientEmail = "#arguments.nRawStateDataID#">
            <cfset emailSubject = "Request for Upload Image">

            <cftry>
                <!--- Call the custom email function --->
                <cfset emailSend(recipient=recipientEmail, subject=emailSubject)>
                <cfcatch>
                    <cfdump var="#cfcatch#" abort="true">
                </cfcatch>
            </cftry>
        </cfif>
            
		<cfreturn data> 
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="struct" output="no">
        <cfargument name="TownmarkImageID" required="true" type="numeric" default="0">
        <cfargument name="RawStateDataID" required="false" type="numeric" default="0">
        <cfargument name="EmailCheck" required="false" type="numeric" default="0">

        
            
        <cfset var qry = "">
        <cfset var ImageInfo = "">
        <cfset var getNew = "">
        <cfset var data = structNew()>
        <cfset data.errorMessage = "">
            
        <cfinvoke component         =    "_components.townmarkImages" 
                  method            =    "getList" 
                  TownmarkImageID   =    "#arguments.TownmarkImageID#" 
                  returnvariable    =    "ImageInfo">
        </cfinvoke>

        <cfquery name="getImageData" datasource="#request.worldcoversDSN#" >
            SELECT * FROM tblTownmarkImages WHERE  ynDeleted = 0 AND nRawStateDataID = #arguments.RawStateDataID# and nTownmarkImageID = #arguments.TownmarkImageID#
        </cfquery>

        

        <cfquery name="getdataStatus" datasource="#request.worldcoversDSN#" >
            SELECT * FROM tblRawStateData WHERE  ynDeleted = 0 AND nRawStateDataID = #arguments.RawStateDataID#
        </cfquery>

            <cfif session.admin.isadmin EQ 0 >
         <!--- <cfdump var="#getImageData.ynMainImage#" abort="true"> --->

          <cfif getImageData.imageStatus  EQ 'Approved'>
             <cfquery name="qry" datasource="#request.worldcoversDSN#" result="itemInsert">
                INSERT INTO tblTownmarkImages_pendingUpdate (
                    nRawStateDataID,
                    txtView,
                    txtDetails,
                    ynMainImage,
                    ynActive,
                    nTownmarkImageID,
                    nOrder,
                    ynDeleted,
                    txtFilename,
                    submitterEmail,
                    imageStatus,
                    ynEmailCheck,
                    dtUpdated,
                    dtEntered
                )
                VALUES (
                    #getImageData.nRawStateDataID#,
                    '#getImageData.txtView#',
                    '#getImageData.txtDetails#',
                    #getImageData.ynMainImage#,
                    #getImageData.ynActive#,
                    #getImageData.nTownmarkImageID#,
                    #getImageData.nOrder#,
                    0,
                    '#getImageData.txtFilename#',
                    '#session.admin.email#',
                     'Pending',
                     <cfif getImageData.ynEmailCheck EQ '' >
                        0,
                        <cfelse>
                            #getImageData.ynEmailCheck#,
                     </cfif>
                        
                    #Now()#,
                    #Now()#
                )
                </cfquery>
                    
                    <cfquery name="changeImageStatus" datasource="#request.worldcoversDSN#" >
                        UPDATE tblTownmarkImages SET imageStatus = 'Deleting' WHERE nRawStateDataID = #arguments.RawStateDataID# and nTownmarkImageID = #arguments.TownmarkImageID# and ynDeleted = 0
                    </cfquery>

                    <cfquery name="changeStatus" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData SET request_status = 'Image Delete' WHERE nRawStateDataID = #arguments.RawStateDataID#;
                    </cfquery>

                   

                <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>
                    <!--- <cfset user_email = session.admin.email >
                    <cftry>
                        <cfset templateContent = fileRead(expandPath('/email-templates/deleteRequest.cfm'))>

                        <cfmail to="#user_email#"
                            from="admin@worldcovers.org" 
                            subject="Record Status" 
                            type="html"                      
                            server="mail13.ezhostingserver.com"
                            username="admin@worldcovers.org"
                            password="APMCmail1847!"
                            port="587" useTLS="true">

                            #templateContent#

                        </cfmail>
                        <cfcatch>
                            <cfdump var="#cfcatch#" abort="true">
                        </cfcatch>
                    </cftry> --->

                    <cfset recipientEmail = "#arguments.RawStateDataID#">
                    <cfset emailSubject = "Request for Delete Image">

                    <cftry>
                        <!--- Call the custom email function --->
                        <cfset requestForDelete(recipient=recipientEmail, subject=emailSubject)>
                        <cfcatch>
                            <cfdump var="#cfcatch#" abort="true">
                        </cfcatch>
                    </cftry>

                </cfif>


                <cfelse>
                    
                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                        UPDATE 	tblTownmarkImages SET 	ynDeleted = 1, dtUpdated = #Now()#
                        WHERE 	nTownmarkImageID = #arguments.TownmarkImageID#
                    </cfquery>


         </cfif>        

            <cfelse>

               <cfif getImageData.imageStatus NEQ 'Approved' >



                <cfquery name="getCheckValue" datasource="#request.worldcoversDSN#" >
                    SELECT * FROM tblTownmarkImages WHERE  nRawStateDataID = #arguments.RawStateDataID# and nTownmarkImageID = #arguments.TownmarkImageID#
                </cfquery>

                <cfif cgi.REMOTE_ADDR eq '110.39.156.90'>
                    <cfset user_email = getImageData.submitterEmail>
                     <cfif getCheckValue.ynEmailCheck EQ 1 and user_email NEQ '' >
                        <!--- <cftry>
                            <cfset templateContent = fileRead(expandPath('/email-templates/deleteImage.cfm'))>
                            <cfmail to="#user_email#"
                                from="admin@worldcovers.org" 
                                subject="Record Status" 
                                type="html"                      
                                server="mail13.ezhostingserver.com"
                                username="admin@worldcovers.org"
                                password="APMCmail1847!"
                                port="587" useTLS="true">
        
                                #templateContent#
        
                            </cfmail>
                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry> --->
                        <cfset recipientEmail = "#arguments.RawStateDataID#">
                        <cfset emailSubject = "Delete Record">
                

                        <cftry>
                            
                            <cfset deleteImage(recipient=recipientEmail, subject=emailSubject)>
                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry>


                  </cfif>
                </cfif>



                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblTownmarkImages
                    SET 	ynDeleted = 1,
                            dtUpdated = #Now()#
                    WHERE 	nTownmarkImageID = #arguments.TownmarkImageID#
                </cfquery>

                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                        UPDATE 	tblTownmarkImages_pendingUpdate
                        SET 	ynDeleted = 1,
                                dtUpdated = #Now()#
                        WHERE 	nTownmarkImageID = #arguments.TownmarkImageID#
                    </cfquery>

                <cfif ImageInfo.ynMainImage EQ 1>
                    <!--- Clear Default Image field in Markings table  --->
                    <cfquery datasource="#request.worldcoversDSN#">
                    UPDATE	tblRawStateData
                    SET		txtDefaultImage = ''
                    WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
                    </cfquery>
                    
                    <!--- If deleted image was main image, set first image as main image --->
                    <cfquery name="getNew" datasource="#request.worldcoversDSN#" maxrows="1">
                    SELECT  nTownmarkImageID, txtFilename
                    FROM    tblTownmarkImages 
                    WHERE   ynDeleted = 0
                    AND     nTownmarkImageID <> #arguments.TownmarkImageID# 
                    AND     nRawStateDataID = #arguments.RawStateDataID# 
                    </cfquery>
                    
                    <cfif getNew.recordCount NEQ 0>    
                        <cfquery name="qry" datasource="#request.worldcoversDSN#">
                        UPDATE 	tblTownmarkImages
                        SET 	ynMainImage = 1,
                                dtUpdated = #Now()#
                        WHERE 	nTownmarkImageID = #getNew.nTownmarkImageID#
                        </cfquery>   
                        
                        <cfquery datasource="#request.worldcoversDSN#">
                        UPDATE	tblRawStateData
                        SET		txtDefaultImage = '#getNew.txtFilename#'
                        WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
                        </cfquery> 

                        

                    </cfif>
                </cfif>

                <cfquery name="countPendingImages" datasource="#request.worldcoversDSN#">
                SELECT COUNT(*) AS pendingImageCount FROM tblTownmarkImages WHERE nRawStateDataID = #arguments.RawStateDataID# AND ynDeleted = 0 AND imageStatus != 'Approved'
               </cfquery>

                <cfif countPendingImages.pendingImageCount EQ 0 and getdataStatus.approve_status EQ 'Approved' >

                    <cfquery name="delImg" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData SET request_status = 'Image Deleted' WHERE nRawStateDataID = #arguments.RawStateDataID#
                    </cfquery>

                <cfelseif countPendingImages.pendingImageCount EQ 0 and getdataStatus.approve_status NEQ 'Approved' >
                    <cfquery name="delImg" datasource="#request.worldcoversDSN#" >
                        UPDATE tblRawStateData SET request_status = 'Check Record' WHERE nRawStateDataID = #arguments.RawStateDataID#
                    </cfquery>

                    <cfelse>
                        <cfquery name="delImg" datasource="#request.worldcoversDSN#" >
                            UPDATE tblRawStateData SET request_status = 'Check Images' WHERE nRawStateDataID = #arguments.RawStateDataID#
                        </cfquery>

                </cfif>
                

               

            
               <cfelse>

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblTownmarkImages
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nTownmarkImageID = #arguments.TownmarkImageID#
		</cfquery>            
            
        <cfif ImageInfo.ynMainImage EQ 1>
            <!--- Clear Default Image field in Markings table  --->
            <cfquery datasource="#request.worldcoversDSN#">
            UPDATE	tblRawStateData
            SET		txtDefaultImage = ''
            WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
            </cfquery>
            
            <!--- If deleted image was main image, set first image as main image --->
            <cfquery name="getNew" datasource="#request.worldcoversDSN#" maxrows="1">
            SELECT  nTownmarkImageID, txtFilename
            FROM    tblTownmarkImages 
            WHERE   ynDeleted = 0
            AND     nTownmarkImageID <> #arguments.TownmarkImageID# 
            AND     nRawStateDataID = #arguments.RawStateDataID# 
            </cfquery>
            
            <cfif getNew.recordCount NEQ 0>    
                <cfquery name="qry" datasource="#request.worldcoversDSN#">
                UPDATE 	tblTownmarkImages
                SET 	ynMainImage = 1,
                        dtUpdated = #Now()#
                WHERE 	nTownmarkImageID = #getNew.nTownmarkImageID#
                </cfquery>   
                
                <cfquery datasource="#request.worldcoversDSN#">
                UPDATE	tblRawStateData
                SET		txtDefaultImage = '#getNew.txtFilename#'
                WHERE 	nRawStateDataID = #arguments.RawStateDataID# 
                </cfquery> 
            </cfif>

            

                <cfif getImageData.imageStatus EQ 'Pending'>
                    <cfif getdataStatus.approve_status EQ 'Pending'>
                        <cfquery name="changeRequestStatus" datasource="#request.worldcoversDSN#">
                            UPDATE tblRawStateData SET request_status = '#getdataStatus.request_status#' WHERE nRawStateDataID = #arguments.RawStateDataID# 
                        </cfquery>
                        <cfelse>
                            <cfif countPendingImages.pendingImageCount EQ 0 and getdataStatus.approve_status EQ 'Approved' >
                                <cfquery name="changeRequestStatus" datasource="#request.worldcoversDSN#">
                                    UPDATE tblRawStateData SET request_status = 'Approved' WHERE nRawStateDataID = #arguments.RawStateDataID# 
                                </cfquery>
                                <cfelse>
                                    <cfquery name="changeRequestStatus" datasource="#request.worldcoversDSN#">
                                        UPDATE tblRawStateData SET request_status = '#getdataStatus.request_status#' WHERE nRawStateDataID = #arguments.RawStateDataID# 
                                    </cfquery>
                                </cfif>
                    </cfif>
                </cfif>

        </cfif>


    </cfif>

    </cfif>

    

		<cfreturn data>
	</cffunction>
                
	<!--- Update Image Count --->
	<cffunction name="updateImageCount" returntype="boolean" output="no">
        <cfargument name="RawStateDataID" required="true" type="numeric" default="0">

        <cfset var qry = "">
        <cfset var qryUpdate = ""> 

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nTownmarkImageID) AS totalItems
        FROM    tblTownmarkImages
		WHERE 	ynDeleted = 0
        AND     nRawStateDataID = #arguments.RawStateDataID#
		</cfquery>
            
        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
        UPDATE 	tblRawStateData
        SET 	nImageCount = #qry.totalItems#,
                dtUpdated = #Now()#
        WHERE 	nRawStateDataID = #arguments.RawStateDataID#
        </cfquery>

		<cfreturn true> 
	</cffunction>
                
	<!--- Reorder Data: Up ---> 
	<cffunction name="moveUp" returntype="boolean" output="no">
		<cfargument name="nTownmarkImageID" required="true" type="numeric" default="0">
        <cfargument name="nRawStateDataID" required="true" type="numeric" default="0">
		
		<cfset var qry = "">
		<cfset var Counter = 0>
		<cfset var ItemList = "">
		<cfset var ItemCount = 0>
		<cfset var FirstItem = 0>
		<cfset var LastItem = 0>
		<cfset var ItemsPosition = "">
		<cfset var NewItemList = "">
		<cfset var NewPosition = "">
		
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT		nTownmarkImageID, nOrder
		FROM 		tblTownmarkImages
		WHERE		ynActive = 1
		AND			ynDeleted = 0
        AND         nRawStateDataID = #arguments.nRawStateDataID#
		ORDER BY	nOrder
		</cfquery>
		
		<!--- Find beginning and end --->
		<cfset ItemList = ValueList(qry.nTownmarkImageID)>
		<cfset ItemCount = ListLen(ItemList)>
		<cfset FirstItem = ListFirst(ItemList)>
		<cfset LastItem = ListLast(ItemList)>
		
		<cfif arguments.nTownmarkImageID NEQ FirstItem>
			<cfset ItemsPosition = ListFind(ItemList, arguments.nTownmarkImageID)>
			<cfset NewItemList = ListDeleteAt(ItemList, ItemsPosition)>
			<cfset NewPosition = ItemsPosition - 1>	
			<cfset NewItemList = ListInsertAt(NewItemList, NewPosition, arguments.nTownmarkImageID)>
			
			<cfloop list="#NewItemList#" index="adder">
				<cfset Counter = Counter + 1>
			
				<cfquery datasource="#request.worldcoversDSN#">
				UPDATE 	tblTownmarkImages
				SET		nOrder = #Counter#
				WHERE 	nTownmarkImageID = #adder#
				</cfquery>
			</cfloop>
		</cfif> 
		
		<cfreturn true>
	</cffunction>
    
	<!--- Reorder Data: Down --->
	<cffunction name="moveDown" returntype="boolean" output="no">
		<cfargument name="nTownmarkImageID" required="true" type="numeric" default="0">
        <cfargument name="nRawStateDataID" required="true" type="numeric" default="0">
		
		<cfset var qry = "">
		<cfset var Counter = 0>
		<cfset var ItemList = ""> 
		<cfset var ItemCount = 0>
		<cfset var FirstItem = 0>
		<cfset var LastItem = 0>
		<cfset var ItemsPosition = "">
		<cfset var NewItemList = "">
		<cfset var NewPosition = "">
		
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT		nTownmarkImageID, nOrder
		FROM 		tblTownmarkImages
		WHERE		ynActive = 1
		AND			ynDeleted = 0
        AND         nRawStateDataID = #arguments.nRawStateDataID#
		ORDER BY	nOrder
		</cfquery>

		<!--- Find beginning and end --->
		<cfset ItemList = ValueList(qry.nTownmarkImageID)>
		<cfset ItemCount = ListLen(ItemList)>
		<cfset FirstItem = ListFirst(ItemList)>
		<cfset LastItem = ListLast(ItemList)>
		
		<cfif arguments.nTownmarkImageID NEQ LastItem>
			<cfset ItemsPosition = ListFind(ItemList, arguments.nTownmarkImageID)>
			
			<cfset NewItemList = ListDeleteAt(ItemList, ItemsPosition)>
			<cfset NewPosition = ItemsPosition + 1>
			
			<cfif NewPosition gt ListLen(NewItemList)>
				<cfset NewItemList = ListAppend(NewItemList, arguments.nTownmarkImageID)>
			<cfelse>
				<cfset NewItemList = ListInsertAt(NewItemList, NewPosition, arguments.nTownmarkImageID)>
			</cfif>	
			
			<cfloop list="#NewItemList#" index="adder">
				<cfset Counter = Counter + 1>
			
				<cfquery datasource="#request.worldcoversDSN#">
				UPDATE 	tblTownmarkImages
				SET		nOrder = #Counter#
				WHERE 	nTownmarkImageID = #adder#
				</cfquery>
			</cfloop>
		</cfif>
		
		<cfreturn true>
	</cffunction>



    
        <cffunction name="approveImage" returntype="any" output="no">

            <cfquery name="getRecordStatus" datasource="#request.worldcoversDSN#" >
                SELECT * FROM tblRawStateData WHERE nRawStateDataID = #RawStateDataID# and ynDeleted = 0
            </cfquery>
            
            <cfquery name="getImageStatus" datasource="#request.worldcoversDSN#" >
                SELECT * FROM tblTownmarkImages WHERE nRawStateDataID = #RawStateDataID# and ynDeleted = 0 and imageStatus = 'Pending'
            </cfquery>

            <!--- <cfdump var="#getRecordStatus.request_status#" abort="true"> --->

            <cfquery name="getCheckedValue" datasource="#request.worldcoversDSN#" >
                SELECT TOP 1 * FROM tblTownmarkImages_pendingUpdate WHERE nRawStateDataID = #arguments.RawStateDataID# and nTownmarkImageID = #arguments.TownmarkImageID# ORDER BY id DESC
            </cfquery>
                
            <cfset checkImageValue = getCheckedValue.ynEmailCheck >

            <cfset user_email = getImageStatus.submitterEmail>

              <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                <cfif (getImageStatus.ynEmailCheck EQ 1) OR (checkImageValue EQ 1)>
                    <cftry>
                        <cfif getImageStatus.ynEmailCheck EQ 1 >
                            <cfset user_email = getImageStatus.submitterEmail>
                        <cfelseif checkImageValue EQ 1 >
                            <cfset user_email = getCheckedValue.submitterEmail>
                        <cfelse>

                        </cfif>

                        <cfif user_email NEQ '' >

                        <!--- <cfset templateContent = fileRead(expandPath('/email-templates/approveImage.cfm'))>
                        
                        <cfmail to="#user_email#"
                            from="admin@worldcovers.org" 
                            subject="Record Status" 
                            type="html"                      
                            server="mail13.ezhostingserver.com"
                            username="admin@worldcovers.org"
                            password="APMCmail1847!"
                            port="587" useTLS="true">

                            #templateContent#

                        </cfmail> --->

                        <cfset recipientEmail = "#RawStateDataID#">
                        <cfset emailSubject = "Image Approved">
                        
        
                        <cftry>
                            <!--- Call the custom email function --->
                            <cfset approvedImage(recipient=recipientEmail, subject=emailSubject)>
                            <cfcatch>
                                <cfdump var="#cfcatch#" abort="true">
                            </cfcatch>
                        </cftry>

                        </cfif>

                        <cfcatch>
                            <cfdump var="#cfcatch#" abort="true">
                        </cfcatch>
                    </cftry>
              </cfif>
            <!--- </cfif> --->


            
            <cfquery name="approveImageStatus" datasource="#request.worldcoversDSN#" >
                UPDATE tblTownmarkImages SET imageStatus = 'Approved' WHERE nRawStateDataID = #RawStateDataID# and nTownmarkImageID = #TownmarkImageID# and ynDeleted = 0
            </cfquery>

            <cfquery name="getImageData" datasource="#request.worldcoversDSN#"  result="tempImageDel" >
                SELECT TOP 1 * FROM tblTownmarkImages_pendingUpdate WHERE  ynDeleted = 0 AND nRawStateDataID = #arguments.RawStateDataID# and nTownmarkImageID = #arguments.TownmarkImageID# ORDER BY id DESC
            </cfquery>
                
            <cfif tempImageDel.RECORDCOUNT EQ 1>
                <cfquery name="deleteImageRecord" datasource="#request.worldcoversDSN#" >
                    UPDATE tblTownmarkImages_pendingUpdate SET ynDeleted = 1 WHERE nRawStateDataID = #arguments.RawStateDataID# and nTownmarkImageID = #arguments.TownmarkImageID#
                </cfquery>
            </cfif>

            <cfquery name="countPendingImages" datasource="#request.worldcoversDSN#">
                SELECT COUNT(*) AS pendingImageCount FROM tblTownmarkImages WHERE nRawStateDataID = #arguments.RawStateDataID# AND ynDeleted = 0 AND imageStatus != 'Approved'
            </cfquery>

            <cfif getRecordStatus.approve_status EQ 'Pending' >
                <cfquery name="updateRequestStatus" datasource="#request.worldcoversDSN#" >
                    UPDATE tblRawStateData SET request_status = '#getRecordStatus.request_status#' WHERE nRawStateDataID = #arguments.RawStateDataID# and ynDeleted = 0
                </cfquery>
                <cfelse>

                    <cfif countPendingImages.pendingImageCount EQ 0 and getRecordStatus.approve_status EQ 'Approved' >
                        <cfquery name="updateRequestStatus" datasource="#request.worldcoversDSN#" >
                            UPDATE tblRawStateData SET request_status = 'Approved' WHERE nRawStateDataID = #arguments.RawStateDataID# and ynDeleted = 0
                        </cfquery>

                        
                        <cfelse>
                            <cfquery name="RequestStatusforUpdate" datasource="#request.worldcoversDSN#" >
                                UPDATE tblRawStateData SET request_status = 'Check Images' WHERE nRawStateDataID = #arguments.RawStateDataID# and ynDeleted = 0
                            </cfquery>
                    </cfif>
            </cfif>

            
           
          
            
          
        </cffunction>


        <cffunction name="emailSend" returntype="void" output="no" access="remote">

           
            
            <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
                SELECT * FROM tblTownmarkImages  
                WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#form.nRawStateDataID#"> and imageStatus = 'Pending'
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
                                background-color: ##e1e1e2;
                                height: 100vh;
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
                                            <p>Your request for Upload image has been submitted for review. After the review process, you will be notified about the record status via email.</p>
                                            <!--- https://www.worldcovers.org/markingsadmin/markings/list-images/image-admin/?ID= --->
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
        
        </cffunction>


        <cffunction name="requestForDelete" returntype="void" output="no" access="remote">

            <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
                SELECT * FROM tblTownmarkImages  
                WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#getImageData.nRawStateDataID#"> and imageStatus = 'Deleting'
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
                                background-color: ##e1e1e2;
                                height: 100vh;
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
                                            <p>Your request for Delete image has been submitted for review. After the review process, you will be notified about the record status via email.</p>
                                            <!--- https://www.worldcovers.org/markingsadmin/markings/list-images/image-admin/?ID= --->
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
        
        </cffunction>


        <cffunction name="deleteImage" returntype="void" output="no" access="remote">

            
          
            <cfquery name="getRecordID" datasource="#request.worldcoversDSN#">
                SELECT * FROM tblTownmarkImages  
                WHERE nRawStateDataID = #url.ID# and imageStatus != 'Approved'
                AND ynDeleted = 0
            </cfquery>
            
           <cfset user_email = getRecordID.submitterEmail>
          
            
        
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
                                background-color: ##e1e1e2;
                                height: 100vh;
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
                                            <p>Your record Image has been Deleted.</p>
                                            <!--- https://www.worldcovers.org/markingsadmin/markings/list-images/image-admin/?ID= --->
                                            <p>https://www.worldcovers.org/marking-details/?ID=<cfoutput>#getRecordID.nRawStateDataID#</cfoutput></p>
    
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
        
        </cffunction>


        <cffunction name="approvedImage" returntype="void" output="no" access="remote">

            
          
            <cfquery name="getRecordID" datasource="#request.worldcoversDSN#">
                SELECT * FROM tblTownmarkImages  
                WHERE nRawStateDataID = #url.ID# and imageStatus != 'Approved'
                AND ynDeleted = 0
            </cfquery>
            
           <cfset user_email = getRecordID.submitterEmail>
          
            
        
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
                                background-color: ##e1e1e2;
                                height: 100vh;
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
                                            <p>Your record Image has been Approved.</p>
                                            <!--- https://www.worldcovers.org/markingsadmin/markings/list-images/image-admin/?ID= --->
                                            <p>https://www.worldcovers.org/marking-details/?ID=<cfoutput>#getRecordID.nRawStateDataID#</cfoutput></p>
    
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
        
        </cffunction>










    
                
</cfcomponent> 