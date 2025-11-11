<cfsilent>
    <cfif isDefined('url.clearSearch')>
        <cfinvoke component             =    "_components.advancedSearch" 
                  method                =    "clearSearchSession"> 
        </cfinvoke> 
    </cfif>
        
    <cfif isDefined('form.btnAdvSearch')>
        <cfinvoke component             =    "_components.advancedSearch" 
                  method                =    "updateSearchSession" 
                  argumentcollection    =    "#form#"> 
        </cfinvoke> 
    </cfif>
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
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
    <script src="https://cdn.rawgit.com/harvesthq/chosen/gh-pages/chosen.jquery.min.js"></script>
    <link href="https://cdn.rawgit.com/harvesthq/chosen/gh-pages/chosen.min.css" rel="stylesheet"/>
    <link rel="canonical" href="http://www.worldcovers.org" />
    <cf_metadata version="1">
    <script>
    // JavaScript Document
    function NewWindow(mypage, myname, w, h, scroll, resizable) {
    var winl = (screen.width - w) / 2;
    var wint = (screen.height - h) / 2;
    winprops = 'height='+h+',width='+w+',top='+wint+',left='+winl+',scrollbars='+scroll+',resizable='+resizable+''
    win = window.open(mypage, myname, winprops)
    if (parseInt(navigator.appVersion) >= 4) { win.window.focus(); }
    }
    </script> 
</head>

<body> 
    <!--- Top Nav ---> 
    <cf_topNav Version="1">

    <!--- Hero --->
    <!--- <cfif !structKeyExists(form,'btnAdvSearch')> --->
        <cf_heroImage Version="1"> 
    <!--- </cfif> --->

    <!--- Advanced Search --->
    <cf_advancedSearch Version="1"> 
        
    <!--- Markings Search --->
    <cf_markingsSearchResults Version="1">
        
    <p>&nbsp;</p>
    
    <cfif request.isTestIP AND 1 EQ 0>
        <cfdump var="#session.search#" label="session">
        <cfdump var="#form#" label="form">
    </cfif>
        
    <!--- Footer --->
    <cf_footer Version="1">   
</body>
</html>