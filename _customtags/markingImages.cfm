<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.MarkingID" type="numeric" default="0">

<!--- <cfif isDefined('form.FormActionaddImg')>
    <cfdump var="test" abort="true">
<cfif form.FormActionaddImg IS NOT "">
    
    <cfif form.FormActionaddImg IS "Update">
        <!--- Update Image --->
        <cfinvoke component             =    "_components.townmarkImages" 
                  method                =    "updateData" 
                  argumentcollection    =    "#form#" 
                  returnvariable        =    "CRUDinfo">
        </cfinvoke>
    <cfelseif form.FormActionaddImg IS "Add">
        <!--- Add New Image --->
        <cfinvoke component             =    "_components.townmarkImages" 
                  method                =    "addData" 
                  argumentcollection    =    "#form#" 
                  returnvariable        =    "CRUDinfo">
        </cfinvoke> 
    </cfif>
</cfif> 
</cfif> --->

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>

   
     
	<cfcase value="1"> 
        <!---
        https://www.w3schools.com/howto/howto_js_tab_img_gallery.asp
        --->
        <script>
        function myFunction(imgs) {
            // alert();
          // Get the expanded image
          var expandImg = document.getElementById("expandedImg");
          // Get the image text
          var imgText = document.getElementById("imgtext");
          // Use the same src in the expanded image as the image being clicked on from the grid
          expandImg.src = imgs.src;
          // Use the value of the alt attribute of the clickable image as text inside the expanded image
          imgText.innerHTML = imgs.alt;
          // Show the container element (hidden with CSS)
          expandImg.parentElement.style.display = "block";
        }
        </script>
        
        <cfinvoke component         =    "_components.townmarkImages" 
                  method            =    "getList" 
                  RawStateDataID    =    "#attributes.MarkingID#" 
                  returnvariable    =    "markingImages">
        </cfinvoke>
        
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  RawStateDataID    =    "#attributes.MarkingID#" 
                  returnvariable    =    "markingInfo">
        </cfinvoke>
        
        <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  StateID           =    "#markingInfo.nStateID#" 
                  returnvariable    =    "stateInfo">
        </cfinvoke>
        <!--- <cfdump var="#markingImages.recordCount#" > --->
        <div class="text-center">
            <!--- The grid: four columns --->
            <cfif markingImages.recordCount GT 1>
                <div class="row no-print">
                    <cfif markingImages.recordCount EQ 0> 
                        <img src="/_images/markings/photoNA_lg.jpg" width="100px" class="img-fluid img-responsive center-block">
                    <cfelse>
                        <cfoutput query="markingImages">
                        <div class="col-lg-4">
                            <!--- txtView --->
                            <!--- Check if the image status is not 'Pending' and the file exists 
                            AND FileExists("/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#")
                            --->
                            <cfset imagePath = ExpandPath("/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#")>
                            <cfif imageStatus NEQ 'Pending' AND FileExists(imagePath)>
                                <img src="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#" alt="#txtDetails#" onclick="myFunction(this);" class="img-fluid img-responsive center-block">
                            <cfelse>
                                <img src="/_images/markings/photoNA_lg.jpg" width="100px" class="img-fluid img-responsive center-block">
                            </cfif>
                        </div>
                        </cfoutput>
                    </cfif>
                </div>
            </cfif>

            <cfif markingImages.recordCount NEQ 0 >
            <cfquery name="getImageEmail" datasource="#request.worldcoversDSN#" >
                SELECT * FROM tblTownmarkImages WHERE nRawStateDataID = #markingImages.nRawStateDataID# and ynDeleted = 0 and submitterEmail IS NOT Null ORDER BY nTownmarkImageID DESC
            </cfquery>

            <!--- <cfif cgi.REMOTE_ADDR EQ '110.39.156.90' >
                <cfdump var="#getImageEmail.recordCount#" abort="true">
            </cfif> --->
        </cfif>
            <!--- The expanding image container --->
            <cfif markingImages.recordCount EQ 0> 
                <img src="/_images/markings/photoNA_lg.jpg" width="300px" class="img-fluid img-responsive center-block">
            <cfelse>
                <div class="row mt-4 no-print">
                    <div class="col-lg-12">
                        <!--- Close the image 
                        <span onclick="this.parentElement.style.display='none'" class="closebtn">&times;</span>
                        --->

                        <!-- Expanded image -->
                        <cfoutput query="markingImages">
                            <cfif ynMainImage EQ 1>
                                <cfif imageStatus NEQ 'Pending' >
                                    <cfset imagePath = ExpandPath("/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#")>
                                    <cfif imageStatus NEQ 'Pending' AND FileExists(imagePath)>
                                        <a data-trigger="preview" href="javascript:;"><img id="expandedImg" style="width:400px; height:auto; max-width:100%; " class="test" src="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#"></a>                                      
                                    <cfelse>
                                        <img src="/_images/markings/photoNA_lg.jpg" width="300px" class="img-fluid img-responsive center-block">
                                    </cfif>   
                                   
                                    <!--- <a data-trigger="preview" href="javascript:;"><img id="expandedImg" style="width:400px; height:auto; max-width:100%; " class="test" src="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#"></a> --->

                                   <cfelse>
                                    <img src="/_images/markings/photoNA_lg.jpg" width="300px"  class="img-fluid img-responsive center-block">
                               </cfif>
                            </cfif>
                        </cfoutput>

                        <!-- Image text -->
                        <div id="imgtext"></div>
                        
                        <div style="display:none;"> 
                            <cfoutput query="markingImages">
                               <a href="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#" alt="#txtDetails#" title="#txtDetails#" data-fancybox="preview" data-caption=""></a>
                            </cfoutput>
                        </div>
                    </div>
                </div>
             
            </cfif>
                
            <!--- Printed Images --->
            <cfif markingImages.recordCount NEQ 0> 
                <div class="row mt-4 detailPrintArea">
                    <div class="col-lg-12">
                        <cfoutput query="markingImages">
                            
                            <img src="/_images/markings/#stateInfo.txtImageDirectory#/#txtFilename#" class="img-fluid img-responsive center-block" style="max-width: 600px;"><br>
                            
                        </cfoutput>
                    </div>
                </div>
            </cfif>
        </div>
        <cfoutput>
            
            <button type="button" id="uploadImage" class="btn btn-dark mt-4" style="margin-left:80px;" value="#url.ID#" onclick="openModal()">Submit Image</button>
            
        </cfoutput>
    </cfcase>
    
	<cfcase value="2"> 
        <div class="text-center">
            <!--- Main Images --->
            <img src="/_images/markings/connecticut/marking-7569-9.jpg" class="img-fluid img-responsive center-block" alt="">

            <!--- Image Gallery --->
            <section class="mt-4">
                <section class="">
                    <div class="row">
                        <div class="col-lg-4 col-md-12 mb-4 mb-lg-0">
                            <div class="bg-image hover-overlay ripple shadow-1-strong rounded"data-ripple-color="light">
                            <img src="/_images/markings/photona.jpg" class="w-100" />

                            <a href="#!" data-mdb-toggle="modal" data-mdb-target="#exampleModal1">
                                <div class="mask" style="background-color: rgba(251, 251, 251, 0.2);"></div>
                            </a>
                        </div>
                    </div> 

                    <div class="col-lg-4 mb-4 mb-lg-s0">
                        <div class="bg-image hover-overlay ripple shadow-1-strong rounded" data-ripple-color="light">
                            <img src="/_images/markings/photona.jpg" class="w-100" />

                            <a href="#!" data-mdb-toggle="modal" data-mdb-target="#exampleModal2">
                                <div class="mask" style="background-color: rgba(251, 251, 251, 0.2);"></div>
                            </a>
                        </div>
                    </div>

                    <div class="col-lg-4 mb-4 mb-lg-0">
                        <div class="bg-image hover-overlay ripple shadow-1-strong rounded" data-ripple-color="light">
                            <img src="/_images/markings/photona.jpg" class="w-100" />
                            <a href="#!" data-mdb-toggle="modal" data-mdb-target="#exampleModal3">
                                <div class="mask" style="background-color: rgba(251, 251, 251, 0.2);"></div>
                            </a>
                        </div>
                    </div>
                    </div>
                </section>
            </section>
        </div>
        <cfoutput>
            
            <button type="button" id="uploadImage" class="btn btn-dark" value="#url.ID#" onclick="openModal()">Submit Image</button>
            
        </cfoutput>
    </cfcase>
</cfswitch>
<!-- Modal HTML -->


<!--- <cf_modal Version="1">  --->

<script>
    function submitImage() {
        // Reset validation messages
        document.getElementById('fileValidationMsg').innerHTML = '';
            document.getElementById('commentValidationMsg').innerHTML = '';
            document.getElementById('nameValidationMsg').innerHTML = '';
            document.getElementById('emailValidationMsg').innerHTML = '';

            // Get form inputs
            var filenameInput = document.getElementById('txtFilename');
            var commentInput = document.getElementById('Comment');
            var submitterNameInput = document.getElementById('txtDetails');
            var submitterEmailInput = document.getElementById('submitterEmailInput');
            var ynEmailCheckbox = document.getElementById('ynEmailCheckbox').checked ? 1 : 0;
            var recordID = document.getElementById('recordID').value;
            var txtView = $("#txtView").val();
            var ynMainImage = $("#ynMainImage").val();
            // var stateNameText = document.getElementById('nStateID').text;

            var stateSelect = document.getElementById('nStateID');
            var selectedOption = stateSelect.options[stateSelect.selectedIndex];
            var stateNameText = selectedOption.getAttribute('data-state-name');

            var stateName = stateNameText.replace(/\s+/g, '-');

                console.log(recordID);

            var isValid = true;

            // Validate file input
            if (filenameInput.files.length === 0) {
                document.getElementById('fileValidationMsg').innerHTML = '<span style="color: red;">Please select an image file.</span>';
                isValid = false;
            } else {
                // Check file extension
                var allowedExtensions = /(\.png|\.jpg|\.jpeg)$/i;
                var fileName = filenameInput.value;
                if (!allowedExtensions.exec(fileName)) {
                    document.getElementById('fileValidationMsg').innerHTML = '<span style="color: red;">Please select a valid image file with extensions: .png, .jpg, .jpeg</span>';
                    isValid = false;
                }
            }

            // Validate comment
            var comment = commentInput.value.trim();
            // Add additional comment validation if needed

            // Validate submitter name
            var submitterName = submitterNameInput.value.trim();
            if (submitterName === '') {
                document.getElementById('nameValidationMsg').innerHTML = '<span style="color: red;">Submitter name cannot be empty.</span>';
                isValid = false;
            }

            // Validate submitter email
            var submitterEmail = submitterEmailInput.value.trim();
            if (submitterEmail === '') {
                document.getElementById('emailValidationMsg').innerHTML = '<span style="color: red;">Submitter email cannot be empty.</span>';
                isValid = false;
            }
        if (isValid) {

           

            var formData = new FormData();
            
            formData.append('comment', comment);
            formData.append('submitterName', submitterName);
            formData.append('submitterEmail', submitterEmail);
            formData.append('stateName', stateName);
            formData.append('recordID', recordID);
            formData.append('ynEmailCheckbox', ynEmailCheckbox);
            formData.append('txtView', txtView);
            formData.append('ynMainImage', ynMainImage);

            var files = $("#txtFilename").prop("files");
            var f = files[0];
            formData.append("pdf", f);


            $.ajax({
                type: "POST",              
                url: '/_components/mycomp.cfc?method=up',
                data: formData, // Use the formData object
                processData: false, // tell jQuery not to process the data
                contentType: false,
                success: function(response) {
                    // Handle success if needed
                    console.log('Response:', response);
                    $('#imageModal').modal('hide');
                    $('#txtFilename').val('');
                    $('#Comment').val('');
                    // $('#txtDetails').val('');
                    // $('#submitterEmailInput').val('');
                    
                },
                error: function(xhr, status, error) {
                    // Handle error if needed
                    console.error('Error:', error);
                }
            });

            return false;

        // console.log('test');
    }
    }

//   function openModal() {
     
//     var imageId = document.getElementById('uploadImage').value;
//     document.getElementById('imageIdPlaceholder').innerText = imageId;
//     $('#imageModal').modal('show');
//   }

function openModal() {
    // Create modal elements
    var submitterEmailValue = "<cfif isDefined('getImageEmail') and getImageEmail.recordCount GT 0><cfoutput>#getImageEmail.submitterEmail#</cfoutput><cfelse> </cfif>";
    var submitterNameValue = "<cfif isDefined('getImageEmail') and getImageEmail.recordCount GT 0><cfoutput>#getImageEmail.submitterName#</cfoutput><cfelse> </cfif>";

    var modal = document.createElement('div');
    modal.className = 'modal fade';
    modal.id = 'imageModal';
    modal.tabIndex = '-1';
    modal.role = 'dialog';
    modal.setAttribute('aria-labelledby', 'imageModalLabel');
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
            <h5 class="modal-title" id="imageModalLabel">Submit Image</h5>
           
        </div>
        <div class="modal-body">
            <div style="display:none;">Image ID: <span id="imageIdPlaceholder"></span></div>
            <div id="myContent" style="background-color: whitesmoke; padding:12px;" class="row">
                <cfform method="post" enctype="multipart/form-data" id="UploadImage">
                    <div class="row mt-2">
                        <div class="col-lg-4 fieldName">File: (ONLY png, jpg, jpeg)</div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="txtFilename" type="File" name="txtFilename" class="form-control" required="Yes" message="Image is required. (Only JPG, JPEG, and PNG accepted)">
                            <div id="fileValidationMsg" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-4 fieldName">Comment / Correction:</div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="Comment" type="Text" name="Comment" class="form-control" maxlength="100">
                            <div id="commentValidationMsg" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-4 fieldName">Submitter name:</div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="txtDetails" type="Text" value="${submitterNameValue}" name="txtDetails" class="form-control" maxlength="100">
                            <div id="nameValidationMsg" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-4 fieldName">Submitter email:</div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="submitterEmailInput" type="Text"  name="submitterEmailInput" value="${submitterEmailValue}" class="form-control" maxlength="100">
                            <div id="emailValidationMsg" class="validation-msg"></div>
                        </div>
                    </div>

                    <div class="row mt-2">
                        <div class="col-lg-4 fieldName"> Would you like to receive an email after the admin has seen it?: </div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="ynEmailCheckbox" type="checkbox" style="width:20px; height:20px;" name="ynEmailCheckbox" >
                        </div>
                    </div>

                    <cfinput type="hidden" name="ynMainImage" value="0" id="ynMainImage" >
                    <cfinput type="hidden" name="txtView" value="Back" id="txtView" >

                    <cfinput type="hidden" value="#url.ID#" name="recordID" id="recordID">
                </cfform>
            </div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
            <button type="button" class="btn btn-primary" onclick="submitImage()">Save changes</button>
        </div>
    `;

    // Append modal elements to the document
    modalDialog.appendChild(modalContent);
    modal.appendChild(modalDialog);
    document.body.appendChild(modal);

    // var submitterEmail = "${getImageEmail.submitterEmail}";
    // document.getElementById("submitterEmailInput").value = submitterEmail;

    // Show the modal using jQuery
    $('#imageModal').modal('show');
}

function closeModal() {
    // Manually hide the modal using jQuery
    $('#imageModal').modal('hide');
}
</script>
<style>
.modal.show .modal-dialog {
    max-width: 100%;
}
    @media screen and (max-width:991px){
        div#myContent form#UploadImage {
            padding: 0;
        }

        div#myContent form#UploadImage .col-lg-4.fieldName {
            font-size: 14px;
            margin-bottom: 5px;
        }
        div#myTable_paginate {
            white-space: break-spaces;
        }
        .modal.show .modal-dialog {
            padding: 15px;
        }

    }

    @media screen and (max-width:768px){
        div#imageModal {
            width: 100% !important;
            margin-left: 0 !important;
        }
    }
</style>