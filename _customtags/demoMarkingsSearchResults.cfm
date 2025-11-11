<!--- <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script> --->
<!--- <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css"> --->

<!--- <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script> --->

<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.adminOnly" type="numeric" default="0">
<cfparam  name="submitterEmail" type="string" default="">
    
<cfset local.hideDateSeenTempField = 0>
<cfset local.hideSizesTempField = 0>

    <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  returnvariable    =    "states">
    </cfinvoke>

    <cfinvoke component         =    "_components.towns" 
                  method            =    "getList" 
                  ActiveOnly        =    "1" 
                  
                  returnvariable    =    "towns">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkDateFormats" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkDateFormats">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkShapes" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkShapes">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkFraming" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkFraming">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkLettering" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkLettering">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkRateLocations" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkRateLocations">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkRateText" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkRateText">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkRateValues" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkRateValues">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkColors" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkColors">
    </cfinvoke>

    <!--- <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qry">
    </cfinvoke> --->



    <cfif !StructKeyExists(session, "col")>
        <cfinvoke component="_components.settings" method="createColSession">
        </cfinvoke>
    </cfif>
        

     <cfif ParameterExists(form.updateColumn)>
        <cfinvoke component             =    "_components.settings" 
                  method                =    "updateColumnsforSearchResult" 
                  argumentcollection    =    "#form#">
        </cfinvoke>
    </cfif> 

<cfswitch expression="#Attributes.version#">
    
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getCachedSearch" 
                  returnvariable    =    "markings">
        </cfinvoke>

        <script language="JavaScript">
            $(document).ready(function () {
                var table = $('#myTable').DataTable({
                    responsive: false,
                    stateSave: true,
                    pageLength: 50,
                    lengthMenu: [[10, 25, 50, 100, 150, 200, -1], [10, 25, 50, 100, 150, 200, "All"]],
                    scrollX: true,
                    scrollCollapse: true,
                    autoWidth: true,
                    order: [[3, "asc"]],
                    buttons: ['print'],
                    dom: 'lfrtip', // Make sure this is included to display length and filter controls
                    columnDefs: [
                        { targets: 0, visible: false },
                        { targets: [1, 2, 3], responsivePriority: 1 },
                        { targets: '_all', responsivePriority: 1000 }
                    ]
                });


                $('#myTable').on('order.dt', function () {
                    var order = table.order();
                    var columnIdx = order[0][0];
                    var direction = order[0][1]; 
                    var Name = table.column(columnIdx).header().textContent;             
                    handleSorting(Name, direction);
                });

                function handleSorting(Name,direction) {
                        var columnName = Name;
                        var columnDirection = direction;

                        $.ajax({
                            type: 'GET',
                            url: '/_components/stateMarkings.cfc', // Update the URL to the appropriate ColdFusion page
                            data: {
                                method: 'setSessionSortingValue', // Specify the method name
                                setcolumnName: columnName,
                                setcolumnDirection: columnDirection,
                            },
                            success: function(response) {
                                // Handle success if needed
                                // console.log('Response:', response);
                            },
                            error: function(xhr, status, error) {
                                // Handle error if needed
                                console.error('Error:', error);
                            }
                        });
                    }
            });
        </script>
        
    <div class="container" id="addColumn" style="display:none;">
        
        
        <cfform method="post" action="">
        <div class="add-columns">
            <div class="add-columns-holder">
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colTerritoryPublic" value="1" type="checkbox" <cfif session.col.TerritoryPublic EQ 1>checked</cfif>> Territory
                    </div>
                      <div class="col-lg-2">
                        <input name="colShapePublic" value="1" type="checkbox" <cfif session.col.SHAPEPublic EQ 1>checked</cfif>> Shape
                    </div>
                     <div class="col-lg-2">
                        <input name="colRateTextPublic" value="1" type="checkbox" <cfif session.col.RateTextPublic EQ 1>checked</cfif>> Rate Text
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateValuePublic" value="1" type="checkbox" <cfif session.col.RateValuePublic EQ 1>checked</cfif>> Rate Value
                    </div>
                    <!--- <div class="col-lg-2">
                        <input name="colManuscriptPublic" value="1" type="checkbox" <cfif session.col.ManuscriptPublic EQ 1>checked</cfif>> Manuscript
                    </div> --->
                    <div class="col-lg-2">
                        <input name="colRawDataPublic" value="1" type="checkbox" <cfif session.col.RawDataPublic EQ 1>checked</cfif>> RawData
                    </div>   
                    
                </div>
                <div class="row">
                    <div class="col-lg-12 mt-4 add-columns-btns">
                        <!--- <button type="submit" name="updateColumn" value="Reset" class="btn btn-danger">Reset</button> --->
                        <!--- <button type="submit" name="updateColumn" value="Save" class="btn btn-primary">Save</button> --->
                        <button type="submit" name="updateColumn" value="Reset" class="btn btn-danger btn-sm"></span><strong class="fa-lg text-white"> Reset </strong></button>
                        <button type="submit" name="updateColumn" value="Save" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg text-white"> Save </strong></button>
                    </div>
                </div>
            </div>
        </div>
        </cfform>
    </div>
    
        <div class="search-results">
            <div class="container">
                <div class="accordains-list"> 
                    <button id="galleryViewBtn" class="btn btn-primary active" type="button">
                        <i class="fa fa-list" aria-hidden="true"></i> <span>List View</span>
                    </button>
                    <button id="listViewBtn" class="btn btn-primary" type="button">
                        <i class="fa fa-th-large" aria-hidden="true"></i> <span>Gallery View</span>
                        
                    </button>
                </div>
                
                
                <div class="search-result-inner">
<!---                 <cfdump  var="#session.client#" abort="true"> --->
                    <cfoutput>
                        <div class="search-result-buttons">
                            <cfif structKeyExists(session, "client") AND structKeyExists(session.client, "email") AND session.client.email NEQ "">
                                <button type="button" id="uploadRecord" class="btn btn-danger"  onclick="openModal()"> Submit an Unlisted marking</button>
                            <cfelse>
                                <button type="button" class="btn btn-danger" onclick="redirectToLogin()">Login to submit an Unlisted marking</button>
                            </cfif>

                            
                            <button name="addColumn" id="addColumn" class="btn btn-primary" onclick="toggleForm()" > Add Columns </button>
                            <a href="/?clearSearch=1"><button type="button" class="btn btn-dark">Clear Search</button></a>
                        </div>
                    </cfoutput>
                    <div id="collapseContainer">
                        <div class="search-result-table" id="searchResultTable">
                            <div class="row mt-4">
                                <div class="col-12"> 
                                        <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;">
                                                <thead>
                                                    <tr>
                                                        <th style="display: none;">ID</th> 
                                                        <th>Image</th>
                                                        <th>Postmark</th>
                                                        <th id="columnSorting">Town</th>
                                                        <th>State</th>
                                                        <th>Date Seen</th>
                                                        <th>Size</th>
                                                        <th>Colors</th>
                                                        <cfif session.col.TerritoryPublic EQ 1>
                                                            <th data-field="TerritoryPublic">Territory</th>
                                                        </cfif>
                                                        <cfif session.col.ShapePublic EQ 1>
                                                            <th data-field="ShapePublic">Shape</th>
                                                        </cfif>
                                                        <cfif session.col.RateTextPublic EQ 1>
                                                            <th data-field="RateTextPublic">Rate Text</th>
                                                        </cfif>
                                                        <cfif session.col.RateValuePublic EQ 1>
                                                            <th data-field="RateValuePublic">Rate Value</th>
                                                        </cfif>
                                                        <cfif session.col.RawDataPublic EQ 1>
                                                            <th data-field="RawDataPublic">Raw Data</th>
                                                        </cfif> 
                                                    
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    
                                                    <cfoutput query="markings">
                                                    <cfset local.hideDateSeenTempField = 0>
                                                    <cfset local.hideSizesTempField = 0>
                        
                                                    <cfquery name="imageShow" datasource="#request.worldcoversDSN#" >
                                                        SELECT * FROM tblTownmarkImages WHERE ynDeleted = 0 and txtFilename = '#txtDefaultImage#'
                                                    </cfquery>
                        
                                                    
                                                    
                                                    <tr id="#nRawStateDataID#" >
                                                        <td style="display: none;">#nRawStateDataID#</td>
                                                        <td>
                                                            <cfif txtDefaultImage IS NOT "" and imageShow.imageStatus NEQ 'Pending'>
                                                                <cfif nImageCount LTE 1 >
                                                                    <div class="table-image" style="position:relative">
                                                                        <a href="marking-details/?ID=#nRawStateDataID#">
                                                                            <img src="/_images/markings/#txtImageDirectory#/#txtDefaultImage#" title="#nImageCount# Image" width="100" >
                                                                        </a>
                                                                    </div>      
                                                                <cfelse>
                                                                    <div class="table-image" style="position:relative">
                                                                        <a href="marking-details/?ID=#nRawStateDataID#" >
                                                                            <img src="/_images/markings/#txtImageDirectory#/#txtDefaultImage#" title="#nImageCount# Images"  width="100" >
                                                                                <div style="position:absolute;left:0;top:0;">
                                                                                    <i class="fa fa-plus-square" style="color:red;" title="#nImageCount# Images" aria-hidden="true"></i>
                                                                                </div>
                                                                        </a>
                                                                        
                                                                    </div>                                        
                                                                </cfif>
                                                            <cfelse>
                                                                <a href="marking-details/?ID=#nRawStateDataID#"><img src="/_images/markings/photoNA.jpg" width="100"></a>
                                                            </cfif>
                                                            <span style="display: none;">#txtDefaultImage#</span> 
                                                        </td> 
                                                        
                                                        <td title="#txtRawStateData#"><span class="gallery-view-text">Postmark: </span> <a href="marking-details/?ID=#nRawStateDataID#">#txtTownPostmark#</a></td>
                                                        
                                                        <td><span class="gallery-view-text">Town: </span>  #txtTown#</td>
                                                        <td><span class="gallery-view-text">State: </span> #txtState#</td>
                        
                                                        <td nowrap> 
                                                            <span class="gallery-view-text">Date Seen: </span> 
                                                            <cfif txtEarliestUseMonth IS NOT "" OR nEarliestUseDay IS NOT "" OR txtEarliestUseYear IS NOT "">
                                                                <cfset local.hideDateSeenTempField = 1>
                                                                                            
                                                                <cfscript>
                                                                    monthNames = {
                                                                        "01": "Jan", 
                                                                        "02": "Feb", 
                                                                        "03": "March", 
                                                                        "04": "April", 
                                                                        "05": "May", 
                                                                        "06": "June", 
                                                                        "07": "July", 
                                                                        "08": "Aug", 
                                                                        "09": "Sept", 
                                                                        "10": "Oct", 
                                                                        "11": "Nov", 
                                                                        "12": "Dec",
                                                                        "1": "Jan", 
                                                                        "2": "Feb", 
                                                                        "3": "March", 
                                                                        "4": "April", 
                                                                        "5": "May", 
                                                                        "6": "June", 
                                                                        "7": "July", 
                                                                        "8": "Aug", 
                                                                        "9": "Sept"
                                                                    };
                                                                </cfscript>
                        
                                                                <cfif txtEarliestUseMonth IS "" OR nEarliestUseDay IS "">
                                                                    <!--- #txtEarliestUseYear# --->
                                                                    <cfif TRIM(txtEarliestUseYear) IS NOT "">
                                                                        #txtEarliestUseYear#
                                                                    <cfelse>
                                                                        #nEarliestUseYear#
                                                                    </cfif>
                                                                <cfelse>
                                                                
                                                                    <cfif isNumeric(txtEarliestUseMonth)>
                                                                        <cfset monthName = monthNames[txtEarliestUseMonth]>
                                                                    <cfelse>
                                                                        <cfset monthName = txtEarliestUseMonth>
                                                                    </cfif>
                        
                                                                    <!--- #txtEarliestUseMonth#                                   --->
                                                                    #monthName#                                  
                                                                    <cfif TRIM(nEarliestUseDay) IS NOT ""></cfif>
                                                                    #nEarliestUseDay#<cfif TRIM(txtEarliestUseYear) IS NOT "" OR nEarliestUseYear IS NOT "">,</cfif>
                                                                    <!--- #txtEarliestUseYear# --->
                                                                    <cfif TRIM(txtEarliestUseYear) IS NOT "">
                                                                        #txtEarliestUseYear#
                                                                    <cfelse>
                                                                        #nEarliestUseYear#  
                                                                    </cfif>
                                                                </cfif>
                                                            </cfif>
                                                            
                                                            <cfif txtLatestUseMonth IS NOT "" OR nLatestUseDay IS NOT "" OR txtLatestUseYear IS NOT "">
                                                                <cfset local.hideDateSeenTempField = 1>
                                                            
                                                                <cfif txtLatestUseMonth IS "" OR nLatestUseDay IS "">
                                                                    - #txtLatestUseYear#
                                                                <cfelse>
                                                                    <br>
                                                                    <cfscript>
                                                                        monthNames = {
                                                                            "01": "Jan", 
                                                                            "02": "Feb", 
                                                                            "03": "March", 
                                                                            "04": "April", 
                                                                            "05": "May", 
                                                                            "06": "June", 
                                                                            "07": "July", 
                                                                            "08": "Aug", 
                                                                            "09": "Sept", 
                                                                            "10": "Oct", 
                                                                            "11": "Nov", 
                                                                            "12": "Dec",
                                                                            "1": "Jan", 
                                                                            "2": "Feb", 
                                                                            "3": "March", 
                                                                            "4": "April", 
                                                                            "5": "May", 
                                                                            "6": "June", 
                                                                            "7": "July", 
                                                                            "8": "Aug", 
                                                                            "9": "Sept"
                                                                        };
                                                                    </cfscript>
                                                                    <cfif isNumeric(txtLatestUseMonth)>
                                                                        <cfset LatestUseMonth = monthNames[txtLatestUseMonth]>
                                                                    <cfelse>
                                                                        <cfset LatestUseMonth = txtLatestUseMonth>
                                                                    </cfif>
                                                                    #LatestUseMonth#
                                                                    #nLatestUseDay#<cfif TRIM(txtLatestUseYear) IS NOT "">,</cfif>
                                                                    #txtLatestUseYear#
                                                                </cfif>
                                                            </cfif>
                                                            <cfif local.hideDateSeenTempField EQ 0>
                                                                #txtDatesSeen#
                                                            </cfif>
                                                        </td>
                        
                                                        <td>
                                                            <span class="gallery-view-text">Size:</span> 
                                                            <cfif nHeight IS NOT "">
                                                                <cfset local.hideSizesTempField = 1>
                                                                #nHeight#h
                                                            </cfif>
                                                            <cfif nWidth IS NOT "">
                                                                <cfset local.hideSizesTempField = 1>
                                                                #nWidth#w
                                                            </cfif>
                                                            <cfif local.hideSizesTempField EQ 0>
                                                                <cfif txtSizes IS NOT "">
                                                                    <cfif txtTownmarkShape EQ 'Straight Line'>SL-</cfif>
                                                                    #txtSizes#
                                                                <cfelse>
                                                                    --
                                                                </cfif>
                                                            </cfif>
                                                        </td>
                                                        <td>
                                                            <span class="gallery-view-text">Color:</span> 
                                                            <cfif txtTownmarkColor IS NOT "">
                                                                <cfif txtTownmarkColor IS "">-<cfelse>#txtTownmarkColor#</cfif>
                                                            <cfelseif txtColors IS NOT "">
                                                                <cfif txtColors IS "">-<cfelse>#txtColors#</cfif>
                                                            </cfif>
                                                        </td>
                                                        <cfif session.col.TERRITORYPUBLIC EQ 1>
                                                        <td><span class="gallery-view-text">Territory:</span> #txtTerritory#</td>
                                                        </cfif>
                                                        <cfif session.col.ShapePublic EQ 1>
                                                            <td><span class="gallery-view-text">Shape:</span> #txtTownmarkShape#</td>
                                                        </cfif>
                                                        <cfif session.col.RateTextPublic EQ 1>
                                                            <td><span class="gallery-view-text">Rate Text:</span> #txtRates#</td>
                                                        </cfif>
                                                        <cfif session.col.RateValuePublic EQ 1>
                                                            <td><span class="gallery-view-text">Rate Value:</span> #txtTownmarkRateValue#</td>
                                                        </cfif>
                                                        <!--- <cfif session.col.ManuscriptPublic EQ 1>
                                                            <td>#ynManuscript#</td>
                                                        </cfif> --->
                                                        <cfif session.col.RawDataPublic EQ 1>
                                                            <td><span class="gallery-view-text">Raw Data:</span> #txtRawStateData#</td>
                                                        </cfif>  
                                                        <!--- <td style="display:none;">#NEARLIESTUSEYEAR#</td> --->
                                            
                                                    </tr>
                                                    </cfoutput>
                                                </tbody>
                                            </table>
                                    
                                                
                                    <div class="dropdown">
                                        <button class="btn btn-success dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
                                            <i class="fa fa-print" title="Print" style="color:white;" aria-hidden="true"></i> Print
                                        </button>
                                        <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
                                            <li><a href="print-list/" class="dropdown-item" onClick="NewWindow(this.href,'name','1000','800','no','yes');return false;">Version 1</a></li>
                                            <li><a href="print-list-v2/" class="dropdown-item" onClick="NewWindow(this.href,'name','1000','800','no','yes');return false;">Version 2</a></li>
                                        </ul>
                                        <button type="button" onclick="gotoTopFunction()" class="btn btn-primary mt-2" style="float: right;" id="myBtn" title="Go to top">Back to Top</button>
                                 
                                    </div>
                 
                
                                </div>
                            </div>    
                        </div>
                    </div>
                </div>
            </div>
        </div>
	</cfcase>
    <cfcase value="2">

    <cfinvoke component="_components.stateMarkings"
              method="getCachedSearch"
              returnvariable="markings">
    </cfinvoke>
            <div class="row mt-4">
                <div class="col-12"> 
                    <table class="table table-striped table-bordered table-condensed table-hover" id="myTableOff">
                    <thead>
                        <tr>
                            <th style="display: none;">ID</th> 
                            <th>Image</th>
                            <th>Postmark</th>
                            <th>Town</th>
                            <th>State</th>
                            <th>Date Seen</th>
                            <th>Size</th>
                            <th>Colors</th>
                            <cfif session.col.TerritoryPublic EQ 1>
                                <th data-field="TerritoryPublic">Territory</th>
                            </cfif>
                             <cfif session.col.ShapePublic EQ 1>
                                <th data-field="ShapePublic">Shape</th>
                            </cfif>
                            <cfif session.col.RateTextPublic EQ 1>
                                <th data-field="RateTextPublic">Rate Text</th>
                            </cfif>
                            <cfif session.col.RateValuePublic EQ 1>
                                <th data-field="RateValuePublic">Rate Value</th>
                            </cfif>
                            <!--- <cfif session.col.ManuscriptPublic EQ 1>
                                <th data-field="ManuscriptPublic">Manuscript</th>
                            </cfif> --->
                            <cfif session.col.RawDataPublic EQ 1>
                                <th data-field="RawDataPublic">Raw Data</th>
                            </cfif>
                        </tr>
                    </thead>
                    <tbody>
                        <cfoutput query="markings">
                        <tr>
                            <td style="display: none;">#nRawStateDataID#</td>
                            <td>
                                <cfif txtDefaultImage IS NOT "">
                                   <!--- <a href="marking-details/?ID=#nRawStateDataID#"> --->
                                        <img src="/_images/markings/#txtImageDirectory#/#txtDefaultImage#" width="100">
                                    <!--- </a>  --->
                                <!--- <cfelse>                                    
                                    <a href="marking-details/?ID=#nRawStateDataID#">
                                        <img src="/_images/markings/photoNA.jpg" width="100">
                                    </a>                                    --->
                                </cfif>
                                <span style="display: none;">#txtDefaultImage#</span> 
                            </td> 
                            <td title="#txtRawStateData#">
                                <a href="/marking-details/?ID=#nRawStateDataID#">
                                    #txtTownPostmark#
                                </a>
                            </td>
                            <td>#txtTown#</td>
                            <td>#txtState#</td>
                            <td nowrap> 
                                <cfif txtEarliestUseMonth IS NOT "" OR nEarliestUseDay IS NOT "" OR txtEarliestUseYear IS NOT "">
                                    <cfif txtEarliestUseMonth IS "" OR nEarliestUseDay IS "">
                                        #txtEarliestUseYear#
                                    <cfelse>
                                        #txtEarliestUseMonth#
                                        <cfif TRIM(nEarliestUseDay) IS NOT "">, </cfif>
                                        #nEarliestUseDay# #txtEarliestUseYear#
                                    </cfif>
                                </cfif>
                                    
                                <cfif txtLatestUseMonth IS NOT "" OR nLatestUseDay IS NOT "" OR txtLatestUseYear IS NOT "">
                                    <cfif txtLatestUseMonth IS "" OR nLatestUseDay IS "">
                                        - #txtLatestUseYear#
                                    <cfelse>
                                        <br>
                                        #txtLatestUseMonth#
                                        <cfif TRIM(nLatestUseDay) IS NOT "">, </cfif>
                                        #nLatestUseDay# 
                                        #txtLatestUseYear#
                                    </cfif>
                                </cfif>
                                <!---#txtDatesSeen#--->
                                <cfif local.hideDateSeenTempField EQ 0>
                                    #txtDatesSeen#
                                </cfif>
                            </td>
                            <td>
                                <cfif nHeight IS NOT "">
                                    #nHeight#h
                                </cfif>
                                <cfif nWidth IS NOT "">
                                    #nWidth#w
                                </cfif>
                                #txtSizes#
                            </td>
                            <td>
                                <cfif txtTownmarkColor IS NOT "">
                                    <cfif txtTownmarkColor IS "n/a">-<cfelse>#txtTownmarkColor#</cfif>
                                <cfelseif txtColors IS NOT "">
                                    <cfif txtColors IS "n/a">-<cfelse>#txtColors#</cfif>
                                </cfif>
                            </td>
                            <cfif session.col.TERRITORYPUBLIC EQ 1>
                                <td>'#txtTerritory#'</td>
                               </cfif>
                                 <cfif session.col.ShapePublic EQ 1>
                                   <td>'#txtTownmarkShape#'</td>
                               </cfif>
                                <cfif session.col.RateTextPublic EQ 1>
                                   <td>#txtRatesText#</td>
                               </cfif>
                               <cfif session.col.RateValuePublic EQ 1>
                                   <td>#txtValue#</td>
                               </cfif>
                               <!--- <cfif session.col.ManuscriptPublic EQ 1>
                                   <td>#ynManuscript#</td>
                               </cfif> --->
                               <cfif session.col.RawDataPublic EQ 1>
                                   <td>#txtRawStateData#</td>
                               </cfif>  
                        </tr>
                        </cfoutput>
                    </tbody>
                    </table>
                </div>
            </div>    
	</cfcase>
</cfswitch>

<script language="JavaScript">


function handleInputChange() {
    var searchValue = document.getElementById("myTable_filter").querySelector('input[type="search"]').value;
    console.log(searchValue);
    document.getElementById("subsearchValue").value = searchValue;
    localStorage.setItem('subsearchValue', searchValue);
    $.ajax({
        type: 'GET',
        url: '/_components/stateMarkings.cfc', 
        data: {
            method: 'setSessionSubsearchValue', 
            subsearchValue: searchValue
        },
        success: function(response) {
            console.log('Response:', response);
        },
        error: function(xhr, status, error) {            
            console.error('Error:', error);
        }
    });

}

document.addEventListener('DOMContentLoaded', function() {
    var inputField = document.getElementById("myTable_filter").querySelector('input[type="search"]');
    
    if (inputField) {
        inputField.addEventListener("keyup", handleInputChange);
    }


});

function onPageLoad() {
    const urlParams = new URLSearchParams(window.location.search);
    const returnID = urlParams.get('returnID');
    
    if (returnID) {
        console.log('scroll ID-' +returnID );
        var recordElement = document.getElementById(returnID);
        console.log('scroll Id-' +recordElement );
        recordElement.scrollIntoView({ behavior: 'smooth', block: 'start' });
        if (recordElement) {
        }
    }
}

window.onload = onPageLoad;


// function handlePrintClick() {
//     var searchValue = document.getElementById("myTable_filter").querySelector('input[type="search"]').value;
//     console.log(searchValue);
//     document.getElementById("subsearchValue").value = searchValue;

//     $.ajax({
//         type: 'POST',
//         url: '/wwwroot/_components.stateMarkings.cfc', // Update the URL to the appropriate ColdFusion page
//         data: {
//             method: 'setSessionSubsearchValue', // Specify the method name
//             subsearchValue: searchValue
//         },
//         success: function(response) {
//             // Handle success if needed
//              console.log('response');
//             console.log(response);
//         },
//         error: function(xhr, status, error) {
//             // Handle error if needed
//              console.log('response');
//             console.error(error);
//         }
//     });

//     return true;
// }

</script>

<script>

function submitRecord(){

    // document.getElementById('reviewValidation').innerHTML = '';
    // document.getElementById('postMarkValidation').innerHTML = '';

    // document.getElementById('txtEarliestUseMonthValidation').innerHTML = '';
    // document.getElementById('nEarliestUseDayValidation').innerHTML = '';
    // document.getElementById('nEarliestUseYearValidation').innerHTML = '';

    // document.getElementById('txtLatestUseMonthValidation').innerHTML = '';
    // document.getElementById('nLatestUseDayValidation').innerHTML = '';
    // document.getElementById('nLatestUseYearValidation').innerHTML = '';

    // document.getElementById('txtTownmarkShapeValidation').innerHTML = '';
    // document.getElementById('nWidthValidation').innerHTML = '';
    // document.getElementById('nHeightValidation').innerHTML = '';

    // document.getElementById('userEmailValidation').innerHTML = '';



    // var txtPostmark = document.getElementById('txtPostmark').value;
    var nStateID = document.getElementById('nStateID').value;
    var txtUserEmail = document.getElementById('txtUserEmail').value;
    var txtTownPostmark = document.getElementById('txtTownPostmark').value;
    var txtTown = document.getElementById('txtTown').value;
    var txtTerritory = document.getElementById('txtTerritory').value;
    var txtEarliestUseMonth = document.getElementById('txtEarliestUseMonth').value;
    var nEarliestUseDay = document.getElementById('nEarliestUseDay').value;
    var nEarliestUseYear = document.getElementById('nEarliestUseYear').value;
    var txtLatestUseMonth = document.getElementById('txtLatestUseMonth').value;
    var nLatestUseDay = document.getElementById('nLatestUseDay').value;
    var nLatestUseYear = document.getElementById('nLatestUseYear').value;
    var txtTownmarkDateFormat = document.getElementById('txtTownmarkDateFormat').value;
    // var txtDatesSeen = document.getElementById('txtDatesSeen').value;
    // var txtSizes = document.getElementById('txtSizes').value;
    var txtTownmarkShape = document.getElementById('txtTownmarkShape').value;
    var nWidth = document.getElementById('nWidth').value;
    var nHeight = document.getElementById('nHeight').value;
    var txtTownmarkLettering = document.getElementById('txtTownmarkLettering').value;
    var txtTownmarkFraming = document.getElementById('txtTownmarkFraming').value;
    var txtRates = document.getElementById('txtRates').value;
    var txtTownmarkRateLocation = document.getElementById('txtTownmarkRateLocation').value;
    var txtTownmarkRateText = document.getElementById('txtTownmarkRateText').value;
    var txtTownmarkRateValue = document.getElementById('txtTownmarkRateValue').value;
    var txtTownmarkColor = document.getElementById('txtTownmarkColor').value;
    var ynManuscript = document.getElementById('ynManuscript').value;
    var ynBackstamp = document.getElementById('ynBackstamp').value;
    var txtOther = document.getElementById('txtOther').value;
    var ynManuscriptTownmarks = document.getElementById('ynManuscriptTownmarks').value;
    var txtReasonForReview = document.getElementById('txtReasonForReview').value;
    var txtEarliestUseYear = document.getElementById('txtEarliestUseYear').value;
    var txtLatestUseYear = document.getElementById('txtLatestUseYear').value;
    var ynEmailCheck = document.getElementById('ynEmailCheck').checked ? 1 : 0;

    // var isValid = true;

        // if (txtReasonForReview === '') {
        //         document.getElementById('reviewValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (txtTownPostmark === '') {
        //         document.getElementById('postMarkValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (txtUserEmail === '') {
        //         document.getElementById('userEmailValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (txtEarliestUseMonth === '') {
        //         document.getElementById('txtEarliestUseMonthValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (nEarliestUseDay === '') {
        //         document.getElementById('nEarliestUseDayValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (nEarliestUseYear === '') {
        //         document.getElementById('nEarliestUseYearValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (txtLatestUseMonth === '') {
        //         document.getElementById('txtLatestUseMonthValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (nLatestUseDay === '') {
        //         document.getElementById('nLatestUseDayValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (nLatestUseYear === '') {
        //         document.getElementById('nLatestUseYearValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (txtTownmarkShape === 'n/a') {
        //         document.getElementById('txtTownmarkShapeValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (nWidth === '') {
        //         document.getElementById('nWidthValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }

        // if (nHeight === '') {
        //         document.getElementById('nHeightValidation').innerHTML = '<span style="color: red;">This field is required.</span>';
        //         isValid = false;
        // }



// if(isValid){
    $.ajax({
        type : "post",
        url: '/_components/mycomp.cfc?method=demoAddUnlistedRecord',
        //url: '/_components/mycomp.cfc?method=addUnlistedRecord',
        // processData: false, 
        // contentType: false,
        data:{

            // txtPostmark: txtPostmark,
            nStateID: nStateID,
            txtUserEmail: txtUserEmail,
            txtTownPostmark: txtTownPostmark,
            txtTown: txtTown,
            txtTerritory: txtTerritory,
            txtEarliestUseMonth: txtEarliestUseMonth,
            nEarliestUseDay: nEarliestUseDay,
            nEarliestUseYear: nEarliestUseYear,
            // nEarliestUseYear: nEarliestUseYear,
            txtLatestUseMonth: txtLatestUseMonth,
            nLatestUseDay: nLatestUseDay,
            nLatestUseYear: nLatestUseYear,
            txtTownmarkDateFormat: txtTownmarkDateFormat,
            // txtDatesSeen: txtDatesSeen,
            // txtSizes: txtSizes,
            txtTownmarkShape: txtTownmarkShape,
            nWidth: nWidth,
            nHeight: nHeight,
            txtTownmarkLettering: txtTownmarkLettering,
            txtTownmarkFraming: txtTownmarkFraming,
            txtRates: txtRates,
            txtTownmarkRateLocation: txtTownmarkRateLocation,
            txtTownmarkRateText: txtTownmarkRateText,
            txtTownmarkRateValue: txtTownmarkRateValue,
            txtTownmarkColor: txtTownmarkColor,
            ynManuscript: ynManuscript,
            ynBackstamp: ynBackstamp,
            txtOther: txtOther,
            ynManuscriptTownmarks: ynManuscriptTownmarks,
            txtReasonForReview: txtReasonForReview,
            txtEarliestUseYear: txtEarliestUseYear,
            txtLatestUseYear: txtLatestUseYear,
            ynEmailCheck: ynEmailCheck,

        },
        success: function(response) {
            alert('Your data is added successfully');
            console.log('Response:', response);
            $('#recordModal').modal('hide');
            // $('#txtPostmark').val('');
            $('#nStateID').val('');
            //$('#txtUserEmail').val('');
            $('#txtTownPostmark').val('');
            $('#txtTown').val('');
            $('#txtTerritory').val('');
            $('#txtEarliestUseMonth').val('');
            $('#nEarliestUseDay').val('');
            $('#nEarliestUseYear').val('');
            $('#txtLatestUseMonth').val('');
            $('#nLatestUseDay').val('');
            $('#nLatestUseDay').val('');
            $('#nLatestUseYear').val('');
            $('#txtTownmarkDateFormat').val('');
            // $('#txtDatesSeen').val('');
            // $('#txtSizes').val('');
            $('#txtTownmarkShape').val('');
            $('#nWidth').val('');
            $('#nHeight').val('');
            $('#txtTownmarkLettering').val('');
            $('#txtTownmarkFraming').val('');
            $('#txtRates').val('');
            $('#txtTownmarkRateLocation').val('');
            $('#txtTownmarkRateText').val('');
            $('#txtTownmarkRateValue').val('');
            $('#txtTownmarkColor').val('');
            $('#ynManuscript').val('');
            $('#ynBackstamp').val('');
            $('#txtOther').val('');
            $('#ynManuscriptTownmarks').val('');
            $('#txtReasonForReview').val('');
            $('#txtEarliestUseYear').val('');
            $('#txtLatestUseYear').val('');
            $('#ynEmailCheck').val('');
         },
         error: function(xhr, status, error) {
            console.error('Error:', error);
         }
    })
// }

}



function openModal() {

    var modal = document.createElement('div');
    modal.className = 'modal fade';
    modal.id = 'recordModal';
    modal.tabIndex = '-1';
    modal.role = 'dialog';
    modal.setAttribute('aria-labelledby', 'recordModalLabel');
    modal.setAttribute('aria-hidden', 'true');
    modal.style.width = '50%';
    modal.style.margin = '0 0 0 25%';

    var modalDialog = document.createElement('div');
    modalDialog.className = 'modal-dialog';
    modalDialog.role = 'document';

    var modalContent = document.createElement('div');
    modalContent.className = 'modal-content';
    
    // Update modal content with your header, body, and footer content
    modalContent.innerHTML = `
        <div class="modal-header">
            <h5 class="modal-title" id="recordModalLabel">Submit an Unlisted marking</h5>
            
        </div>
        <div class="modal-body" style="max-height: 400px; overflow-y: auto;" >
            
            <div id="myContent" style="background-color: whitesmoke; padding:12px;" class="row">
                <form id="uploadRecord" method="post" enctype="multipart/form-data">
                    

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">State:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="nStateID" id="nStateID" class="form-control">
                                <cfoutput query="states">
                                    <option value="#nStateID#">#txtState#</option>
                                </cfoutput>
                            </select>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Marking Text:</div>
                        <div class="col-lg-9 fieldValue">
                            <input id="txtTownPostmark" type="Text" name="txtTownPostmark"  maxlength="150" class="form-control">
                            <div id="postMarkValidation" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Town:</div>
                        <div class="col-lg-9 fieldValue">
                            <input id="txtTown" type="Text" name="txtTown" list="ItemList"  maxlength="50" class="form-control" >
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Territory:</div>
                        <div class="col-lg-9 fieldValue">
                            <input id="txtTerritory" type="Text" name="txtTerritory"  maxlength="50" class="form-control">
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Earliest Use:</div>
                         <div class="col-lg-9 fieldValue">
                            <div class="row mb-2">
                                <div class="col-lg-4">
                                    <select id="txtEarliestUseMonth" name="txtEarliestUseMonth" class="form-control">
                                        <option value="">Select Month</option>
                                        <option value="1">January</option>
                                        <option value="2">February</option>
                                        <option value="3">March</option>
                                        <option value="4">April</option>
                                        <option value="5">May</option>
                                        <option value="6">June</option>
                                        <option value="7">July</option>
                                        <option value="8">August</option>
                                        <option value="9">September</option>
                                        <option value="10">October</option>
                                        <option value="11">November</option>
                                        <option value="12">December</option>
                                    </select>
                                   <div id="txtEarliestUseMonthValidation" class="validation-msg"></div>
                                </div>
                                <div class="col-lg-4">
                                    <input id="nEarliestUseDay" type="Text" name="nEarliestUseDay"  maxlength="50" class="form-control" validate="integer"  placeholder="Day">
                                    <div id="nEarliestUseDayValidation" class="validation-msg"></div>
                                </div>
                                <div class="col-lg-4">
                                    <input id="nEarliestUseYear" type="Text" name="nEarliestUseYear"  validate="integer" required="No"  maxlength="4" class="form-control" placeholder="Year">
                                    <div id="nEarliestUseYearValidation" class="validation-msg"></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Latest Use:</div>
                        <div class="col-lg-9 fieldValue">
                            <div class="row mb-2">
                                <div class="col-lg-4">
                                    <select id="txtLatestUseMonth" name="txtLatestUseMonth" class="form-control">
                                        <option value="">Select Month</option>
                                        <option value="1">January</option>
                                        <option value="2">February</option>
                                        <option value="3">March</option>
                                        <option value="4">April</option>
                                        <option value="5">May</option>
                                        <option value="6">June</option>
                                        <option value="7">July</option>
                                        <option value="8">August</option>
                                        <option value="9">September</option>
                                        <option value="10">October</option>
                                        <option value="11">November</option>
                                        <option value="12">December</option>
                                    </select>
                                   <div id="txtLatestUseMonthValidation" class="validation-msg"></div>
                                </div>
                                <div class="col-lg-4">
                                    <input id="nLatestUseDay" type="Text" name="nLatestUseDay"  maxlength="50" class="form-control" validate="integer"  placeholder="Day">
                                    <div id="nLatestUseDayValidation" class="validation-msg"></div>
                                </div>
                                <div class="col-lg-4">
                                    <input id="nLatestUseYear" type="Text" name="nLatestUseYear"  validate="integer" required="No"  maxlength="4" class="form-control" placeholder="Year">
                                    <div id="nLatestUseYearValidation" class="validation-msg"></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    
                    
                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Date Format:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkDateFormat" id="txtTownmarkDateFormat" class="form-control">
                                <option value="n/a">n/a</option>
                                <cfoutput query="qryTownmarkDateFormats">
                                    <option value="#txtTownmarkDateFormat#">#txtTownmarkDateFormat#</option>
                                </cfoutput>
                            </select>
                        </div>
                    </div>

                    

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Townmark Shape:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkShape" id="txtTownmarkShape" class="form-control">
                                <option value="n/a">n/a</option>
                                <cfoutput query="qryTownmarkShapes">
                                    <option value="#txtTownmarkShape#">#txtTownmarkShape#</option>
                                </cfoutput>
                            </select> 
                            <div id="txtTownmarkShapeValidation" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Dimensions:</div>
                        <div class="col-lg-9 fieldValue">
                            <div class="row mb-2"> 
                                <div class="col-lg-6">
                                    <input id="nWidth" type="Text" name="nWidth"  maxlength="50" class="form-control" validate="float" placeholder="Width">
                                    <div id="nWidthValidation" class="validation-msg"></div>
                                </div>
                                <div class="col-lg-6">
                                   <input id="nHeight" type="Text" name="nHeight"  maxlength="50" class="form-control" validate="float"  placeholder="Height">
                                   <div id="nHeightValidation" class="validation-msg"></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Lettering:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkLettering" id="txtTownmarkLettering" class="form-control">
                                <cfoutput query="qryTownmarkLettering">
                                    <option value="#txtTownmarkLettering#">#txtTownmarkLettering#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Framing:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkFraming" id="txtTownmarkFraming" class="form-control"> 
                                <option value="n/a">n/a</option>
                                <cfoutput query="qryTownmarkFraming">
                                    <option value="#txtTownmarkFraming#">#txtTownmarkFraming#</option>
                                </cfoutput>
                            </select>  
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Rate Text:</div>
                        <div class="col-lg-9 fieldValue">
                            <input id="txtRates" type="Text" name="txtRates"  maxlength="250" class="form-control">  
                        </div>
                    </div>
                    
                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Rate Location:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkRateLocation" id="txtTownmarkRateLocation" class="form-control"> 
                                <option value="n/a">n/a</option>
                                <cfoutput query="qryTownmarkRateLocations">
                                    <option value="#txtTownmarkRateLocation#">#txtTownmarkRateLocation#</option>
                                </cfoutput>
                            </select>  
                        </div>
                    </div>


                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Free/Paid:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkRateText" id="txtTownmarkRateText" class="form-control"> 
                                <option value="n/a">n/a</option>
                                <cfoutput query="qryTownmarkRateText">
                                    <option value="#txtTownmarkRateText#">#txtTownmarkRateText#</option>
                                </cfoutput>
                            </select>   
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Rate Value:</div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkRateValue" id="txtTownmarkRateValue" class="form-control"> 
                                <option value="n/a">n/a</option>
                                <cfoutput query="qryTownmarkRateValues">
                                    <option value="#txtTownmarkRateValue#">#txtTownmarkRateValue#</option>
                                </cfoutput>
                            </select>   
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Color: </div>
                        <div class="col-lg-9 fieldValue">
                            <select name="txtTownmarkColor" id="txtTownmarkColor" class="form-control"> 
                                <option value="n/a">n/a</option>
                               
                                <cfoutput query="qryTownmarkColors">
                                   
                                    <option value="#txtTownmarkColor#">#txtTownmarkColor#</option>
                                </cfoutput>
                            </select>    
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Contains Manuscript: </div>
                        <div class="col-lg-9 fieldValue">
                            <select name="ynManuscript" id="ynManuscript" class="form-control">
                                <option value="0" >No</option>
                                <option value="1" >Yes</option>
                            </select> 
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Backstamp: </div>
                        <div class="col-lg-9 fieldValue">
                            <select name="ynBackstamp" id="ynBackstamp" class="form-control">
                                <option value="0" >No</option>
                                <option value="1" >Yes</option>
                            </select> 
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Notes: </div>
                        <div class="col-lg-9 fieldValue">
                            <input id="txtOther" type="Text" name="txtOther"  class="form-control"> 
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Manuscript: </div>
                        <div class="col-lg-9 fieldValue">
                            <select name="ynManuscriptTownmarks" id="ynManuscriptTownmarks" class="form-control">
                                <option value="0" >No</option>
                                <option value="1" >Yes</option>
                            </select>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Reason For Review: </div>
                        <div class="col-lg-9 fieldValue">
                            <input type="Text" name="txtReasonForReview" id="txtReasonForReview"  class="form-control" maxlength="50">
                            <div id="reviewValidation" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Earliest Use Year: </div>
                        <div class="col-lg-9 fieldValue">
                            <input type="Text" name="txtEarliestUseYear" id="txtEarliestUseYear"  class="form-control" maxlength="50">
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Latest Use Year: </div>
                        <div class="col-lg-9 fieldValue">
                            <input type="Text" name="txtLatestUseYear" id="txtLatestUseYear"  class="form-control" maxlength="50">
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Submitter Email:</div>
                        <div class="col-lg-9 fieldValue">
                            <cfif StructKeyExists(session, "client") AND StructKeyExists(session.client, "email") AND session.client.email NEQ "">
                                <cfset submitterEmail = session.client.email>
                            </cfif>
                            <cfoutput> 
                                <input id="txtUserEmail" type="Text" name="txtUserEmail" value="#submitterEmail#" maxlength="50" class="form-control" readonly>
                            </cfoutput>
                            <div id="userEmailValidation" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-3 fieldName">Would you like to receive an email after the admin has seen it? </div>
                        <div class="col-lg-9 fieldValue">
                            <input type="checkbox" name="ynEmailCheck" id="ynEmailCheck" >
                        </div>
                    </div>
   
                </form>
            </div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-secondary" onclick="closeRecordModal()">Close</button>
            <button type="button" class="btn btn-primary" onclick="submitRecord()">Save Record</button>
        </div>
    `;

    
    modalDialog.appendChild(modalContent);
    modal.appendChild(modalDialog);
    document.body.appendChild(modal);

    // Show the modal using jQuery
    $('#recordModal').modal('show');
}

function closeRecordModal() {
    // Manually hide the modal using jQuery
    $('#recordModal').modal('hide');
}



function toggleForm() {
            var form = document.getElementById("addColumn");
            form.style.display = (form.style.display === "none") ? "block" : "none";
        }


        $('#advanceSearchResult').click(function() {
            $('#advanceSearchContainer').toggle();
            document.getElementById("StateID_chosen").style.width = "50%";
        });


        function gotoTopFunction() {
            document.body.scrollTop = 0;
            document.documentElement.scrollTop = 0;
            e.preventDefault();
        }


</script>
<script>
    $('#galleryViewBtn').on('click', function() {
        var scrollPos = $(window).scrollTop();

        // Toggle classes on searchResultTable
        $('#searchResultTable').addClass('gallery-view').removeClass('list-view');
        
        // Toggle classes on buttons
        $(this).addClass('active');
        $('#listViewBtn').removeClass('active');

        $(window).scrollTop(scrollPos);
    });

    $('#listViewBtn').on('click', function() {
        var scrollPos = $(window).scrollTop();

        // Toggle classes on searchResultTable
        $('#searchResultTable').addClass('list-view').removeClass('gallery-view');
        
        // Toggle classes on buttons
        $(this).addClass('active');
        $('#galleryViewBtn').removeClass('active');

        $(window).scrollTop(scrollPos);
    });
    const redirectToLogin = (() => {
        window.location.href='/login';
    })
</script>
<style>
    body{
        overflow-x:hidden;
    }
    .modal.show .modal-dialog {
        max-width: 100%;
    }
    @media screen and (max-width:1200px){
        div#recordModal {
            width: 90% !important;
            margin: auto !important;
            left: 0;
            right: 0;
        }
    }

    @media screen and (max-width:991px){
        div#recordModal .col-lg-3.fieldName {
            font-size: 14px;
            margin-bottom: 5px;
        }
        div#myTable_paginate {
            white-space: break-spaces;
        }
        div#recordModal {
            width: 100% !important;
            margin: 0 !important;
            padding: 0 !important;
        }
        form#uploadRecord {
            padding: 0;
        }
        .modal.show .modal-dialog {
            padding: 15px;
        }
        .col-lg-9.fieldValue .row.mb-2 .col-lg-6:not(last-child), .col-lg-9.fieldValue .row.mb-2 .col-lg-4:not(last-child) {
            margin-bottom: 10px;
        }

    }
    table.dataTable.dtr-inline.collapsed>tbody>tr[role="row"]>td.dtr-control:before, table.dataTable.dtr-inline.collapsed>tbody>tr[role="row"]>th.dtr-control:before {
        border: 2px solid #212121;
        box-shadow: 0 0 3px #212121;
        background-color: #212121;
    }
    .dataTables_wrapper .dataTables_scroll {
        overflow: auto;
    }
    /* .dataTables_wrapper .dataTables_scroll div.dataTables_scrollBody{
        overflow: hidden !important;
    } */
    @media screen and (max-width:768px){
        div#imageModal {
            width: 100% !important;
            margin-left: 0 !important;
        }
    }
    @media screen and (max-width: 768px) {
    table#myTable {
        display: block;
        /* overflow-x: auto; */
        width: 100%;
    }
}
</style>
