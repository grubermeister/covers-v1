<cfsilent>

    <cfparam name="url.ID" default="0">
        
    <cfif !isNumeric(url.ID) OR url.ID EQ 0>
        <cflocation addtoken="No" url="/">
    </cfif> 
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              ActiveOnly        =    "0" 
              RawStateDataID    =    "#url.ID#" 
              returnvariable    =    "qry">
    </cfinvoke>
</cfsilent>
<!doctype html>
<html>
<head> 
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="HandheldFriendly" content="true">
    <title>American Stampless Cover Catalog - U.S. Philatelic Classics Society</title>
    <meta name="description" content="American Stampless Cover Catalog Online Database - U.S. Philatelic Classics Society" />
    <meta name="robots" content="noindex,nofollow">
    <link rel="canonical" href="http://www.WorldCovers.org" />
    <cf_metadata version="1"> 
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/fancybox/3.3.4/jquery.fancybox.css">
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/fancybox/3.3.4/jquery.fancybox.js"></script>
    <style>
    .detailBox {
        background-color: white;
    }
    .detailPrintArea {
        display: none !important;
    }
    @media print {
        .no-print {display: none !important;}
        .detailPrintArea {display: block !important;}
    }
    </style>
</head>

<body> 
    <!--- Top Nav --->
    <cf_topNav Version="1"> 

    <!--- Details --->
    <cf_markingDetails MarkingID="#url.ID#" Version="1"> 
        
    <!--- Details PRINT --->
    <cf_markingDetailsPrint MarkingID="#url.ID#" Version="1"> 

    <p>&nbsp;</p>
        
    <!--- Footer --->
    <cf_footer Version="1">   
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/fancybox/3.3.4/jquery.fancybox.css">
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/fancybox/3.3.4/jquery.fancybox.js"></script>
</body>
</html>