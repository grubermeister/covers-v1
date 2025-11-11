
<cfcomponent output="yes">
    <cffunction name="init" access="public" returntype="any">
		<cfreturn this>
    </cffunction>

    <cffunction name="up" access="remote" output="yes" returnformat="JSON">
        
        <!--- Handle file upload using cffile --->
        
        <cfif isDefined('form.pdf') and form.pdf neq 'undefined'>
           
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
            AND         nRawStateDataID = #form.RECORDID#
            ORDER BY    nOrder DESC
            </cfquery> 

            <cfif getMaxOrder.RecordCount EQ 1>
                <cfset data.imageOrder = getMaxOrder.nOrder + 1>
            </cfif>

            <cfquery name="getImageData" datasource="#request.worldcoversDSN#" result="getImageres" >
                SELECT * FROM tblTownmarkImages WHERE  ynDeleted = 0 AND nRawStateDataID = #form.RECORDID# and ynMainImage = 1
            </cfquery>

            <cfif getImageres.RECORDCOUNT NEQ 0 >
                <cfif form.ynMainImage EQ 1>
                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblTownmarkImages
                    SET 	ynMainImage = 0
                    WHERE 	nRawStateDataID = #form.RECORDID#
                    </cfquery>
                </cfif>
            </cfif>

              

            <cfquery name="adddata" datasource="#request.worldcoversDSN#" result="itemInsert">
                INSERT INTO tblTownmarkImages (
                    nRawStateDataID,
                    txtView,
                    txtDetails,
                    ynMainImage,
                    ynActive,
                    nOrder,
                    imageStatus,
                    submitterName,
                    submitterEmail,
                    ynEmailCheck,
                    dtUpdated,
                    dtEntered
                )
                VALUES (
                    #form.RECORDID#,
                    '#form.txtView#',
                    '#form.comment#',
                    #form.ynMainImage#,
                    1,
                    #data.imageOrder#,
                    'Pending',
                    '#form.submitterName#', 
                    '#form.submitterEmail#',
                    #form.ynEmailCheckbox#,
                    #Now()#,
                    #Now()#
                )
                </cfquery>

             <cfquery name="changeRecordStatus" datasource="#request.worldcoversDSN#" >
                UPDATE tblRawStateData SET  request_status = 'New Image' WHERE nRawStateDataID = #form.RECORDID#;
             </cfquery>


                <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
                    <cfset user_email = form.submitterEmail>
                    <cftry>
                        <cfset templateContent = fileRead(expandPath('/email-templates/uploadRequest.cfm'))>
                        <cfmail to="#user_email#"
                            from="admin@worldcovers.org" 
                            subject="Record Status" 
                            type="html"                      
                            server="mail.example.com"
                            username="admin@worldcovers.org"
                            password="somepassword"
                            port="587" useTLS="true">

                            #templateContent#

                        </cfmail>
                        <cfcatch>
                            <cfdump var="#cfcatch#" abort="true">
                        </cfcatch>
                    </cftry>
                </cfif>


            <cfquery name="NewItem" datasource="#request.worldcoversDSN#">
                SELECT 	MAX(nTownmarkImageID) AS NewItemNo
                FROM	tblTownmarkImages 
            </cfquery>

           <cftry>
                    <cffile action             =    "UPLOAD"
                            filefield          =    "pdf"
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

                <cfset data.NewFileName = "Marking-#form.RECORDID#-#NewItem.NewItemNo#.#file.ServerFileExt#">

                

                <cffile action         =    "RENAME"
                        source         =    "#request.drivepath#\_images\markings\_temp\#file.clientfile#"
                        destination    =    "#request.drivepath#\_images\markings\_temp\#data.NewFileName#">

                <cffile action         =    "MOVE"
                        source         =    "#request.drivepath#\_images\markings\_temp\#data.NewFileName#"
                        destination    =    "#request.drivepath#\_images\markings\#form.stateName#\"
                        nameconflict   =    "OVERWRITE">

                <cfquery name="updateFilename" datasource="#request.worldcoversDSN#">
                UPDATE 	tblTownmarkImages
                SET 	txtFilename = '#data.NewFileName#'
                WHERE 	nTownmarkImageID = #NewItem.NewItemNo#
                </cfquery> 
                    
                <cfif getMaxOrder.RecordCount EQ 0 OR form.ynMainImage EQ 1>
                    <cfquery name="qry" datasource="#request.worldcoversDSN#">
                    UPDATE 	tblTownmarkImages
                    SET 	ynMainImage = 1
                    WHERE 	nTownmarkImageID = #NewItem.NewItemNo#
                    </cfquery>  
                    
                    <cfquery datasource="#request.worldcoversDSN#"> 
                    UPDATE	tblRawStateData
                    SET		txtDefaultImage = '#data.NewFileName#'
                    WHERE 	nRawStateDataID = #form.RECORDID# 
                    </cfquery> 
                </cfif>
            
                    
            <cfinvoke 	component       =    "_components.townmarkImages" 
                        method          =    "updateImageCount" 
                        RawStateDataID  =    "#form.RECORDID#"
                        returnvariable  =    "countDone">
            </cfinvoke>

            

            <cfreturn data> 
        </cfif>
    


    </cffunction>


    <cffunction name="addUnlisteddata" access="remote" output="yes">
         <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
        <cfdump var="#form#" abort="true">
        </cfif> --->

        <cfif isDefined("form.ynEmailCheck")>
            
            <cfset ynEmailCheck = form.ynEmailCheck>
        <cfelse>
            
            <cfset ynEmailCheck = 0>
        </cfif>

        <cfquery name="getorginalData" datasource="#request.worldcoversDSN#" >
            SELECT * FROM tblRawStateData WHERE nRawStateDataID = #form.nRawStateDataID# and ynDeleted = 0
        </cfquery>

        <!--- <cfdump var="#form#" abort="true"> --->

        <cfquery name="addunlistdata" datasource="#request.worldcoversDSN#">

            INSERT INTO tblRawStateData_pendingUpdate(
                
                txtPostmark,
                txtTerritory,
                
                txtTownmarkDateFormat,
                txtSizes,
                txtTownmarkLettering,
                txtTownmarkFraming,
                txtRates,
                txtTownmarkRateLocation,
                txtTownmarkRateText,
                txtTownmarkRateValue,
                ynManuscript,
                ynBackstamp,
                txtOther,
                ynManuscriptTownmarks,
                txtReasonForReview,
                memNotes,
                nImageCount,
                txtEarliestUseYear,
                txtLatestUseYear,
                nGroupOrder,


                
                nRawStateDataID,
                nStateID,
                txtDatesSeen,
                txtTownPostmark,
                txtTownmarkShape,
                approve_status,
                ynDeleted,
                ynForReview,
                nEarliestUseDay,
                txtEarliestUseMonth,
                nEarliestUseYear,
                nLatestUseDay,
                txtLatestUseMonth,
                nLatestUseYear,
                txtTown,
                txtTownmarkColor,
                txtUserEmail,
                request_status,
                ynEmailCheck,
                
                dtUpdated,
                dtEntered
                
            )
            VALUES(

            '#getorginalData.txtPostmark#',
            '#getorginalData.txtTerritory#',
            
            '#getorginalData.txtTownmarkDateFormat#',
            '#getorginalData.txtSizes#',
            '#getorginalData.txtTownmarkLettering#',
            '#getorginalData.txtTownmarkFraming#',
            '#getorginalData.txtRates#',
            '#getorginalData.txtTownmarkRateLocation#',
            '#getorginalData.txtTownmarkRateText#',
            '#getorginalData.txtTownmarkRateValue#',
            '#getorginalData.ynManuscript#',
            '#getorginalData.ynBackstamp#',
            '#getorginalData.txtOther#',
            '#getorginalData.ynManuscriptTownmarks#',
            '#getorginalData.txtReasonForReview#',
            '#getorginalData.memNotes#',
            '#getorginalData.nImageCount#',
            '#getorginalData.txtEarliestUseYear#',
            '#getorginalData.txtLatestUseYear#',
            '#getorginalData.nGroupOrder#',



                #form.nRawStateDataID#,
                #form.nStateID#,
                '#form.txtDatesSeen#',
                '#form.txtTownPostmark#',
                '#form.txtTownmarkShape#',
                'Pending',
                0,
                1,

                <cfif form.nEarliestUseDay EQ  '' >
                    Null,
                    <cfelse>
                #form.nEarliestUseDay#,
                </cfif>

                
                  '#form.txtEarliestUseMonth#',

               <cfif form.nEarliestUseYear EQ  ''  >
                 Null,
                 <cfelse>
                    #form.nEarliestUseYear#,
                </cfif>
               
               
               <cfif form.nLatestUseDay EQ '' >
                  Null,
                  <cfelse>
                    #form.nLatestUseDay#,
                </cfif>  
              
                 
               
                '#form.txtLatestUseMonth#',
                
              
               <cfif form.nLatestUseYear EQ '' >
                Null,
                <cfelse>
                 #form.nLatestUseYear#,
                 </cfif>
                  
                 
               '#form.txttown#',

               <cfif form.txtTownmarkColor NEQ '' >
               '#form.txtTownmarkColor#',
               <cfelse>
                Null,
               </cfif>

               '#form.txtUserEmail#',
               'External Record Update',

               <cfif structKeyExists(form, 'ynEmailCheck')>
                    <cfif isNumeric(form.ynEmailCheck)>
                        #form.ynEmailCheck#,
                    <cfelse>
                        Null,
                    </cfif>
                <cfelse>
                     Null,
                </cfif>

                

                #Now()#,
                #Now()#
            )

        </cfquery>

        
        <cfquery name="updateStatus" datasource="#request.worldcoversDSN#">
            UPDATE tblRawStateData SET approve_status = 'Pending', request_status = 'External Record Update'  WHERE nRawStateDataID = #form.nRawStateDataID#
        </cfquery>

                <cfset recipientEmail = "#form.nRawStateDataID#">
                <cfset emailSubject = "Request for Update Record">
                <cfset postmarkValue = "#form.txtTownPostmark#">

                <cftry>
                    <!--- <cfif isDefined('form.ynEmailCheck') AND form.ynEmailCheck neq ''> --->
                    <cfif isDefined('form.txtUserEmail') AND form.txtUserEmail neq ''>
                        <cfset requestForStatus(recipient=recipientEmail, subject=emailSubject, postmark=postmarkValue)>
                    </cfif>
                    <!--- </cfif> --->
                    <cfcatch>
                        <cfdump var="#cfcatch#" abort="true">
                    </cfcatch>
                </cftry>


    </cffunction>


    

   
    
    <cffunction name="requestForStatus" returntype="void" output="no" access="remote">

        <cfquery name="getApproveTitle" datasource="#request.worldcoversDSN#">
            SELECT * FROM tblRawStateData  
            WHERE nRawStateDataID = <cfqueryparam cfsqltype="cf_sql_integer" value="#form.nRawStateDataID#"> 
            AND ynDeleted = 0
        </cfquery>

        <cfif form.txtUserEmail NEQ '' >
            <cfset user_email = form.txtUserEmail>
        </cfif>
    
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
    
    </cffunction>


<cffunction name="addUnlistedRecord" access="remote" output="yes" returnformat="JSON">

    <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
        <cfdump var="#form#" abort="true">
        </cfif> --->

    <cfquery name="addUnlitData" datasource="#request.worldcoversDSN#" result="MarkingInsert">
        INSERT INTO tblRawStateData (
            nStateID,
            txtRates,
            txtTerritory,
            txtTown,
            txtTownPostmark,
            
            txtTownmarkShape,
            txtTownmarkLettering,
            txtTownmarkDateFormat,
            txtTownmarkFraming,
            txtTownmarkRateLocation,
            txtTownmarkRateText,
            txtTownmarkRateValue,
            txtTownmarkColor,
            txtOther,
            
            ynProcessed,
            ynDeleted,
            approve_status,
            request_status,
            nWidth,
            nHeight,
            ynForReview,
           
            
            
            nEarliestUseDay,
            txtEarliestUseMonth,
            txtEarliestUseYear,
            nLatestUseDay,
            txtLatestUseMonth,
            txtLatestUseYear,
            ynBackstamp,
            ynManuscript,
            
            
            ynManuscriptTownmarks,
            nEarliestUseYear,
            nLatestUseYear,
           
            
            txtReasonForReview,
            txtUserEmail,
            ynEmailCheck,
            dtUpdated,
            dtEntered
        )
        VALUES (
            #form.nStateID#,
            '#form.txtRates#',
            '#form.txtTerritory#',
            '#form.txtTown#',
            '#form.txtTownPostmark#',
            
            '#form.txtTownmarkShape#',
            '#form.txtTownmarkLettering#',
            '#form.txtTownmarkDateFormat#',
            '#form.txtTownmarkFraming#',
            '#form.txtTownmarkRateLocation#',
            '#form.txtTownmarkRateText#',
            '#form.txtTownmarkRateValue#',
            '#form.txtTownmarkColor#',
            '#form.txtOther#',
            
              0,
              0,
               'Pending',
               'New Record',

            <cfif isNumeric(form.nWidth)> 
                #form.nWidth#,
                <cfelse>
                    Null,
            </cfif>

            <cfif isNumeric(form.nHeight)> 
                #form.nHeight#,
                <cfelse>
                    Null,
            </cfif>
            1,
            
            
            <cfif isNumeric(form.nEarliestUseDay)>
                #form.nEarliestUseDay#,
                <cfelse>
                    Null,
            </cfif>
            
            <cfif form.txtEarliestUseMonth NEQ ''>
                '#form.txtEarliestUseMonth#',
                <cfelse>
                    Null,
            </cfif>
            '#form.txtEarliestUseYear#',

            <cfif isNumeric(form.nLatestUseDay)>
                #form.nLatestUseDay#,
                    <cfelse>
                        Null,
            </cfif>

            <cfif form.txtLatestUseMonth NEQ ''>
                '#form.txtLatestUseMonth#',
                <cfelse>
                    Null,
            </cfif>
            '#form.txtLatestUseYear#',
            #form.ynBackstamp#,
            #form.ynManuscript#,
            
            
            #form.ynManuscriptTownmarks#,

            <cfif isNumeric(form.nEarliestUseYear)>
                #form.nEarliestUseYear#,
                <cfelse>
                    Null,
             </cfif>

            <cfif isNumeric(form.nLatestUseYear)>
                #form.nLatestUseYear#,
                <cfelse>
                    Null,
            </cfif>

            
            
            '#form.txtReasonForReview#',
            
            <cfif form.txtUserEmail NEQ ''>
              '#form.txtUserEmail#',
              <cfelse>
                  Null,
            </cfif>    

            <cfif form.ynEmailCheck EQ 1 >
                #form.ynEmailCheck#,
               <cfelse>
                    0,
            </cfif>

            #Now()#,
            #Now()#
        )
        </cfquery>

</cffunction>
<cffunction name="demoAddUnlistedRecord" access="remote" output="yes" returnformat="JSON">

    <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
        <cfdump var="#form#" abort="true">

        ALTER TABLE tblRawStateData  
ADD COLUMN submitterId BIGINT NULL,  
ADD COLUMN approverId BIGINT NULL,  
ADD CONSTRAINT fk_submitter FOREIGN KEY (submitterId) REFERENCES tblClients(id) ON DELETE SET NULL,  
ADD CONSTRAINT fk_approver FOREIGN KEY (approverId) REFERENCES tblUsers(nUserID) ON DELETE SET NULL;

        </cfif> --->
    

    <cfset submitterID = 0>
    <cfif StructKeyExists(session, "client") AND StructKeyExists(session.client, "id") AND session.client.id NEQ "">
       <cfset submitterID = session.client.id>
    </cfif>
    <!---
    <cfquery name="qrytest" datasource="#request.worldcoversDSN#">
        select top 10 * from tblRawStateData ORDER BY NRAWSTATEDATAID DESC;
    </cfquery>
    <cfdump  var="#qrytest#" abort="true">
    --->
    <cfquery name="addUnlitData" datasource="#request.worldcoversDSN#" result="MarkingInsert">
        INSERT INTO tblRawStateData (
            nStateID,
            txtRates,
            txtTerritory,
            txtTown,
            txtTownPostmark,
            
            txtTownmarkShape,
            txtTownmarkLettering,
            txtTownmarkDateFormat,
            txtTownmarkFraming,
            txtTownmarkRateLocation,
            txtTownmarkRateText,
            txtTownmarkRateValue,
            txtTownmarkColor,
            txtOther,
            
            ynProcessed,
            ynDeleted,
            approve_status,
            request_status,
            nWidth,
            nHeight,
            ynForReview,
           
            
            
            nEarliestUseDay,
            txtEarliestUseMonth,
            txtEarliestUseYear,
            nLatestUseDay,
            txtLatestUseMonth,
            txtLatestUseYear,
            ynBackstamp,
            ynManuscript,
            
            
            ynManuscriptTownmarks,
            nEarliestUseYear,
            nLatestUseYear,
           
            
            txtReasonForReview,
            SUBMITTERID,
            txtUserEmail,
            ynEmailCheck,
            dtUpdated,
            dtEntered
        )
        VALUES (
            #form.nStateID#,
            '#form.txtRates#',
            '#form.txtTerritory#',
            '#form.txtTown#',
            '#form.txtTownPostmark#',
            
            '#form.txtTownmarkShape#',
            '#form.txtTownmarkLettering#',
            '#form.txtTownmarkDateFormat#',
            '#form.txtTownmarkFraming#',
            '#form.txtTownmarkRateLocation#',
            '#form.txtTownmarkRateText#',
            '#form.txtTownmarkRateValue#',
            '#form.txtTownmarkColor#',
            '#form.txtOther#',
            
              0,
              0,
               'Pending',
               'New Record',

            <cfif isNumeric(form.nWidth)> 
                #form.nWidth#,
                <cfelse>
                    Null,
            </cfif>

            <cfif isNumeric(form.nHeight)> 
                #form.nHeight#,
                <cfelse>
                    Null,
            </cfif>
            1,
            
            
            <cfif isNumeric(form.nEarliestUseDay)>
                #form.nEarliestUseDay#,
                <cfelse>
                    Null,
            </cfif>
            
            <cfif form.txtEarliestUseMonth NEQ ''>
                '#form.txtEarliestUseMonth#',
                <cfelse>
                    Null,
            </cfif>
            '#form.txtEarliestUseYear#',

            <cfif isNumeric(form.nLatestUseDay)>
                #form.nLatestUseDay#,
                    <cfelse>
                        Null,
            </cfif>

            <cfif form.txtLatestUseMonth NEQ ''>
                '#form.txtLatestUseMonth#',
                <cfelse>
                    Null,
            </cfif>
            '#form.txtLatestUseYear#',
            #form.ynBackstamp#,
            #form.ynManuscript#,
            
            
            #form.ynManuscriptTownmarks#,

            <cfif isNumeric(form.nEarliestUseYear)>
                #form.nEarliestUseYear#,
                <cfelse>
                    Null,
             </cfif>

            <cfif isNumeric(form.nLatestUseYear)>
                #form.nLatestUseYear#,
                <cfelse>
                    Null,
            </cfif>

            
            
            '#form.txtReasonForReview#',
            '#submitterID#',
            <cfif form.txtUserEmail NEQ ''>
              '#form.txtUserEmail#',
              <cfelse>
                  Null,
            </cfif>    

            <cfif form.ynEmailCheck EQ 1 >
                #form.ynEmailCheck#,
               <cfelse>
                    0,
            </cfif>

            #Now()#,
            #Now()#
        )
        </cfquery>
   

</cffunction>
<cffunction name="addcheckboxvalue" access="remote" output="no">
    <!--- <cfdump var="#EmailCheck#" abort="true"> --->
    <cfquery name="changeCheckboxValue" datasource="#request.worldcoversDSN#">
        UPDATE tblTownmarkImages SET ynEmailCheck = #EmailCheck# WHERE nRawStateDataID = #RawStateDataID# and ynDeleted = 0
    </cfquery>

</cffunction>


<cffunction name="requestAdminAccountPassword" access="remote" output="no" returnformat="JSON">
 
    
       <cftry>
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
                                    <p>Dear Admin Team,</p>
                                    <p>I am writing to request the creation of a new admin login account for me. Please set up the      account and send me the credentials at your earliest convenience.</p>
                                    <p> <b>Here are my details: </b></p>
                                    <p> <b>Name:</b> <cfoutput>#form.name#</cfoutput></p>
                                    <p> <b>Email:</b> <cfoutput>#form.email#</cfoutput></p>
                                    <p> <b>State:</b> <cfoutput>#form.state#</cfoutput></p>

                                    <p>Regards,</p>
                                    <p><cfoutput>#form.name#</cfoutput></p>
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
    <cfmail to="admin@worldcovers.org" 
            from="admin@worldcovers.org" 
            replyto="#form.email#"
            subject="Request for New Account Creation" 
            type="html" 
            server="mail13.ezhostingserver.com"
            username="admin@worldcovers.org"
            password="APMCmail1847!"
            port="587" 
            useTLS="true">

        <!-- Include the template content directly -->
        #emailBody#

    </cfmail>
    <cfset response = {status = 'true', message = "Your request has been sent to the admin via email."}>
    <cfcatch>
        <cfset response = {status = 'false', message = #cfcatch.message#}>
        <cfdump var="#cfcatch#" abort="true">
    </cfcatch>
    </cftry>
    <cfreturn response>
</cffunction>


<cffunction name="contactToAdmin" access="remote" output="no" returnformat="JSON">
 
    
       <cftry>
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
                                    <p>Dear Admin Team,</p>
                                    <!--- <p>I am writing to request the creation of a new admin login account for me. Please set up the      account and send me the credentials at your earliest convenience.</p> --->  
                                    <p> <b>Name:</b> <cfoutput>#form.name#</cfoutput></p>
                                    <p> <b>Email:</b> <cfoutput>#form.email#</cfoutput></p>
                                    <p> <b>Comment or Question:</b> <cfoutput>#form.comment#</cfoutput></p>

                                    <p>Regards,</p>
                                    <p><cfoutput>#form.name#</cfoutput></p>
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

    <!-- Send email using cfmail admin@worldcovers.org-->
    <cfmail to="admin@worldcovers.org" 
            from="admin@worldcovers.org" 
            replyto="#form.email#"
            subject="Contact Us" 
            type="html" 
            server="mail13.ezhostingserver.com"
            username="admin@worldcovers.org"
            password="APMCmail1847!"
            port="587" 
            useTLS="true">

        <!-- Include the template content directly -->
        #emailBody#

    </cfmail>
    <cfset response = {status = 'true', message = "Your request has been sent to the admin via email."}>
    <cfcatch>
        <cfset response = {status = 'false', message = #cfcatch.message#}>
        <cfdump var="#cfcatch#" abort="true">
    </cfcatch>
    </cftry>
    <cfreturn response>
</cffunction>














    
                
</cfcomponent> 
