<cfparam name="Attributes.view" type="string" default="default">

<cfswitch expression="#Attributes.view#">
<!--- Default --->
	<cfcase value="default">  
        <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
        <thead>
            <th data-field="order">ID</th>
            <th data-field="Ms">Ms</th> 
            <cfif session.col.RawData EQ 1>
                <th data-field="RawData">Original Data</th>
            </cfif>
            <cfif session.col.WorkingData EQ 1>
                <th data-field="WorkingData">Working Data</th>
            </cfif>
            <cfif session.col.TownPostmark EQ 1>
                <th data-field="TownPostmark">TownPostmark</th>
            </cfif>
            <cfif session.col.Town EQ 1>
                <th data-field="Town">Town</th>
            </cfif>
            <cfif session.col.Order EQ 1>
                <th data-field="order" title="Parent ID">Order</th>
            <cfelse>
                <th data-field="order" style="display: none;">Order</th>
            </cfif>
            <cfif session.col.IDs EQ 1>
                <th data-field="DataID">ID</th>
                <th data-field="ParentID" class="text-center">Dup</th>
            </cfif>
            <cfif session.col.Territory EQ 1>
                <th data-field="Territory">Territory</th>
            </cfif>
            <cfif session.col.DateSeen EQ 1>
                <th data-field="DateSeen">DateSeen</th>
            </cfif>
            <cfif session.col.EarliestDate EQ 1>
                <th data-field="EarliestDate">Earliest Date</th>
            </cfif>
            <cfif session.col.LatestDate EQ 1>
                <th data-field="LatestDate">Latest Date</th>
            </cfif>
            <cfif session.col.DateFormat EQ 1>
                <th data-field="DateFormat">Date Format</th>
            </cfif>
            <cfif session.col.Shape EQ 1>
                <th data-field="Shape">Shape</th>
            </cfif>
            <cfif session.col.Size EQ 1>
                <th data-field="Size">Size</th>
            </cfif>
            <cfif session.col.Lettering EQ 1>
                <th data-field="Lettering">Lettering</th>
            </cfif>

            <cfif session.col.Framing EQ 1>
                <th data-field="Framing">Framing</th>
            </cfif>
            <cfif session.col.RateLocation EQ 1>
                <th data-field="RateLocation">Rate Location</th>
            </cfif>
            <cfif session.col.RateText EQ 1>
                <th data-field="FreePaid">Free/Paid</th>
            </cfif>
            <cfif session.col.RateValue EQ 1>
                <th data-field="RateText">Rate Text</th>
            </cfif>

            <cfif session.col.Backstamp EQ 1>
                <th data-field="Backstamp">Back</th>
            </cfif>
            <cfif session.col.Manuscript EQ 1>
                <th data-field="Manuscript">Ms.</th>
            </cfif>
            <cfif session.col.Color EQ 1>
                <th data-field="Color">Color(s)</th>
            </cfif>

            <cfif session.col.OtherChar EQ 1>
                <th data-field="Other">Other Characteristics</th>
            </cfif>
            <cfif session.col.Images EQ 1>
                <th data-field="Images">Images</th>
            </cfif>
        </thead>
        <tbody> 
            <!--- <cfset numberOfColumns = ArrayLen(caller.markings.getMetaData().getColumnLabels())>
            <cfset columnNames = caller.markings.getMetaData().getColumnLabels()>
            <cfdump var="#ArrayToList(columnNames, ', ')#" abort="true"> --->
            <cfoutput query="caller.markings">
            <tr title="#txtRawStateData#">
                <td>
                    <cfif approve_status NEQ 'Pending' >
                    <cfif nRawStateDataID_parent EQ 0>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID,'0000000')#</a>
                    <cfelse>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID_parent,'0000000')#</a>
                    </cfif>
                    <cfelse>
                        <cfif nRawStateDataID_parent EQ 0>
                            #NumberFormat(nRawStateDataID,'0000000')#
                        <cfelse>
                            #NumberFormat(nRawStateDataID_parent,'0000000')#
                        </cfif>
                </cfif>
                </td>
                <td>#YesNoFormat(ynManuscriptTownmarks)#</td>
                <cfif session.col.RawData EQ 1>
                    <cfif approve_status NEQ 'Pending' >
                    <td><a href="../details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></td>
                    <cfelse>
                        <td>#txtRawStateData#</td>
                </cfif>
                </cfif>
               <cfif session.col.WorkingData EQ 1>
                    <td nowrap>#txtWorkingData#</td>
                </cfif>
                <cfif session.col.TownPostmark EQ 1>
                    <td nowrap>
                        <cfif approve_status NEQ 'Pending' >
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtTownPostmark#</a>
                        <cfelse>
                            #txtTownPostmark#
                        </cfif>  
                        <cfif ynManuscriptTownmarks EQ 1><span style="color:red;">[ms]</span></cfif>
                    </td>
                </cfif>
                <cfif session.col.Town EQ 1>
                    <td nowrap>
                        <cfif approve_status NEQ 'Pending' >
                        <cfif txtTown IS NOT "">
                            <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtTown#</a>
                        <cfelse>
                            <a href="../town-edits/?FirstID=#nRawStateDataID#">[edit]</a>
                        </cfif> 
                        <cfelse>
                            #txtTown#
                        </cfif>
                    </td>
                </cfif>
                <cfif session.col.Order EQ 1>
                    <td title="Parent ID">#nRawStateDataID_parent#</td>
                <cfelse>
                    <td title="Parent ID" style="display: none;">#nRawStateDataID_parent#</td>
                </cfif>
                <cfif session.col.IDs EQ 1>
                    <cfif approve_status NEQ 'Pending' >
                    <td><a href="../details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td>
                    <cfelse>
                        <td>#nRawStateDataID#</td>
                </cfif>
                    <td class="text-center">
                        <cfif nRawStateDataID_parent EQ 0>
                            0
                        <cfelseif nRawStateDataID_parent EQ nRawStateDataID>
                            -
                        <cfelse>
                            <a href="details/?RawStateDataID=#nRawStateDataID_parent#">#nRawStateDataID_parent#</a>
                        </cfif>
                    </td>
                </cfif>
                <cfif session.col.Territory EQ 1>
                    <td nowrap>#txtTerritory#</td>    
                </cfif>
                <cfif session.col.DateSeen EQ 1>
                    <td nowrap>
                        #txtDatesSeen#
                    </td>
                </cfif>

                <cfif session.col.EarliestDate EQ 1> 
                    <td nowrap>
                        #txtEarliestUseMonth#
                        <cfif isNumeric(nEarliestUseDay)>#nEarliestUseDay#, </cfif>
                        <cfif isNumeric(nEarliestUseYear)>#nEarliestUseYear#</cfif>
                    </td>
                </cfif>
                <cfif session.col.LatestDate EQ 1>
                    <td nowrap>
                        #txtLatestUseMonth#
                        <cfif isNumeric(nLatestUseDay)>#nLatestUseDay#, </cfif>
                        <cfif isNumeric(nLatestUseYear)>#nLatestUseYear#</cfif>
                    </td>

                </cfif>
                <cfif session.col.DateFormat EQ 1>
                    <td nowrap>#txtTownmarkDateFormat#</td>
                </cfif>
                <cfif session.col.Shape EQ 1>
                    <td nowrap>#txtTownmarkShape#</td>
                </cfif>
                <cfif session.col.Size EQ 1>
                    <td nowrap>
                        <cfif nHeight IS NOT "">
                            #nHeight#h
                        </cfif>
                        <cfif nWidth IS NOT "">
                            #nWidth#w
                        </cfif>
                    </td>
                </cfif> 
                <cfif session.col.Lettering EQ 1>
                    <td nowrap>#txtTownmarkLettering#</td>
                </cfif>

                <cfif session.col.Framing EQ 1>
                    <td nowrap>#txtTownmarkFraming#</td>
                </cfif>
                <cfif session.col.RateLocation EQ 1>
                    <td nowrap>#txtTownmarkRateLocation#</td>
                </cfif>
                <cfif session.col.RateText EQ 1>
                    <td nowrap>#txtTownmarkRateText#</td>
                </cfif>
                <cfif session.col.RateValue EQ 1>
                    <td nowrap>
                        #txtRates#
                    </td>
                </cfif>

                <cfif session.col.Backstamp EQ 1>
                    <td nowrap>
                        <cfif ynBackstamp EQ 1>Yes</cfif>
                    </td>
                </cfif>
                <cfif session.col.Manuscript EQ 1>
                    <td nowrap>
                        <cfif ynManuscript EQ 1 OR ynManuscriptTownmarks EQ 1>Yes</cfif>
                    </td>
                </cfif>
                <cfif session.col.Color EQ 1>
                    <td nowrap>
                        #txtTownmarkColor#
                    </td>
                </cfif>
                <cfif session.col.OtherChar EQ 1>
                    <td>#txtOther#</td>
                </cfif>
                <cfif session.col.Images EQ 1>
                    <td nowrap>
                        <cfinvoke component         =    "_components.townmarkImages" 
                                  method            =    "getCount" 
                                  RawStateDataID    =    "#nRawStateDataID#" 
                                  returnvariable    =    "imageCount">
                        </cfinvoke>

                        <cfif imageCount EQ 0>
                            <a href="../list-images/image-admin/?ID=#nRawStateDataID#"><i class="fa fa-picture-o" aria-hidden="true" title="Image Admin"></i></a>
                        <cfelse>
                            <a href="../list-images/image-admin/?ID=#nRawStateDataID#"><i class="fa fa-picture-o" aria-hidden="true" title="Image Admin"></i> #imageCount#</a>
                        </cfif>
                    </td>
                </cfif>
            </tr>
            </cfoutput>
         </tbody>
        </table>
	</cfcase>

    
<!--- Town --->
	<cfcase value="town">
        <cfif session.admin.ID EQ 1>
            <a href="/markingsadmin/markings/town-edits/">Edit Town Fields</a>
        </cfif>
        <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
        <thead>
            <th data-field="order">ID</th>
            <th data-field="RawData">Original Data</th>
            <cfif session.admin.ID EQ 1>
                <th data-field="WorkingData">Working Data*</th>
            </cfif>
            <th data-field="TownPostmark">Postmark</th>
            <th data-field="Town">Town</th>
            <th data-field="Territory">Territory</th> 
        </thead>
        <tbody> 
            <cfoutput query="caller.markings"> 
            <tr title="#txtRawStateData#">
                <td>
                    <cfif nRawStateDataID_parent EQ 0>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID,'0000000')#</a>
                    <cfelse>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID_parent,'0000000')#</a>
                    </cfif>
                </td>
                <td>
                    <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a> 
                    <cfif ynManuscriptTownmarks EQ 1><span style="color:red;">[ms]</span></cfif>
                </td>
                <cfif session.admin.ID EQ 1>
                    <td nowrap>#txtWorkingData#</td>
                </cfif>
                <td nowrap>
                    <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtTownPostmark#</a>
                </td>
                <td nowrap>
                    <cfif txtTown IS NOT "">
                        <a href="town-edits/?FirstID=#nRawStateDataID#">#txtTown#</a>
                    <cfelse>
                        <a href="town-edits/?FirstID=#nRawStateDataID#">[edit]</a>
                    </cfif>
                </td>
                <td nowrap>#txtTerritory#</td>    
            </tr>
            </cfoutput>
         </tbody>
        </table>
    </cfcase>

    
<!--- Dates --->
	<cfcase value="dates">
        <cfif session.admin.ID EQ 1>
            <a href="/markingsadmin/markings/date-edits/">Edit Date Fields</a>
        </cfif>
        <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
        <thead>
            <th data-field="order">ID</th>
            <th data-field="RawData">Original Data</th>
            <cfif session.admin.ID EQ 1>
                <th data-field="WorkingData">Working Data*</th>
            </cfif>
            <th data-field="DateSeen">DateSeen (temp)</th>
            <th data-field="EarliestDate">Earliest Date</th>
            <th data-field="LatestDate">Latest Date</th>
            <th data-field="DateFormat">Date Format</th>
        </thead>
        <tbody> 
            <!--- <cfdump var="#caller.markings#" abort="true"> --->
            <cfoutput query="caller.markings">
            <tr title="#txtRawStateData#">
                <td>
                    <cfif nRawStateDataID_parent EQ 0>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID,'0000000')#</a>
                    <cfelse>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID_parent,'0000000')#</a>
                    </cfif>
                </td>
                <td>
                    <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a>
                    <cfif ynManuscriptTownmarks EQ 1><span style="color:red;">[ms]</span></cfif>
                </td>
                <cfif session.admin.ID EQ 1>
                    <td nowrap>#txtWorkingData#</td>
                </cfif>
                <td nowrap>#txtDatesSeen#</td>
                <td nowrap>
                    <!---#ynEarliestKnownDate#--->
                    <cfif txtEarliestUseMonth IS NOT "">#txtEarliestUseMonth# </cfif>
                    <cfif nEarliestUseDay IS NOT "">#nEarliestUseDay#, </cfif>
                    <cfif nEarliestUseYear IS NOT "">#nEarliestUseYear# </cfif>
                </td>
                <td nowrap>
                    <!---#ynLatestKnownDate#--->
                    <cfif txtLatestUseMonth IS NOT "">#txtLatestUseMonth# </cfif>
                    <cfif nLatestUseDay IS NOT "">#nLatestUseDay#,  </cfif>
                    <cfif nLatestUseYear IS NOT "">#nLatestUseYear#</cfif>
                </td>
                <td nowrap>#txtTownmarkDateFormat#</td>
            </tr>
            </cfoutput>
         </tbody>
        </table>
	</cfcase>

    
<!--- Shapes --->
    <cfcase value="shapes">
        <cfif session.admin.ID EQ 1>
            <a href="/markingsadmin/markings/shape-edits/">Edit Shape Fields</a>
        </cfif>
        <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
        <thead>
            <th data-field="order">ID</th>
            <th data-field="RawData">Original Data</th>
            <cfif session.admin.ID EQ 1>
                <th data-field="WorkingData">Working Data*</th>
            </cfif>
            <th data-field="Shape">Shape</th>
            <th data-field="Size">Size</th>
            <th data-field="Lettering">Lettering</th>
            <th data-field="Framing">Framing</th>
        </thead>
        <tbody> 
            <cfoutput query="caller.markings">
            <tr title="#txtRawStateData#">
                <td>
                    <cfif nRawStateDataID_parent EQ 0>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID,'0000000')#</a>
                    <cfelse>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID_parent,'0000000')#</a>
                    </cfif>
                </td>
                <td>
                    <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a> 
                    <cfif ynManuscriptTownmarks EQ 1><span style="color:red;">[ms]</span></cfif>
                </td>
                <cfif session.admin.ID EQ 1>
                    <td nowrap>#txtWorkingData#</td>
                </cfif>
                <td nowrap>#txtTownmarkShape#</td>
                <td nowrap>
                    <cfif nHeight IS NOT "">
                        #nHeight#h
                    </cfif>
                    <cfif nWidth IS NOT "">
                        #nWidth#w
                    </cfif>
                </td>
                <td nowrap>#txtTownmarkLettering#</td>
                <td nowrap>#txtTownmarkFraming#</td>
            </tr>
            </cfoutput>
         </tbody>
        </table>
	</cfcase>
    
    
<!--- Rates --->
    <cfcase value="rates">
        <cfif session.admin.ID EQ 1>
            <a href="/markingsadmin/markings/rate-edits/">Edit Rate Fields</a>
        </cfif>
        <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
        <thead>
            <th data-field="order">ID</th>
            <th data-field="RawData">Original Data</th>
            <cfif session.admin.ID EQ 1>
                <th data-field="WorkingData">Working Data*</th>
            </cfif>
            <th data-field="RateText">Rate Text</th>
            <th data-field="RateValue">Value</th>
            <th data-field="RateLocation">Rate Location</th>
            <th data-field="FreePaid">Free/Paid</th>
        </thead>
        <tbody> 
            <cfoutput query="caller.markings">
            <tr title="#txtRawStateData#">
                <td>
                    <cfif nRawStateDataID_parent EQ 0>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID,'0000000')#</a>
                    <cfelse>
                        <a href="../details/?RawStateDataID=#nRawStateDataID#">#NumberFormat(nRawStateDataID_parent,'0000000')#</a>
                    </cfif>
                </td>
                <td>
                    <a href="../details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a> 
                    <cfif ynManuscriptTownmarks EQ 1><span style="color:red;">[ms]</span></cfif>
                </td>
                <cfif session.admin.ID EQ 1>
                    <td nowrap>#txtWorkingData#</td>
                </cfif>
                <td nowrap>#txtRates#</td>
                <td nowrap>#txtTownmarkRateValue#</td>
                <td nowrap>#txtTownmarkRateLocation#</td>
                <td nowrap>#txtTownmarkRateText#</td>
            </tr>
            </cfoutput>
         </tbody>
        </table>
	</cfcase>

    <p>&nbsp;</p>
    <p>&nbsp;</p>
</cfswitch>