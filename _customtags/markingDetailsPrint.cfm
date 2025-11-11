<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.MarkingID" type="numeric" default="0">
    
<cfset local.hideDateSeenTempField = 0>

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  ActiveOnly        =    "1" 
                  RawStateDataID    =    "#attributes.MarkingID#" 
                  returnvariable    =    "qryDetails">
        </cfinvoke>
        
        <cfinvoke component         =    "_components.advancedSearch" 
                  method            =    "getPaginationIDs" 
                  ResultIDsList     =    "#session.search.resultIDs#" 
                  currentID         =    "#attributes.MarkingID#"
                  returnvariable    =    "pageIDinfo">
        </cfinvoke>
        
        <div class="container-fluid detailPrintArea">
            <div class="row">
                <!--- Details --->
                <div class="col-lg-6">
                    <table class="table table-hover table-responsive">
                    <tbody>
                        <cfoutput query="qryDetails">
                        <tr>
                            <th scope="row" nowrap style="width:30%;">Town Postmark</th>
                            <td>#txtTownPostmark#</td>
                        </tr>
                        <tr>
                            <th scope="row">Town</th>
                            <td>
                                <cfif TRIM(txtTown) IS NOT "">
                                    #txtTown#
                                <cfelse>
                                    --
                                </cfif>
                            </td>
                        </tr>
                        <tr>
                            <th scope="row">State</th>
                            <td>#txtState#</td>
                        </tr>
                        <cfif txtEarliestUseMonth IS NOT "" OR nEarliestUseDay IS NOT "" OR txtEarliestUseYear IS NOT "">
                            <cfset local.hideDateSeenTempField = 1>
                                
                            <tr>
                                <th scope="row">Earliest Date</th>
                                <td>
                                    #txtEarliestUseMonth# 
                                    <cfif TRIM(nEarliestUseDay) IS NOT "">, </cfif>
                                    #nEarliestUseDay# 
                                    #txtEarliestUseYear#
                                </td>
                            </tr>
                        </cfif>
                        <cfif txtLatestUseMonth IS NOT "" OR nLatestUseDay IS NOT "" OR txtLatestUseYear IS NOT "">
                            <cfset local.hideDateSeenTempField = 1>
                                
                            <tr>
                                <th scope="row">Latest Date</th>
                                <td>
                                    #txtLatestUseMonth# 
                                    <cfif nLatestUseDay IS NOT "">, </cfif>
                                    #nLatestUseDay# 
                                    #txtLatestUseYear#
                                </td>
                            </tr>
                        </cfif>
                        <cfif local.hideDateSeenTempField EQ 0 AND txtDatesSeen IS NOT "">
                            <tr>
                                <th scope="row">Dates Seen</th>
                                <td>
                                    #txtDatesSeen#
                                </td> 
                            </tr>
                        </cfif>
                        <tr>
                            <th scope="row">Size</th>
                            <td>
                                <cfif nHeight IS NOT "" OR nWidth IS NOT "">
                                    <cfif nHeight IS NOT "">
                                        #nHeight#h
                                    </cfif>
                                    <cfif nWidth IS NOT "">
                                        #nWidth#w
                                    </cfif>
                                <cfelseif txtSizes IS NOT "">
                                    #txtSizes#
                                <cfelse>    
                                    n/a
                                </cfif>
                            </td>
                        </tr>
                        <tr>
                            <th scope="row">Colors</th>
                            <td>
                                <cfif txtTownmarkColor IS NOT "">
                                    #txtTownmarkColor#
                                <cfelseif txtColors IS NOT "">
                                    #txtColors#
                                <cfelse>
                                    --
                                </cfif>
                            </td>
                        </tr>
                        <tr>
                            <th scope="row">Shape</th>
                            <td>
                                <cfif txtTownmarkShape IS NOT "">
                                    #txtTownmarkShape#
                                <cfelseif txtSizes IS NOT "">
                                    #txtSizes#
                                <cfelse>
                                    --
                                </cfif>
                            </td>
                        </tr>
                        <!--- 
                        <tr>
                            <th scope="row">Value</th>
                            <td>
                                <cfif TRIM(txtValue) IS NOT "">
                                    $#txtValue#
                                <cfelse>
                                    --
                                </cfif>
                            </td>
                        </tr>
                        --->
                        </cfoutput>
                    </tbody>
                    </table>

                    <cfoutput query="qryDetails">
                        <p>#memNotes#</p>

                        <!--- for testing --->
                        <cfif request.isTestIP AND 1 EQ 1>
                            <p>#txtRawStateData#</p>
                        </cfif> 

                        <cfif request.isTestIP AND 1 EQ 0>
                            <cfdump var="#pageIDinfo#">
                            <p>#session.search.resultIDs#</p>
                        </cfif>
                    </cfoutput>
                </div>

                <!--- Images --->
                <div class="col-lg-6">
                    <cf_markingImages MarkingID="#url.ID#" Version="1">
                </div>
            </div>

            <!--- Details --->
            <div class="row mt-5">
                <div class="col-lg-12">
                    <cfoutput>
                    <strong>Marking #pageIDinfo.currentPosition# of #pageIDinfo.totalIDs#</strong>
                    </cfoutput>
                </div>
            </div>
        </div> 
	</cfcase>
</cfswitch>