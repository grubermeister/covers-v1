<div class="modal fade" id="imageModal" tabindex="-1" role="dialog" aria-labelledby="imageModalLabel" aria-hidden="true" width="50%">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <!--- <h5 class="modal-title" id="imageModalLabel">Submit Image</h5> --->
                <!--- <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button> --->
            </div>
            <div class="modal-body">
                <!-- Your modal body content goes here -->
                <div style="display:none;">Image ID: <span id="imageIdPlaceholder" ></span></div>
                <div id="myContent" style="background-color: whitesmoke; padding:12px;" class="row">
                    <cfform method="post" enctype="multipart/form-data" id="UploadImage">
                        <div class="row mt-4">
                            <div class="col-lg-3 fieldName">File: (ONLY png, jpg, jpeg)</div>
                            <div class="col-lg-9 fieldValue">
                                <cfinput id="txtFilename" type="File" name="txtFilename" class="form-control" required="Yes" message="Image is required. (Only JPG, JPEG, and PNG accepted)">
                                <div id="fileValidationMsg" class="validation-msg"></div>
                            </div>
                            <div class="col-lg-5">&nbsp;</div>
                        </div>
                    
                        <div class="row mt-4">
                            <div class="col-lg-3 fieldName">Comment / Correction:</div>
                            <div class="col-lg-9 fieldValue">
                                <cfinput id="Comment" type="Text" name="Comment" class="form-control" maxlength="100">
                                <div id="commentValidationMsg" class="validation-msg"></div>
                            </div>
                            <div class="col-lg-5">&nbsp;</div>
                        </div>
                    
                        <div class="row mt-4">
                            <div class="col-lg-3 fieldName">Submitter name:</div>
                            <div class="col-lg-9 fieldValue">
                                <cfinput id="txtDetails" type="Text" name="txtDetails" class="form-control" maxlength="100">
                                <div id="nameValidationMsg" class="validation-msg"></div>
                            </div>
                            <div class="col-lg-5">&nbsp;</div>
                        </div>
                    
                        <div class="row mt-4">
                            <div class="col-lg-3 fieldName">Submitter email:</div>
                            <div class="col-lg-9 fieldValue">
                                <cfinput id="submitterEmailInput" type="Text" name="submitterEmailInput" class="form-control" maxlength="100">
                                <div id="emailValidationMsg" class="validation-msg"></div>
                            </div>
                            <div class="col-lg-5">&nbsp;</div>
                        </div>
                        <cfinput type="hidden" value="#url.ID#" name="recordID"  id="recordID">
                        <!--- <div class="modal-footer">
                            <!--- <button type="button" class="btn btn-primary" onclick="submitImage()">Save changes</button> --->
                        </div> --->
                    </cfform>
            </div>
            <div class="modal-footer">
                <!--- <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button> --->
                <button type="button" class="btn btn-primary" onclick="submitImage()">Save changes</button>
                <!--- <button type="submit" name="FormAction" value="Add" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg"> SAVE </strong></button> --->
            </div>
        </div>
    </div>
</div>