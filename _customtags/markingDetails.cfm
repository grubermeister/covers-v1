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

        <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  returnvariable    =    "states">
        </cfinvoke>

        <cfinvoke component         =    "_components.townmarkColors" 
                  method            =    "getList" 
                  ActiveOnly        =    "1" 
                  returnvariable    =    "qryTownmarkColors">
        </cfinvoke>

        <cfinvoke component         =    "_components.townmarkShapes" 
                  method            =    "getList" 
                  ActiveOnly        =    "1" 
                  returnvariable    =    "qryTownmarkShapes">
        </cfinvoke>
        

        <cfif isDefined('form.unlistedUpdate')>
            <cfinvoke component         =    "_components.mycomp" 
                      method            =    "addUnlisteddata" 
                     
                      returnvariable    =    "unlistrecord">
        </cfinvoke>
        <cflocation addtoken="No" url="https://www.worldcovers.org/">
        </cfif>
        
        <div class="container my-5 no-print">
            <div class="row p-4 pb-0 pe-lg-0 pt-lg-5 align-items-center rounded-3 border shadow-lg">
                <div class="col-lg-12 p-3 p-lg-5 pt-lg-3">
                    <div class="row"> 
                        <cfoutput>
                        <div class="col-lg-12">
                            <table width="100%">
                            <tr>
                                <td width="33%" align="left">
                                    <cfif pageIDinfo.previousID EQ 0> 
                                        <button class="btn btn-outline-secondary" href="">&##10094; Previous</button>
                                    <cfelse>
                                        <a class="btn btn-success" href="?ID=#pageIDinfo.previousID#">&##10094; Previous</a>
                                    </cfif>
                                </td>
                                <td width="34%" align="center">
                                    <!--- <a class="btn btn-dark" href="/">Home</a> --->
                                    <a class="btn btn-dark" href="/?returnID=#pageIDinfo.currentID#">Home</a>
                                </td>
                                <td width="33%" align="right">
                                    <cfif pageIDinfo.nextID EQ 0> 
                                        <button class="btn btn-outline-secondary" href="">Next &##10095;</a>
                                    <cfelse>
                                        <a class="btn btn-success" href="?ID=#pageIDinfo.nextID#">Next &##10095;</a>
                                    </cfif>
                                </td>
                            </tr>
                            </table>
                        </div> 
                        </cfoutput>
                    </div>
                    
                    <div class="row mt-5">
                        <!--- Details --->
                        <div class="col-lg-6">

                            <!--- <cfif qryDetails.txtDatesSeen NEQ ''>
                                <cfset DateSeenValue = qryDetails.txtDatesSeen>
                            <cfelse>
                                <cfset DateSeenValue = qryDetails.nEarliestUseYear & '-' & qryDetails.nLatestUseYear>
                            </cfif> --->
                           <!--- <cfdump var="#qryDetails#" abort="true"> --->
                            
                            
                            <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                                <form method="post" id="myForm" enctype="multipart/form-data">
                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Town Postmark:</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <cfoutput query="qryDetails">
                                                <input id="txtTownPostmark" type="Text" name="txtTownPostmark" maxlength="150" class="form-control" value="#qryDetails.txtTownPostmark#">
                                            </cfoutput>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>

                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Town:</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <cfoutput query="qryDetails">
                                                <input id="txtTown" type="Text" name="txtTown" maxlength="150" class="form-control" value="#qryDetails.txtTown#">
                                            </cfoutput>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>


                                    
                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Years Seen (if range):</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <cfoutput query="qryDetails">
                                                <input id="txtDatesSeen" type="Text" name="txtDatesSeen" maxlength="150" class="form-control" value="<cfif qryDetails.txtDatesSeen NEQ '' >#qryDetails.txtDatesSeen#<cfelse> #qryDetails.nEarliestUseYear# -  #qryDetails.nLatestUseYear# </cfif>">
                                            </cfoutput>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>

                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>State:</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <select name="nStateID" id="nStateID" class="form-control">
                                                <cfoutput query="states">
                                                    <option value="#nStateID#" data-state-name="#txtState#"  <cfif qryDetails.nStateID EQ nStateID>selected</cfif> >#txtState#</option>
                                                </cfoutput>
                                            </select>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>

                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Earliest Use:</strong></div>
                                         <div class="col-lg-9 fieldValue">
                                            <div class="row mb-2">
                                                <div class="col-lg-4">
                                                    <cfoutput query="qryDetails">
                                                        <select id="txtEarliestUseMonth" name="txtEarliestUseMonth" class="form-control">
                                                            <option value="">Select Month</option>
                                                            <cfloop index="month" from="1" to="12">
                                                                <option value="#month#" <cfif month EQ qryDetails.txtEarliestUseMonth>selected</cfif>>#MonthAsString(month)#</option>
                                                            </cfloop>
                                                        </select>
                                                    </cfoutput>
                                                </div>
                                                <div class="col-lg-4">
                                                    <cfoutput query="qryDetails">
                                                    <input id="nEarliestUseDay" type="Text" name="nEarliestUseDay" value="#qryDetails.nEarliestUseDay#"  maxlength="50" class="form-control" validate="integer"  placeholder="Day">
                                                    </cfoutput>
                                                </div>
                                                <div class="col-lg-4">
                                                    <cfoutput query="qryDetails">
                                                    <input id="nEarliestUseYear" type="Text" name="nEarliestUseYear" value="#qryDetails.nEarliestUseYear#" validate="integer"   maxlength="4" class="form-control" placeholder="Year">
                                                    </cfoutput>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>

                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Latest Use:</strong></div>
                                         <div class="col-lg-9 fieldValue">
                                            <div class="row mb-2">
                                                <div class="col-lg-4">
                                                    <cfoutput query="qryDetails">
                                                        <select id="txtLatestUseMonth" name="txtLatestUseMonth" class="form-control">
                                                            <option value="">Select Month</option>
                                                            <cfloop index="month" from="1" to="12">
                                                                <option value="#month#" <cfif month EQ qryDetails.txtLatestUseMonth>selected</cfif>>#MonthAsString(month)#</option>
                                                            </cfloop>
                                                        </select>
                                                    </cfoutput>
                                                </div>
                                                <div class="col-lg-4">
                                                    <cfoutput query="qryDetails">
                                                    <input id="nLatestUseDay" type="Text" name="nLatestUseDay" value="#qryDetails.nLatestUseDay#"  maxlength="50" class="form-control" validate="integer"  placeholder="Day">
                                                    </cfoutput>
                                                </div>
                                                <div class="col-lg-4">
                                                    <cfoutput query="qryDetails">
                                                    <input id="nLatestUseYear" type="Text" name="nLatestUseYear" value="#qryDetails.nLatestUseYear#" validate="integer"  maxlength="4" class="form-control" placeholder="Year">
                                                    </cfoutput>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>

                                    

                                    <!--- <div class="row mt-2">
                                        <div class="col-lg-3 fieldName"><strong>Color:</strong> </div>
                                        <div class="col-lg-9 fieldValue">
                                            <select name="txtTownmarkColor" id="txtTownmarkColor" class="form-control"> 
                                                <option value=" ">n/a</option>
                                                <cfoutput query="qryTownmarkColors">
                                                    <option value="#txtTownmarkColor#" <cfif qryDetails.txtTownmarkColor EQ txtTownmarkColor >selected</cfif>><cfif txtTownmarkColor IS NOT "">
                                                        #txtTownmarkColor#
                                                    <cfelseif txtColors IS NOT "">
                                                        #txtColors#
                                                    <cfelse>
                                                        --
                                                    </cfif> </option>
                                                </cfoutput>
                                            </select>    
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                        <option value="" <cfif TownmarkColor IS "" OR TownmarkColor IS "n/a"> selected</cfif>>n/a</option>
                                    </div> --->

                                    <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90' > --->
                                    <div class="row mb-1">
                                        <div class="col-lg-3 fieldName" title="txtTownmarkColor">
                                           <strong> Color(s):</strong> <br>
                                            <span style="font-size:.8em; font-weight: normal; color:grey;"><em>use ctrl-select for multiple colors</em></span>
                                        </div>
                                        <div class="col-lg-9 fieldValue">
                                            <select name="txtTownmarkColor" class="form-control" multiple size="6"> 
                                                <option value="" <cfif qryDetails.txtTownmarkColor IS "" OR qryDetails.txtTownmarkColor IS "n/a"> selected</cfif>>n/a</option>
                                                <cfoutput query="qryTownmarkColors">
                                                    <cfset selectThis = 0>
                                                    <cfloop list="#qryDetails.txtTownmarkColor#" index="adder">
                                                        <cfif adder IS txtTownmarkColor>
                                                            <cfset selectThis = 1>
                                                            <cfbreak>
                                                        </cfif>
                                                    </cfloop>
                                                    <option value="#txtTownmarkColor#" <cfif selectThis EQ 1> selected</cfif>>#txtTownmarkColor#</option>
                                                </cfoutput>
                                            </select>
                                        </div>
                                    </div>
                                <!--- </cfif> --->
                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"> <strong> Townmark Shape:</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <select name="txtTownmarkShape" id="txtTownmarkShape" class="form-control">
                                                <option value="n/a">n/a</option>
                                                <cfoutput query="qryTownmarkShapes">
                                                    <option value="#txtTownmarkShape#" <cfif txtTownmarkShape EQ qryDetails.txtTownmarkShape >selected</cfif>> <cfif txtTownmarkShape IS NOT "">
                                                        #txtTownmarkShape#
                                                    <cfelseif txtSizes IS NOT "">
                                                        #txtSizes#
                                                    <cfelse>
                                                        --
                                                    </cfif></option>
                                                </cfoutput>
                                            </select> 
                                            <div id="txtTownmarkShapeValidation" class="validation-msg"></div>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>

                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Email:</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <cfoutput query="qryDetails">
                                                <input id="txtUserEmail" type="text" name="txtUserEmail" maxlength="150" class="form-control" value="#qryDetails.txtUserEmail#">
                                            </cfoutput>
                                            <div id="emailError" style="color: red; display: none;">This field is required.</div>
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>
                                
                                    <cfoutput query="qryDetails">
                                        <input type="hidden" value="#qryDetails.nRawStateDataID#" name="nRawStateDataID">
                                    </cfoutput>
                                
                                    <div class="row mt-1">
                                        <div class="col-lg-3 fieldName"><strong>Would you like to receive an email after the admin has seen it?:</strong></div>
                                        <div class="col-lg-9 fieldValue">
                                            <input id="ynEmailCheck" type="checkbox" name="ynEmailCheck" value="1">
                                        </div>
                                        <div class="col-lg-5">&nbsp;</div>
                                    </div>
                                
                                    

                                   

                                    <cfif qryDetails.approve_status EQ 'Approved' >
                                        <button type="submit" name="unlistedUpdate" class="btn btn-success">Update Record</button>
                                    </cfif>
                                </form>

                                <script>
                                    document.getElementById('myForm').addEventListener('submit', function(event) {
                                        var emailField = document.getElementById('txtUserEmail');
                                        var checkbox = document.getElementById('ynEmailCheck');
                                
                                        if (checkbox.checked && emailField.value.trim() === '') {
                                            event.preventDefault(); // Prevent form submission
                                
                                            // Show error message
                                            var errorDiv = document.getElementById('emailError');
                                            errorDiv.style.display = 'block';
                                
                                            // Scroll to the email field for better visibility (optional)
                                            emailField.scrollIntoView({ behavior: 'smooth' });
                                
                                            // Focus on the email field (optional)
                                            emailField.focus();
                                        }
                                    });
                                </script>
                            <!--- </cfif> --->
                            
                           

                            <!--- <table class="table table-hover table-responsive">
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
                                    <td id="stateName">#txtState#</td>
                                </tr>
                                <cfif txtEarliestUseMonth IS NOT "" OR nEarliestUseDay IS NOT "" OR txtEarliestUseYear IS NOT "">
                                    <cfset local.hideDateSeenTempField = 1>
                                        
                                    <tr>
                                        <th scope="row">Earliest Date</th>
                                        <td>
                                            #txtEarliestUseMonth#<cfif TRIM(nEarliestUseDay) IS NOT "">, </cfif>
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
                                            #txtLatestUseMonth#<cfif nLatestUseDay IS NOT "">, </cfif>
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
                                    <th scope="row">Color<cfif ListLen(txtTownmarkColor) GT 1>s</cfif></th>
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
                            </table> --->
                            
                            <cfoutput query="qryDetails">
                                <p>#memNotes#</p>
                            
                                <!--- for testing --->
                                <cfif request.isTestIP AND 1 EQ 1>
                                    <p>#txtRawStateData# <strong>(ID: <a href="/markingsadmin/markings/details/?RawStateDataID=#url.ID#" target="_blank">#url.ID#</a>)</strong></p>
                                </cfif> 
                            </cfoutput>

                            <a href="javascript: void(0);" onClick="window.print()"><i class="fa fa-print fa-2x" title="Print" style="color:black;" aria-hidden="true"></i></a>


                            <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196'>
                                <!--- <a href="print-list/DetailPrint.cfm" class="dropdown-item" onClick="NewWindow(this.href,'name','1000','800','no','yes');return false;">Print</a> --->
                                <!--- <a href="print-list/" class="dropdown-item" onClick="NewWindow(this.href,'name','1000','800','no','yes');return false;">Version 1</a> --->
                            </cfif>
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
            </div>
        </div> 
	</cfcase>
</cfswitch>