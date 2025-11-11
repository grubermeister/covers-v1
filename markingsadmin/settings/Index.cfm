<cfsilent>
	<cf_security version="1" adminOnly="1">
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>Settings</title>
    <cf_adminMetaData loadJQuery="1">
        
    <script language="javascript"> 
    function toggleIt(showHideDiv, switchTextDiv) {
        var ele = document.getElementById(showHideDiv);
        var text = document.getElementById(switchTextDiv);
        if(ele.style.display == "block") {
            ele.style.display = "none";
            text.innerHTML = "show examples";
        }
        else {
            ele.style.display = "block";
            text.innerHTML = "hide examples";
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
                <label class="text-primary heading">Settings</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
					<li class="breadcrumb-item active" aria-current="page">Settings</li> 
				</ol>
			</nav>
		</div>
	</div>

    <div class="row mt-4"> 
        <div class="col-lg-3">
            <!--- column 1 --->
            <p><a href="/markingsadmin/settings/users/"><button type="button" class="btn btn-success btn-block">Users</button></a></p>
            <p><a href="/markingsadmin/settings/states/"><button type="button" class="btn btn-success btn-block">States</button></a></p>
            <p><a href="/markingsadmin/settings/towns/"><button type="button" class="btn btn-success btn-block">Towns</button></a></p>
            <p><a href="/markingsadmin/settings/abbreviations/"><button type="button" class="btn btn-success btn-block">Abbreviations</button></a></p>
        </div>
        <div class="col-lg-3">
            <!--- column 2 --->
            <p><a href="/markingsadmin/settings/townmark-colors/"><button type="button" class="btn btn-primary btn-block">Townmark Colors</button></a></p>
            <p><a href="/markingsadmin/settings/townmark-shapes/"><button type="button" class="btn btn-primary btn-block">Townmark Shapes</button></a></p>
            <p><a href="/markingsadmin/settings/townmark-lettering/"><button type="button" class="btn btn-primary btn-block">Townmark Lettering</button></a></p>
            <p><a href="/markingsadmin/settings/townmark-framing/"><button type="button" class="btn btn-primary btn-block">Townmark Framing</button></a></p>
            <p><a href="/markingsadmin/settings/townmark-date-formats/"><button type="button" class="btn btn-primary btn-block">Townmark Date Formats</button></a></p>
        </div>
        <div class="col-lg-3">
            <!--- column 3 ---> 
            <p><a href="/markingsadmin/settings/townmark-rate-locations/"><button type="button" class="btn btn-primary btn-block">Townmark Rate Locations</button></a></p>
            <p><a href="/markingsadmin/settings/townmark-rate-text/"><button type="button" class="btn btn-primary btn-block">Townmark Rate Text</button></a></p>
            <p><a href="/markingsadmin/settings/townmark-rate-values/"><button type="button" class="btn btn-primary btn-block">Townmark Rate Values</button></a></p>

        </div>
        <div class="col-lg-3">
            <cfif request.isTestIP AND 1 EQ 0>
                <p><a href="/markingsadmin/settings/date-seen/"><button type="button" class="btn btn-danger btn-block">Update Date Seen</button></a></p>
                <p><a href="/markingsadmin/settings/rate-text/"><button type="button" class="btn btn-danger btn-block">Update Rate Text</button></a></p>
                <p><a href="/markingsadmin/settings/date-format/"><button type="button" class="btn btn-danger btn-block">Update Date Format</button></a></p>
                <p><a href="/markingsadmin/settings/shape/"><button type="button" class="btn btn-danger btn-block">Update Shape</button></a></p>
                <p><a href="/markingsadmin/settings/dimensions/"><button type="button" class="btn btn-danger btn-block">Update Dimensions</button></a></p>
                <p>&nbsp;</p>
                <p><a href="/markingsadmin/settings/download/"><button type="button" class="btn btn-danger btn-block">Download State Markings</button></a></p>
            </cfif>
            
            <!--- column 4 --->
            <cfif request.isTestIP AND 1 EQ 1>
                [<a id="myHeader" href="javascript:toggleIt('myContent','myHeader');">show examples</a>]
                
                <div id="myContent" style="display:none;">
                    <p><a href=""><button type="button" class="btn btn-primary btn-block">Primary: Blue</button></a></p>
                    <p><a href=""><button type="button" class="btn btn-secondary btn-block">Secondary: Grey</button></a></p>
                    <p><a href=""><button type="button" class="btn btn-success btn-block">Success: Green</button></a></p>
                    <p><a href=""><button type="button" class="btn btn-danger btn-block">Danger: Red</button></a></p>
                    <p><a href=""><button type="button" class="btn btn-warning btn-block">Warning: Yellow</button></a></p>
                    <p><a href=""><button type="button" class="btn btn-info btn-block">Info: Light Blue</button></a></p>

                    <p>
                    <div class="btn-group">
                        <button type="button" class="btn btn-primary">Sony</button>
                        <button type="button" class="btn btn-primary dropdown-toggle" data-toggle="dropdown">
                            <span class="caret"></span>
                        </button>
                        <ul class="dropdown-menu" role="menu">
                            <li><a href="#">Tablet</a></li>
                            <li><a href="#">Smartphone</a></li>
                        </ul>
                    </div>
                    </p>

                    <p><button type="button" class="btn btn-primary">Primary <span class="badge">7</span></button></p>

                    <p><a href="#">News <span class="badge badge-danger">5</span></a></p>

                    <p>
                    <div class="dropdown">
                      <button class="btn btn-primary dropdown-toggle" type="button" data-toggle="dropdown">Dropdown Example
                      <span class="caret"></span></button>
                      <ul class="dropdown-menu">
                        <li><a href="#">HTML</a></li>
                        <li><a href="#">CSS</a></li>
                        <li><a href="#">JavaScript</a></li>
                      </ul>
                    </div>
                    </p>
                </div>
            </cfif>            
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>