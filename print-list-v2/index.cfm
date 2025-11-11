
<cfsilent>
</cfsilent>
<!doctype html>
<html>
    <head> 
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="HandheldFriendly" content="true">
        <title>American Postal Markings Catalog - USPCS.pdf</title>
        <meta name="description" content="American Stampless Cover Catalog Online Database - U.S. Philatelic Classics Society" />
        <meta name="robots" content="noindex,nofollow">
        <link rel="canonical" href="http://www.worldcovers.org" />
        <cf_metadata version="1"> 
        <style>
            body {
                font-family: Arial, sans-serif;
                line-height: 1.6;
                margin-left: 20px;
            }
            .header {
                font-weight: bold;
                margin-bottom: 10px;
            }
            .data-block {
                margin-bottom: 5px;
            }
            .image-container {
                display: inline-block;
                margin-right: 10px;
            }
            .image-container img {
                width: 100px;
                height: auto;
            }
            .data-details {
                display: inline-block;
                vertical-align: top;
                width: calc(100% - 120px); /* Adjust width to accommodate image */
            }
        </style>
    </head>
    
    <body id="pageforPrint"> 
        <cfset local.hideDateSeenTempField = 0>
        <cfinvoke component="_components.stateMarkings" 
            method="getCachedSearch" 
            returnvariable="markings">
        </cfinvoke>
    
        <div class="header">
            Town, Postmark,State, Dates Seen, Size, Color
        </div>
    
        <cfoutput query="markings">
            <!-- Data Block for Each Record -->
            <div class="data-block">
                <div class="data-details">
                    <!-- Data Details -->
                    <!--- <cfif txtEarliestUseYear IS NOT "">
                        #txtEarliestUseYear#
                        <cfif txtEarliestUseMonth IS NOT "">; #txtEarliestUseMonth#</cfif>
                        <cfif nEarliestUseDay IS NOT "">; #nEarliestUseDay#</cfif>
                    </cfif> --->
                    <em>#txtTown#</em>&nbsp;&nbsp;#txtTownPostmark#&nbsp;&nbsp;#txtState#(                    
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

                                #monthName#                                  
                                <cfif TRIM(nEarliestUseDay) IS NOT ""></cfif>
                                #nEarliestUseDay#<cfif TRIM(txtEarliestUseYear) IS NOT "" OR nEarliestUseYear IS NOT "">,</cfif>
                                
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
                                #nLatestUseDay#<cfif TRIM(txtLatestUseYear) IS NOT "">,</cfif>#txtLatestUseYear#</cfif>
                        </cfif>
                        <cfif local.hideDateSeenTempField EQ 0>#txtDatesSeen#</cfif><cfif nHeight IS NOT "">#nHeight#h</cfif>
                        <cfif nWidth IS NOT "">x #nWidth#w;</cfif>#txtTownmarkColor#)
                    <!--- ..............#txtValue# --->
                </div>
                
                <!--- <div class="image-container">
                    <cfif txtDefaultImage IS NOT "">
                        <a href="marking-details/?ID=#nRawStateDataID#"><img src="/_images/markings/#txtImageDirectory#/#txtDefaultImage#" width="100"></a> 
                    </cfif>
                </div> --->
            </div>
        </cfoutput>
                        
    </body>
    </html>  
            

    <script>
        document.addEventListener("DOMContentLoaded", function() {
            var printSection = document.getElementById("pageforPring");
            if (printSection) {
                window.print();
            }
        });
    </script>
</body>
</html>