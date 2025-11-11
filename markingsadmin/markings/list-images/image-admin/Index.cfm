<cfsilent>
	<cf_security version="1" adminOnly="0">
    <cfparam name="url.action" default="">
    <cfparam name="url.actionText" default="">
    <cfparam name="url.ID" default="0">
    <cfparam name="url.ImageID" default="0">
    <cfparam name="form.formAction" default="">
        
    <cfif url.action IS "deleteImage">
        <!--- Delete Image --->
        <cfinvoke component             =    "_components.townmarkImages" 
                  method                =    "deleteData" 
                  RawStateDataID        =    "#url.ID#" 
                  TownmarkImageID       =    "#url.ImageID#" 
                  returnvariable        =    "CRUDinfo">
        </cfinvoke>
        
    <cfelseif url.action IS "moveUP">
        <!--- Move Image UP --->
        <cfinvoke component             =    "_components.townmarkImages" 
                  method                =    "moveUp" 
                  nRawStateDataID       =    "#url.ID#" 
                  nTownmarkImageID      =    "#url.ImageID#">
        </cfinvoke>
        
    <cfelseif url.action IS "moveDown">
        <!--- Move Image DOWN --->
        <cfinvoke component             =    "_components.townmarkImages" 
                  method                =    "moveDown" 
                  nRawStateDataID       =    "#url.ID#" 
                  nTownmarkImageID      =    "#url.ImageID#">
        </cfinvoke>

    </cfif> 
    
        <cfif url.action IS "approveImage">
            <cfinvoke component             =    "_components.townmarkImages" 
                    method                =    "approveImage" 
                    RawStateDataID        =    "#url.ID#" 
                    TownmarkImageID       =    "#url.ImageID#" 
                    returnvariable        =    "CRUDinfo">
            </cfinvoke>
          </cfif>
    

    <cfif form.formAction IS NOT "">
        <cfif form.formAction IS "Update">
            <!--- Update Image --->
            <cfinvoke component             =    "_components.townmarkImages" 
                      method                =    "updateData" 
                      argumentcollection    =    "#form#" 
                      returnvariable        =    "CRUDinfo">
            </cfinvoke>
        <cfelseif form.formAction IS "Add">
            <!--- Add New Image --->
            <cfinvoke component             =    "_components.townmarkImages" 
                      method                =    "addData" 
                      argumentcollection    =    "#form#" 
                      returnvariable        =    "CRUDinfo">
            </cfinvoke> 
        </cfif> 
    </cfif>
        
    <cfif !isNumeric(url.ID)>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              ActiveOnly        =    "0" 
              RawStateDataID    =    "#url.ID#" 
              StateID           =     #session.admin.currentStateID#
              returnvariable    =    "markingInfo">
    </cfinvoke>
        
    <cfif markingInfo.recordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
            
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              StateID           =    "#markingInfo.nStateID#" 
              returnvariable    =    "stateInfo">
    </cfinvoke>
        
    <cfif stateInfo.recordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
        
    <cfinvoke component         =    "_components.townmarkImages" 
              method            =    "getList" 
              RawStateDataID    =    "#url.ID#" 
              StateID           =    "#session.admin.currentStateID#"
              returnvariable    =    "markingImages">
    </cfinvoke>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Marking Images</title>
    <cf_adminMetaData loadJQuery="1">
        
    <script language="javascript"> 
    function toggleIt(showHideDiv, switchTextDiv) {
        var ele = document.getElementById(showHideDiv);
        var text = document.getElementById(switchTextDiv);
        if(ele.style.display == "block") {
            ele.style.display = "none";
            text.innerHTML = "more details";
        }
        else {
            ele.style.display = "block";
            text.innerHTML = "close details";
        }
    }
    </script>
        
    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ],[1, "asc" ]], 
            stateSave:      no,
            pageLength:     10,
            responsive:     true, 
            lengthMenu:     [[10, 25, 50, 100, 150, 200, -1], [10, 25, 50, 100, 150, 200, "All"]],
            scrollX:        true,
            scrollY:        true,
            scrollCollapse: true,
            bFilter:        false, // search form
            bPaginate:      false, // pagination
            bInfo:          false
        });
    } );
    </script>
        
    <script language="JavaScript">
        function deleteImage(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to delete this Image?")) {
                location.replace('?action=deleteImage&ID=<cfoutput>#url.ID#</cfoutput>&ImageID='+ item_id);
            };
        };

        function approveImage(item_id){
            if(confirm("Are you sure you want to Approve this Image?")){
            location.replace('?action=approveimage&ID=<cfoutput>#url.ID#</cfoutput>&ImageID='+ item_id);
            }
        }

        
    </script>
</head>
    
<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">
                    Marking Images
                    <cfif form.FormAction IS NOT "">
                        <cfif isDefined('CRUDinfo') AND CRUDinfo.errorMessage IS NOT "">
                            <span style="color:red;"><cfoutput>#CRUDinfo.errorMessage#</cfoutput></span>
                        </cfif>
                        <span style="color:red;">saved</span>
                    </cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/list-images/?WithImages=0">Images</a></li>
					<li class="breadcrumb-item active" aria-current="page">Marking Images</li> 
				</ol>
			</nav>
		</div>
	</div>
    
    <!--- List Of Existing Images --->
    <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" data-page-length="50">
    <thead>
        <th data-field="Thumbnail">Thumbnail</th>
        <th data-field="Main" style="text-align: center;">Main Image</th>
        <!---
        <th data-field="Order">Order</th>
        <th data-field="Filename">Filename</th>
        --->
        <th data-field="View">View</th>
        <th data-field="Details">Details</th>
        
            <cfif session.admin.isadmin EQ 1>
                <th data-field="Status" >Status</th>
                <th data-field="Submitter-Name" >Submitter Name</th>
                <th data-field="Submitter-Email" >Submitter Email</th>

            </cfif>

            
                <cfif session.admin.isadmin EQ 0>
                    <th data-field="Status" >Email Checkbox </th>
                </cfif>
            
        
        <th data-field="action" class="text-center nosort">Actions</th>
    </thead>
    <tbody>
        <cfif markingImages.recordCount EQ 0>
            <td colspan="7">No Images Found</td>
        </cfif>
        <cfoutput query="markingImages">
           
        <tr>
            <td><a href="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#" target="_blank"><img src="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#" width="200"></a></td>
            <td style="text-align: center;">
                <cfif ynMainImage EQ 1>
                    <i class="fa fa-check-square-o" aria-hidden="true"></i>
                <cfelse>
                    <i class="fa fa-square-o" aria-hidden="true"></i>
                </cfif>
            </td>
            <!--- 
            <td>#nOrder#</td>
            <td>#txtFilename#</td>
            --->
            <td>#txtView#</td>
            <td>#txtDetails#</td>
            
                <cfif session.admin.isadmin EQ 1 >
                    <td>#imageStatus#</td>
                    <td>#submitterName#</td>
                    <td>#submitterEmail#</td>

                </cfif>

                
                    <cfif session.admin.isadmin EQ 0>
                        <td>
                            <input type="checkbox" onclick="ChangeValue()" name="EmailCheck" id="EmailCheck"  value="1">
                        </td>
                    </cfif>
                
            
            <td class="text-center" nowrap>
                <cfif imageStatus EQ 'Deleting' and session.admin.isadmin EQ 0 >

                    <cfelse>
                <a href="?ID=#url.ID#&ImageID=#nTownmarkImageID#&action=edit"><i class="fa fa-pencil-square-o" aria-hidden="true" title="Edit Image"></i></a>&nbsp;
                <a href="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#" target="_blank"><i class="fa fa-picture-o" aria-hidden="true" title="View Image"></i></a>&nbsp;
                <!--- Move Up/Down --->
                <cfif markingImages.recordCount EQ 1>
                    <!--- only 1 image --->
                    <a href="javascript:void(0)"><i class="fa fa-arrow-up" aria-hidden="true" title="It Sure Is Lonely At The Top" style="color:silver;"></i></a>&nbsp;
                    <a href="javascript:void(0)"><i class="fa fa-arrow-down" aria-hidden="true" title="Don't Do It!" style="color:silver;"></i></a>&nbsp;                    
                <cfelse>
                    <!--- more than 1 image --->
                    <cfif CurrentROW EQ 1>
                        <a href="javascript:void(0)"><i class="fa fa-arrow-up" aria-hidden="true" title="Really? You Can't Move Up Any More. Be Happy!" style="color:silver;"></i></a>&nbsp;
                    <cfelse>
                        <a href="?ID=#url.ID#&ImageID=#nTownmarkImageID#&action=moveUp"><i class="fa fa-arrow-up" aria-hidden="true" title="Move Up"></i></a>&nbsp;
                    </cfif>
                    <cfif CurrentROW EQ markingImages.recordCount>
                        <a href="javascript:void(0)"><i class="fa fa-arrow-down" aria-hidden="true" title="You Can't Move Down Any More. You've Hit Rock-Bottom!" style="color:silver;"></i></a>&nbsp;
                    <cfelse>
                        <a href="?ID=#url.ID#&ImageID=#nTownmarkImageID#&action=moveDown"><i class="fa fa-arrow-down" aria-hidden="true" title="Move Down"></i></a>&nbsp;
                    </cfif>
                </cfif>
                <!--- Delete --->
                <a href="javascript: deleteImage('#nTownmarkImageID#')"><i class="fa fa-trash" aria-hidden="true" style="color:red;" title="Delete Image"></i></a>

                <!--- Approve Image --->
                
                    <cfif session.admin.isadmin EQ 1>
                        <cfif imageStatus NEQ 'Approved' >
                            <a href="javascript: approveImage('#nTownmarkImageID#')"><i class="fa fa-check" aria-hidden="true" style="color:green;" title="Approve Image"></i></a>
                        </cfif>
                    </cfif>

                </cfif> 

            </td>
            
        </tr>
        </cfoutput>
        </tbody>
    </table> 
    
    <!--- Add Image Form --->
    <cfif url.action IS NOT "edit">
        <p>[ <a href="javascript:toggleIt('myContent','myHeader');">Add New Images</a> ]</p>
        <a href="/markingsadmin/markings/details/?RawStateDataID=<cfoutput>#url.ID#</cfoutput>" class="btn btn-primary btn-sm">
            <strong class="fa-lg">Back</strong>
          </a>
        
        <!--- Add Image Form ---> 
        <div id="myContent" style="display:none; background-color: whitesmoke; padding:12px;">
            <cfform method="post" action="/markingsadmin/markings/list-images/image-admin/?ID=#url.ID#" enctype="multipart/form-data">
                <div class="row mt-4">
                    <div class="col-lg-3 fieldName">File: (ONLY png,jpg,jpeg)</div>
                    <div class="col-lg-4 fieldValue">
                        <cfinput id="txtFilename" type="File" name="txtFilename" class="form-control" required="Yes" message="Image is required. (Only JPG, JPEG, and PNG accepted)">
                    </div>
                    <div class="col-lg-5">&nbsp;</div>
                </div>
                <div class="row mb-2">
                    <div class="col-lg-3 fieldName">Default Image:</div> 
                    <div class="col-lg-4 fieldValue">
                        <select name="ynMainImage" class="form-control">
                            <option value="0">No</option>
                            <option value="1">Yes</option>
                        </select>
                    </div>
                    <div class="col-lg-5">&nbsp;</div>
                </div>
                <div class="row mt-4">
                    <div class="col-lg-3 fieldName">View:</div>
                    <div class="col-lg-4 fieldValue">
                        <select name="txtView" class="form-control">
                            <option value=""></option>
                            <option value="Front">Front</option>
                            <option value="Back">Back</option>
                            <option value="Details">Details</option>
                        </select>
                    </div>
                    <div class="col-lg-5">&nbsp;</div>
                </div>
                <div class="row mt-4">
                    <div class="col-lg-3 fieldName">Description/Notes:</div>
                    <div class="col-lg-4 fieldValue">
                        <cfinput id="txtDetails" type="Text" name="txtDetails" class="form-control" maxlength="100">
                    </div>
                    <div class="col-lg-5">&nbsp;</div>
                </div>

                
                    <cfif session.admin.isadmin EQ 0>
                    <div class="row mt-4">
                        <div class="col-lg-3 fieldName" title="ynEmailCheck">Please email me when this Image has been reviewed by the administrator:</div>
                            <div class="col-lg-4 fieldValue">
                                <input type="checkbox" name="ynEmailCheck" id="ynEmailCheck" checked  value = 1 >
                            </div>
                        <div class="col-lg-5">&nbsp;</div>
                    </div>
                </cfif>
            

                <div class="row mt-4">
                    <div class="col-lg-3 fieldName">&nbsp;</div>
                    <div class="col-lg-4 fieldValue">
                        <cfinput name="nRawStateDataID" value="#URL.ID#" type="hidden"> 
                        <cfinput name="nStateID" value="#session.admin.currentStateID#" type="hidden"> 
                        <cfinput name="stateDirectory" value="#stateInfo.txtImageDirectory#" type="hidden"> 
                        <button type="submit" name="FormAction" value="Add" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg"> SAVE </strong></button>
                        <a href="javascript:toggleIt('myContent','myHeader');" class="btn btn-danger btn-sm"><span class="fa fa-ban"></span><strong class="fa-lg"> Cancel</strong></a>
                    </div>
                    <div class="col-lg-5">&nbsp;</div>
                </div>
            </cfform>
        <cfelse>
            <!--- Edit Form --->
            <cfinvoke component         =    "_components.townmarkImages" 
                      method            =    "getList" 
                      RawStateDataID    =    "#url.ID#"
                      TownmarkImageID   =    "#url.ImageID#"
                      StateID           =    "#session.admin.currentStateID#"
                      returnvariable    =    "imageInfo">
            </cfinvoke>

            <div id="editForm" style="background-color: whitesmoke; padding:12px;">
                <cfform method="post" action="/markingsadmin/markings/list-images/image-admin/?ID=#url.ID#" enctype="multipart/form-data">
                    <div class="row mb-2">
                        <div class="col-lg-3 fieldName">Default Image:</div> 
                        <div class="col-lg-4 fieldValue">
                            <select name="ynMainImage" class="form-control">
                                <option value="0" <cfif imageInfo.ynMainImage EQ 0>selected</cfif>>No</option>
                                <option value="1" <cfif imageInfo.ynMainImage EQ 1>selected</cfif>>Yes</option>
                            </select>
                        </div>
                        <div class="col-lg-5">&nbsp;</div>
                    </div>
                    <div class="row mt-4">
                        <div class="col-lg-3 fieldName">View:</div>
                        <div class="col-lg-4 fieldValue">
                            <select name="txtView" class="form-control">
                                <option value="" <cfif imageInfo.txtView IS "">selected</cfif>></option>
                                <option value="Front" <cfif imageInfo.txtView IS "Front">selected</cfif>>Front</option>
                                <option value="Back" <cfif imageInfo.txtView IS "Back">selected</cfif>>Back</option>
                                <option value="Details" <cfif imageInfo.txtView IS "Details">selected</cfif>>Details</option>
                            </select>
                        </div>
                        <div class="col-lg-5">&nbsp;</div>
                    </div>
                    <div class="row mt-4">
                        <div class="col-lg-3 fieldName">Description/Notes:</div>
                        <div class="col-lg-4 fieldValue">
                            <cfinput id="txtDetails" type="Text" name="txtDetails" value="#imageInfo.txtDetails#" class="form-control" maxlength="100">
                        </div>
                        <div class="col-lg-5">&nbsp;</div>
                    </div>

                    <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90' >
                        <div class="row mt-4">
                            <div class="col-lg-4 fieldName" title="ynEmailCheck">Please email me when this Image has been reviewed by the administrator:</div>
                                <div class="col-lg-8 fieldValue">
                                    <input type="checkbox" name="ynEmailCheck" id="ynEmailCheck" checked  value = 1 >
                                </div>
                            <div class="col-lg-5">&nbsp;</div>
                        </div>
                    </cfif> --->

                    <div class="row mt-4">
                        <div class="col-lg-3 fieldName">&nbsp;</div>
                        <div class="col-lg-4 fieldValue">
                            <cfinput name="nRawStateDataID" value="#URL.ID#" type="hidden"> 
                            <cfinput name="nTownmarkImageID" value="#imageInfo.nTownmarkImageID#" type="hidden"> 
                            <cfinput name="nStateID" value="#session.admin.currentStateID#" type="hidden"> 
                            <cfinput name="stateDirectory" value="#stateInfo.txtImageDirectory#" type="hidden"> 
                            <button type="submit" name="FormAction" value="Update" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg"> SAVE </strong></button>
                            <a href="/markingsadmin/settings/states/markings/images/?ID=<cfoutput>#url.ID#</cfoutput>" class="btn btn-danger btn-sm"><span class="fa fa-ban"></span><strong class="fa-lg"> Cancel</strong></a>
                        </div>
                        <div class="col-lg-5">&nbsp;</div>
                    </div>
                </cfform>

                <cfform method="post" action="" id="checkboxvalue">
                    <cfinput type="hidden" value="1" name="changeCheckBoxValue">
                </cfform>

            </div>
            
        </cfif>
        
    </div>
</div>
<!--- <cfdump var="#url.ID#" abort="true"> --->

<cf_adminFooter version="1">

    <script language="JavaScript" >
        function ChangeValue() {
            var EmailCheck = document.getElementById('EmailCheck');
            var valueToSend = EmailCheck.checked ? 1 : 0; // If checked, value is 1, otherwise 0
            var RawStateDataID = <cfoutput>#url.ID#</cfoutput>
            console.log(RawStateDataID);
            
           
            $.ajax({
                type: "post",
                url: '/_components/mycomp.cfc?method=addcheckboxvalue',
                data: {
                    EmailCheck: valueToSend,
                    RawStateDataID: RawStateDataID,
                },
                success: function(response) {
                    console.log('Response:', response);
                },
                error: function(xhr, status, error) {
                    console.error('Error:', error);
                }
            });
        }


    //     function ChangeValue() {
    //     var checkbox = document.getElementById("EmailCheck");
    //     var form = document.getElementById("checkboxvalue");

    //     // Check if the checkbox and form exist
    //     if (checkbox && form) {
    //         // Check if the checkbox is checked
    //         if (checkbox.checked) {
    //             // Change the value of the hidden input field to 1
    //             form.changeCheckBoxValue.value = "1";
    //         } else {
    //             // Change the value of the hidden input field to 0
    //             form.changeCheckBoxValue.value = "0";
    //         }
    //     }
    // }

    </script>
    

</body>
</html>