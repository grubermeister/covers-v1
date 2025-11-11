<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        <div class="banner-section">
            <div class="container"> 
                <div class="banner-holder ">
                    <div class="row banner-row">
                        <div class="col-lg-5 col-md-6">
                            <div class="banner-text">
                                <h1>American Postal Markings Catalog</h1>
                                <p>
                                    This online database is a listing with illustrations of American hand-stamped and manuscript town postmarks by states 
                                    including Colonial and Territorial periods. U.S. Possessions and Unorganized Territories, 
                                    from the early 1700's through June 1, 1861.
                                    <cfif request.isTestIP AND 1 EQ 0>
                                        <div class="d-grid gap-2 d-md-flex justify-content-md-start mb-4 mb-lg-3">
                                            <a href="https://www.uspcs.org/resource-center/censuses/postmasters-provisionals-cover-census/" target="_blank"><button type="button" class="btn btn-dark btn-lg px-4 me-md-2 fw-bold">Website</button></a>
                                            <a href="/"><button type="button" class="btn btn-outline-secondary btn-lg px-4">Reload Page</button></a>
                                        </div>
                                    </cfif>
                                </p>
                            </div>
                        </div>
                        <div class="col-lg-7 col-md-6">
                            <div class="banner-image">
                                <img src="/_images/hero-4.jpg" alt="" width="100%">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
	</cfcase>
    
    <!--- Original Do NOT change --->
	<cfcase value="2">
        <div class="container my-5" style="background-color: white;">
            <div class="row p-4 pb-0 pe-lg-0 pt-lg-5 align-items-center rounded-3 border shadow-lg">
                <div class="col-lg-7 p-3 p-lg-5 pt-lg-3">
                    <h1 class="display-4 fw-bold lh-1">Border hero with cropped image and shadows</h1>
                    <p class="lead">Quickly design and customize responsive mobile-first sites with Bootstrap, the world’s most popular front-end open source toolkit, featuring Sass variables and mixins, responsive grid system, extensive prebuilt components, and powerful JavaScript plugins.</p>
                    <div class="d-grid gap-2 d-md-flex justify-content-md-start mb-4 mb-lg-3">
                        <button type="button" class="btn btn-primary btn-lg px-4 me-md-2 fw-bold">Primary</button>
                        <button type="button" class="btn btn-outline-secondary btn-lg px-4">Default</button>
                    </div>
                </div>
                <div class="col-lg-4 offset-lg-1 p-0 overflow-hidden shadow-lg">
                    <img class="rounded-lg-3" src="/_images/bootstrap-docs.png" alt="" width="720">
                </div>
            </div>
        </div>
	</cfcase>
</cfswitch>