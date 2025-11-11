<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.adminOnly" type="numeric" default="0">
<!-- Include Select2 CSS -->


<!--- <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script> --->
<script src="https://cdn.rawgit.com/harvesthq/chosen/gh-pages/chosen.jquery.min.js"></script>
<link href="https://cdn.rawgit.com/harvesthq/chosen/gh-pages/chosen.min.css" rel="stylesheet"/>
<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
    <cfcase value="1"> 
     <!--- I have removed style="display:none;" from below line--->
     <div id="advanceSearchContainer" style="display:block;">
        <div class="accordian-section">
            <div class="container">
                <div class="row" >
                    <div class="col-12"> 
                        <div class="accordion" id="accordionExample">
    
                            <div class="accordion-item">
                              <h2 class="accordion-header" id="headingOne">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                                    AMERICAN POSTAL MARKINGS CATALOG
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                </button>
                              </h2>
                              <div id="collapseOne" class="accordion-collapse collapse " aria-labelledby="headingOne" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    Welcome to the American Postal Markings Catalog (APMC). This online resource builds upon the American Stampless Cover Catalog, last published in 1997. Our goal is to provide a resource for philatelists and postal historians listing the postal markings found on folded letters and covers from settlement until the Civil War.
                                    The database in front of you started with the information and images in volume 1 of the ASSC with additions and corrections provided by an army of volunteers. It is and will remain a work-in-progress, with further refinements and images provided by users and students of the subject.
                                    This catalog is a listing of American handstamps and manuscript town postmarks by states, including Colonial and Territorial periods, U.S. Possessions and Unorganized Territories, from the early 1700's through May 30, 1861 (the last day of a unified postal system before the Civil War). Markings are generally listed based upon their current state location (Virginia/West Virginia is an exception to this, as all markings prior to 1861 were in Virginia). 
                                    If you see an error, wish to add an image to a listed marking, or report a new marking, please use the forms within the database. All submissions will be reviewed by State administrators and added to the database when appropriate.
                                    Please refer to the following for more information on the background and use of this database:
                                </div>
                              </div>
                            </div>
    
                            <!--- collapse 1 End  ---> 
    
                            <div class="accordion-item">
                              <h2 class="accordion-header" id="headingTwo">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                                    ABBREVIATIONS AND SYMBOLS USED IN THE CATALOG LISTINGS
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                </button>
                              </h2>
                              <div id="collapseTwo" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    <ul> 
                                        <li>Arc - Arc or semi-circle</li>
                                        <li>bkstmp - Backstamp</li>
                                        <li>Box - Single line box or rectangle</li>
                                        <li>DL - Double Line</li>
                                        <li>C - Circle</li>
                                        <li>DC - Double Circle</li>
                                        <li>DLC - Double Line Circle</li>
                                        <li>DLDC - Double outer line, double circle</li>
                                        <li>CG - Circle Date ("Bishop Mark" or "Franklin Mark")</li>
                                        <li>(E) - Earliest known date</li>
                                        <li>(L) - Latest known date</li>
                                        <li>F - Fancy</li>
                                        <li>FC - Folded Cover (outer address sheet, no contents)</li>
                                        <li>FL - Folded Letter (outer address sheet with contents)</li>
                                        <li>G(x) - Other Geometric (sides) (e.g. G(3) = triangle)</li>
                                        <li>Irreg - Irregular circle or oval</li>
                                        <li>Ms - Manuscript</li>
                                        <li>MD - Month Date only</li>
                                        <li>MDD - Month Day Date</li>
                                        <li>YMDD - Year Month Day Date</li>
                                        <li>N - Negative letters/numbers</li>
                                        <li>NOR - No Outer Rim</li>
                                        <li>O - Oval</li>
                                        <li>DO - Double Oval</li>
                                        <li>DLO - Double (outer) Line Oval</li>
                                        <li>DLDO - Double Line, Double Oval</li>
                                        <li>Pic - Pictorial</li>
                                        <li>Pmk - Postmark</li>
                                        <li>SL - Straight Line</li>
                                        <li>* - Star</li>
                                        <li>/ - Beginning of new line</li>
                
                                        
                                    </ul>
                                </div>
                              </div>
                            </div>
    
                             <!--- collapse 2 End  --->
    
                            <div class="accordion-item">
                              <h2 class="accordion-header" id="headingThree">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                                    ABBREVIATIONS FOUND IN TERRITORIAL & STATEHOOD POSTMARKS
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                </button>
                              </h2>
                              <div id="collapseThree" class="accordion-collapse collapse" aria-labelledby="headingThree" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    <ul> 
                                        <li>A.T. can refer to Alabama Territory or Arkansas Territory</li>
                                        <li>CN can refer to Cherokee Nation, Chickasaw Nation, Choctaw Nation (see Oklahoma listings for locations)</li>
                                        <li>la. refers to Indiana (not Iowa)</li>
                                        <li>l.T. can refer to Iowa Territory, Idaho Territory, Indian Territory, or Indiana Territories</li>
                                        <li>Miss., Mis, M.I., and Mi. Normally Mississippi</li>
                                        <li>Ms. Normally Massachusetts, also can be District of Maine</li>
                                        <li>M.T. can refer to Minnesota Territory, Mississippi Territory or Michigan Territory</li>
                                        <li>N.T. can refer to Nebraska or Nevada Territories</li>
                                        <li>O.T. can refer to Oregon or Orleans Territories</li>
                                        <li>Mo. or T.M. All Missouri Territory</li>
                                        <li>Mo. T., All Missouri Territory</li>
                                        <li>Ter. Mo. All Missouri Territory</li>
                                        <li>WT. can refer to Washington or Wisconsin Territories</li>
                                    </ul>
                                </div>
                              </div>
                            </div>
    
                             <!--- collapse 3 End  --->
    
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="headingfour">
                                  <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapsefour" aria-expanded="false" aria-controls="collapsefour">
                                    MEASUREMENTS
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                  </button>
                                </h2>
                                <div id="collapsefour" class="accordion-collapse collapse " aria-labelledby="headingfour" data-bs-parent="#accordionExample">
                                  <div class="accordion-body">
                                    <p> 
                                        All measurements are given in millimeters to the nearest full millimeter. Horizontal measurements are given first, then vertical. Circular measurements are diameter of circle as reported and may be outside to outside or center to center of a thick circle. Measurements of NOR (no outer ring) markings are of an implied circle through the extremities of the letters. Boxes and geometric are usually measured outside to outside. Variation in the method of measurements can easily cause variations of a full millimeter or more in recorded dimensions.
                                    </p>
                                  </div>
                                </div>
                            </div>
    
                             <!--- collapse 4 End  --->
    
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="headingfive">
                                  <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapsefive" aria-expanded="false" aria-controls="collapsefive">
                                    DATES SEEN 
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                  </button>
                                </h2>
                                <div id="collapsefive" class="accordion-collapse collapse " aria-labelledby="headingfive" data-bs-parent="#accordionExample">
                                  <div class="accordion-body">
                                    <p> 
                                        This column lists the earliest (El and latest (L) dates reported. In the case of scarcer Colonial and Territorial period markings these dates are recorded in day, month, and year form when known, and in the case of later markings, dates are indicated by a span of years.
                                        <br>
                                        HANDSTAMPED dates appearing in straight line, boxed, oval, fancy and certain early circle markings are denoted by these symbols in the listings: <br><br>
                                        <b>MD</b> - month date only <br>
                                        <b>MDD</b> - month and day date <br>
                                        <b>YMDD</b> - year, month and day date <br>
    
                                        
                                    </p>
                                  </div>
                                </div>
                            </div>
    
                            <!--- collapse 5 End  ---> 
    
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="heading6">
                                  <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapse6" aria-expanded="false" aria-controls="collapse6">
                                    THE BASIC TYPES OF HANDSTAMPED TOWN POSTMARKS ILLUSTRATED AND IDENTIFIED
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                  </button>
                                </h2>
                                <div id="collapse6" class="accordion-collapse collapse " aria-labelledby="heading6" data-bs-parent="#accordionExample">
                                  <div class="accordion-body">
                                     
                                        <div class="accordion" id="SubaccordionExample">
                                            <!--- Sub collapse 1 start  ---> 
                                        <div class="accordion-item">
                                            <h2 class="accordion-header" id="subHeading1">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#subCollapse1" aria-expanded="false" aria-controls="subCollapse1">
                                                TYPE 1: STRAIGHT LINE
                                                <span class="icon">
                                                    <i class="plus-icon plus"></i>
                                                    <i class="plus-icon minus"></i>
                                                </span>
                                            </button>
                                            </h2>
                                            <div id="subCollapse1" class="accordion-collapse collapse " aria-labelledby="subHeading1" data-bs-parent="#SubaccordionExample">
                                            <div class="accordion-body">
                                                <p>
                                                    The earliest handstamped townmarks applied to stampless covers were straight line markings, usually fashioned from printer's type and generally without any boxed frame lines or ornamentation. Frequently, the date appears alongside the town name, and it is not uncommon to find a separate straight line date marking used in conjunction with the town marking.
                                                    Certain type-set straight line markings show significant variations in type size, spacing, and punctuation .and these are recognized in the catalog listings --- see Fort Adams, Miss. Terr.; Nashville, Tenn.; and St. Louis, Mo., for typical examples. Minor varieties, presumably resulting from the replacement or cleaning of worn letters, minor type substitutions, etc., can be expected and may not be included in the listings. In later usage, straight line markings are often found boxed within framelines. In general, straight line markings were gradually replaced by the early circle types and oy ovals from about 1800 onward, although scattered examples are to be found as late as the 1860's.
                                                    The sizes of the straight line townmarks (measured in mm, the horizontal being first) include the town name plus star, period, or other such marks connected with the town name, but in no case is an additional straight line date included, as month-day and year dates vary in length. When the town
                                                    name appears in two lines the length of the longer line is shown and the height dimension includes both lines. Where 1ette.rs in the postmark vary in height the maximum d1mension is used. <br>
                                                    A slash line (/) indicates the start of a new line. <br>
                                                    
                                                    <b>SL</b> - One, Two or Three Straight Lines: <br>
    
                                                    <img src="_customtags/images/type1/sl-1.png" style="height: 200px;  width: 400px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                    <b>Box </b>- Single Line Box <br>
    
                                                    <img src="_customtags/images/type1/box-sl-1.png" style="height: 200px;  width: 400px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                    <b>DL Box </b>- Double Line Box <br>
                                                    <img src="_customtags/images/type1/dlbox-1.png" style="height: 200px;  width: 400px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                </p>
    
                                                
                                                </div>
                                            </div>
                                        </div>
                                         <!--- Sub collapse 1 End  ---> 
    
                                         <div class="accordion-item">
                                            <h2 class="accordion-header" id="subHeading2">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#subCollapse2" aria-expanded="false" aria-controls="subCollapse2">
                                                TYPE 2: OVALS
                                                <span class="icon">
                                                    <i class="plus-icon plus"></i>
                                                    <i class="plus-icon minus"></i>
                                                </span>
                                            </button>
                                            </h2>
                                            <div id="subCollapse2" class="accordion-collapse collapse " aria-labelledby="subHeading2" data-bs-parent="#SubaccordionExample">
                                                <div class="accordion-body">
                                                    <p>
                                                        Townmarks in oval shape were widely used in various parts of the country from the early 1800's to about 1840. In common with straight line markings, the ovals show wide variations in type sizes and style as well as in the size of the markings. Thus, the huge 53mm x 44mm Newport, R.I. oval of 1820-23 is in sharp contrast to the Coshocton, Ohio 22mm x 21 mm rimless oval marking of 1828. <br>
    
                                                        <img src="_customtags/images/type2/type2-oval1.png" style="height: 150px;  width: 300px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        New York City employed an ornate oval marking from 1798-1804 known to collectors as the "Clam Shell"; the Smyrna, N.Y. marking of 1848-49 is one of the cruder ovals listed. <br>
                                                        There are four basic types of oval townmarks: <br>
                                                        <b>O</b> - Oval <br>
    
                                                        <img src="_customtags/images/type2/oval-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>DO</b> - Double Oval <br>
    
                                                        <img src="_customtags/images/type2/doubleOval-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>DLO</b> - Double [outer] Line Oval <br>
    
                                                        <img src="_customtags/images/type2/doubleOvalOuter-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>DDLDO</b>  - Double Line Double Oval <br>
    
                                                        <img src="_customtags/images/type2/doubleLineDoubleOval-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
    
                                                    </p>
                                        
                                        
                                                </div>
                                            </div>
                                        </div>
                                        <!--- Sub collapse 2 End  ---> 
    
                                        <div class="accordion-item">
                                            <h2 class="accordion-header" id="subHeading3">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#subCollapse3" aria-expanded="false" aria-controls="subCollapse3">
                                                TYPE 3: CIRCLES
                                                <span class="icon">
                                                    <i class="plus-icon plus"></i>
                                                    <i class="plus-icon minus"></i>
                                                </span>
                                            </button>
                                            </h2>
                                            <div id="subCollapse3" class="accordion-collapse collapse " aria-labelledby="subHeading3" data-bs-parent="#SubaccordionExample">
                                                <div class="accordion-body">
                                                    <p>
                                                        <img src="_customtags/images/type3/circle-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        Although the earliest known circular townmark used in America is the CHARLES/TOWN- S.C. Colonial marking of 1778-80, circular townmarks did not gain widespread use until after 1800. Circular townmarks account for the majority of the listings. <br>
    
                                                        <b>CD - Circle Dates</b> <br>
    
                                                        <img src="_customtags/images/type3/cdcircle-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        Covers of the Colonial and pre-1800 period are frequently found to bear one or more circle date (CD) markings. The day appears over the month abbreviation in a small circle, usually measuring 15-17mm in diameter. The British versions of this marking have a horizontal dividing line separating the day and month and are known as "Bishop Marks" while the version used in America has no dividing line and is generally called a "Franklin Mark". <br>
    
                                                        <img src="_customtags/images/type3/cdcircle-2.png" style="height: 150px;  width: 300px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        Though day and month dates were customarily shown in the early circle townmarks, the inclusion of year dates such as those shown here was very uncommon. <br>
    
                                                        <img src="_customtags/images/type3/cdcircle-3.png" style="height: 150px;  width: 300px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>"QUAKER DATED"</b> CIRCULAR TOWNMARKS are those in which the month is designated by number, 1st through 12th, rather than by name as the Quakers considered the names to be of pagan origin. Typical examples are shown here. <br>
    
                                                        <img src="_customtags/images/type3/cdcircle-4.png" style="height: 150px;  width: 300px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>"ATTACHED RATE"</b> handstamps. Circular townmarks showing integral rate markin􀉂 numerals alongside and frequently the words FREE or PAID vertically, characterize the appearance of these patented handstamp devices which saw use in the 1830-45 period largely from post offices in New York State and the New England states. Philadelphia, Pa. and Richmond, Va. Attached rate devices of a different pattern saw use after 1845.
                                                        <br><br>
                                                        During any given time period, larger post offices frequently used multiple townmarking devices. When the impressions from these devices clearly differ, they are listed separately. However, variations in dimension up to 1 mm may frequently be found due to progressive wear in the handstamp, strength of the impression, paper shrinkage, and other factors. Small variations in dimensions of markings do not ordinarily constitute sufficient cause for separate listing. <br>
    
                                                        There are five basic types of circle town marks: <br>
    
                                                            
                                                            <b>C</b>- Circle <br>
    
    
                                                            <img src="_customtags/images/type3/c-circle-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                            <b>DC</b>- Double Circle <br>
                                                            
                                                            <img src="_customtags/images/type3/doubleCircle.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                            <b>DLC</b> - Double [outer] Line Circle <br>
                                                            
                                                            <img src="_customtags/images/type3/DLC-circle-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                            <b>DLDC</b>- Double Line Double Circle <br>
                                                            
                                                            <img src="_customtags/images/type3/DLDC-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                            <b>NOR</b>- Circle with No Outer Rim <br>
                                                            
                                                            <img src="_customtags/images/type3/NOR-1.png" style="height: 150px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
    
    
                                                    </p>
                                                    
                                        
                                        
                                                </div>
                                            </div>
                                        </div>
                                         <!--- Sub collapse 3 End  ---> 
    
                                         <div class="accordion-item">
                                            <h2 class="accordion-header" id="subHeading4">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#subCollapse4" aria-expanded="false" aria-controls="subCollapse4">
                                                TYPE 4: FANCY TOWNMARKS
                                                <span class="icon">
                                                    <i class="plus-icon plus"></i>
                                                    <i class="plus-icon minus"></i>
                                                </span>
                                            </button>
                                            </h2>
                                            <div id="subCollapse4" class="accordion-collapse collapse " aria-labelledby="subHeading4" data-bs-parent="#SubaccordionExample">
                                                <div class="accordion-body">
                                                    <p>
                                                        Fancy townmarks are those markings which are sufficiently distinctive in design and appearance to set them aside from the more conventional straight line, oval and circular markings. Many of the markings in this category rank as the scarcest to be found in the listings. <br>
    
                                                            <b>Pictorial Fancy Townmarks: </b> <br>
    
                                                        <img src="_customtags/images/type4/pictorialFancy-1.png" style="height: 100px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>Ornamental Mortised Handstamps: </b> <br>
                                                        During the 1830's -1850's several types of handstamps usually of metal, in ornamental designs, and characterized by a central mortised cavity for me insertion of printer's type, secured by a set screw, were sold for general marking purposes. They were used for personalizing linens, quilts, clothing, books, etc., and their use by postmasters as townmarks provided some of the most desirable fancy markings known to collectors. <br>
    
                                                        <img src="_customtags/images/type4/Ornamental-1.png" style="height: 100px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>Negative Letter Townmarks:</b> <br>
    
                                                        <img src="_customtags/images/type4/NegativeLetter.png" style="height: 100px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>Stencil markings:</b> <br>
    
                                                        <img src="_customtags/images/type4/Stencil.png" style="height: 100px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
                                                        <b>Arc, Octagon, and Markings in other Configurations:</b> <br>
    
                                                        <img src="_customtags/images/type4/Octagon.png" style="height: 100px;  width: 150px;margin-top:10px;margin-left: 100px;"> <br>
    
    
                                                    </p>
                                        
                                        
                                                </div>
                                            </div>
                                        </div>
                                         <!--- Sub collapse 4 End  ---> 
    
                                    </div>
                                   
    
                                  </div>
                                </div>
                            </div>
    
                            <!--- collapse 6 End  ---> 
    
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="Heading7">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#Collapse7" aria-expanded="false" aria-controls="Collapse7">
                                    OTHER MARKINGS
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                </button>
                                </h2>
                                <div id="Collapse7" class="accordion-collapse collapse " aria-labelledby="Heading7" data-bs-parent="#SubaccordionExample">
                                    <div class="accordion-body">
                            
                                        <p>
                                            This column lists other markings appearing on covers, either manuscript or handstamped. Markings most commonly listed are PAID and FREE. Less commonly found are the handstamped auxilliary markings, such as ADVERTISED, MISSENT, FORWARDED, etc. <br>
    
                                            <img src="_customtags/images/otherMarking-1.png" style="height: 200px;  width: 200px;margin-top:10px;margin-left: 100px;"> <br>
    
                                            <img src="_customtags/images/otherMarking-2.png" style="height: 200px;  width: 200px;margin-top:10px;margin-left: 100px;"> <br>
    
                                            Handstamped rate markings of unusual design are of special interest to collectors and they enhance the value of covers on which they appear. Those shown above are among the scarcer types.
                                            <br><br>
                                            When letters required double, triple, or higher rates of postage, and postmasters did not have the appropriate rating handstamps, they sometimes resorted to multiple strikes of a single rate handstamp, or a combination of rate markers to total the proper rate. Covers showing such uses are uncommon, and frequently command premium prices.
    
    
                                        </p>
                            
                                    </div>
                                </div>
                            </div>
    
                            <!--- Collapse 7 End --->
    
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="Heading8">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#Collapse8" aria-expanded="false" aria-controls="Collapse8">
                                    COLOR OF MARKINGS
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                </button>
                                </h2>
                                <div id="Collapse8" class="accordion-collapse collapse " aria-labelledby="Heading8" data-bs-parent="#SubaccordionExample">
                                    <div class="accordion-body">
                            
                                        <p>
                                            Manuscript markings are commonly found applied in black ink. This catalog makes no distinction in scarcity and value for manuscript markings applied in colors other than black except in the case of Territorial and Colonial markings.
                                            <br><br>
                                            Handstamped markings are commonly found applied in black, blue and red, and generally no distinction is made in evaluating markings in these colors. Handstamped markings applied in green, purple, magenta, yellow, brown, and orange are considerably scarcer and often command increased prices. Red markings sometimes turn brownish with age.

                                            
                                        </p>
                            
                                    </div>
                                </div>
                            </div>
    
                                <!--- Collapse 8 End --->
    
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="Heading9">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#Collapse9" aria-expanded="false" aria-controls="Collapse9">
                                    USING THE AMERICAN POSTAL MARKINGS CATALOG
                                    <span class="icon">
                                        <i class="plus-icon plus"></i>
                                        <i class="plus-icon minus"></i>
                                    </span>
                                </button>
                                </h2>
                                <div id="Collapse9" class="accordion-collapse collapse " aria-labelledby="Heading9" data-bs-parent="#SubaccordionExample">
                                    <div class="accordion-body">
                            
                                        <p>
                                            The American Postal Markings Catalog is an online database of markings found on covers up to May 31, 1861. It predominantly covers townmarks applied by postmasters to lettersheets and envelopes during this period. <br><br>

                                            To search the database:
                                                <ul>
                                                <li>	Select which state or states you want to include in the search. There is a choice for "All States" (which includes all of the 35,000+ records, or for individual states. Multiple states can be selected by holding the "CTRL" key while clicking on the state name in the selection box. States can be eliminated from the search by clicking the small "x" in the state name box.</li>
                                                <li>	Entering a Town name will limit results to that towns containing the string entered in the box. Partial names are supported and town name searches are not case sensitive. This is particularly useful if one is trying to identify the origin of a marking that is only partially visible.</li>
                                                <li>A single choice for shape and color can be specified.</li>
                                                <li>	Date ranges for the search can be specified, but it is currently recommended to leave the "Ignore Dates" box checked (see idiosyncrasies below).</li>
                                                
                                                </ul>
                                                <br><br>
                                                Working with the results:
                                                <ul>
                                                <li>	The number of records presented on a single page can be specified in the "Show XX Entries" box.</li>
                                                <li>	Records can be ordered by clicking on the column headings. Clicking on the heading toggles between ascending and descending order for the records.</li>
                                                <li>	Search results can be further narrowed by entering a text string in the "Search" box above the results. Text entered in this Search box is matched to text in all of the fields of the database. It is not case sensitive.</li>
                                                <li>	Additional columns can be added to the search results by clicking on the "Add Columns" button and specifying which columns to add. As a note, black is generally not listed, but can be assumed if nothing appears in the "Color" field. Likewise, markings should be assumed to be circular if nothing appears in the "Shape" field. "Raw Data" displays the original listing from the American Stampless Cover Catalog. "Same" in the raw data field would point the reader of the printed edition to the marking on the previous line. The number at the end of the Raw Data listing is the published Value of the marking. We have chosen not to include values in this database, as they are highly subjective and variable, based on supply, demand, and condition.</li>
                                                <li>	A selected image will be displayed on the results page, when available. Restricting searches to "Images Only - YES" will only display records with associated images. A small red "+" in the thumbnail image indicates that additional images for the marking are available. Clicking on the record link will display the record detail and all of the associated images. </li>
                                                <li>	Results can be printed or saved. Select the "Print" button at the bottom of the screen to open a new window with the selected and ordered records and columns. "Right click" on the screen and select "Print" from the displayed menu. This brings up the print dialog box. Printer destination can then be specified, as well as "Save to PDF." When saving in Adobe PDF format, the file name and location can be specified. As a note, clicking on the links for each record within the PDF flie will call up the online record details and additional scans, if connectivity is available.</li>
                                                <li>	Individual records can be printed, with images, by clicking the small printer icon at the bottom of the record detail page.</li>
                                                </ul>
                                                <br><br>

                                                There are some idiosyncrasies that users should be aware of:
                                                <ul>
                                                <li>	The import of the data followed the format of the 1997 edition of the Stampless Cover Catalog. As a result, the first records for a state are from the colonial or pre-statehood period. These are followed by Statehood handstamps and the listings of towns with recorded manuscript markings. New listings follow the manuscript markings in the record order. As a result, a search may appear to be "out of order" if listed by record number. Sorting by town (click the "Town" column heading) will merge the sets of records. </li>
                                                <li>	The Stampless Cover Catalog could have up to four listings for the same marking - Pre-statehood and statehood periods, as well as earliest and latest date listings. During import, each generated a record in the Postal Markings listings.  Over time, these will be merged, but please be aware that there may be duplication.</li>
                                                <li>	A lack of a standardized format in the "Dates Seen" in the Stampless Cover Catalog created some issues in searching for markings by date. It is recommended (for now) to check the "Ignore Dates" box on the search page to avoid problems with the differing (as well as Earliest and Latest) date listings.</li>
                                                <li>	Towns were listed as having manuscript town markings if a single example was recorded. Likewise, a town could have multiple different manuscript markings spanning a wide period and still only have a single "manuscript" listing. As additional images are added, examples of these different manuscript townmarks will be shown.</li>
                                                </ul>


                                        </p>
                            
                                    </div>
                                </div>
                            </div>
                                 <!--- Collapse 9 End --->
                          </div>
    
                           
                          <!--- Collapse end --->
                    </div>
                </div>
            </div>
        </div>
<!---         <div> 
            <button class="btn btn-primary" type="button" data-bs-toggle="collapse" data-bs-target="#collapseExample" aria-expanded="false" aria-controls="collapseExample">
                <i class="fa fa-th-large" aria-hidden="true"></i> <span>Gallery View</span>
            </button>
            <button class="btn btn-primary" type="button" data-bs-toggle="collapse" data-bs-target="#collapseExample1" aria-expanded="false" aria-controls="collapseExample1">
                <i class="fa fa-list" aria-hidden="true"></i> <span>List View</span>
            </button>
        </div>
        
        <div id="collapseContainer">
            <div class="collapse show" id="collapseExample" data-bs-parent="#collapseContainer">
                <div class="card card-body">
                    Some placeholder content for the collapse component. This panel is hidden by default but revealed when the user activates the relevant trigger.
                </div>
            </div>
            <div class="collapse" id="collapseExample1" data-bs-parent="#collapseContainer">
                <div class="card card-body">
                    Some placeholder content for the collapse component.
                </div>
            </div>
        </div> --->
        
        <div class="form-section">
            <div class="container">
                <div class="form-section-inner"> 
        
                    <cfinvoke component         =    "_components.states" 
                              method            =    "getList" 
                              returnvariable    =    "states">
                    </cfinvoke> 
                    
                    <cfinvoke component         =    "_components.townmarkColors" 
                              method            =    "getList" 
                              returnvariable    =    "colors">
                    </cfinvoke> 
                    
                    <cfinvoke component         =    "_components.townmarkShapes" 
                              method            =    "getList" 
                              returnvariable    =    "shapes">
                    </cfinvoke> 
                    
                    <cfset local.EarliestYear = 1700>
                    <cfset local.LatestYear = 1870>

                    <!--- Advanced Search Form --->
                    
                    <cfform action="/" method="post">
                        <div class="row d-flex justify-content-center" >
                            
                             <!---<div class="col-lg-3">
                                <div class="input-group mb-3">
                                    <label class="input-group-text" for="inputState" style="width:6em;">State</label>
                                    <cfselect class="form-select" name="StateID" id="inputState">
                                        <option value="0" <cfif session.search.stateID EQ 0>selected</cfif>>All States</option>
                                        <cfoutput query="states">
                                        <option value="#nStateID#" <cfif session.search.stateID EQ nStateID>selected</cfif>>#txtState#</option>
                                        </cfoutput>
                                    </cfselect>
                                </div> --->

                        
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                                <label class="input-group-text" for="StateID">State</label>
                                <select data-placeholder="Begin typing a name to filter..." multiple class="chosen-select           form-control"  name="StateID[]" id="StateID">
                                    <option value="205521" <cfif session.search.stateID EQ 205521>selected</cfif>>Select States</option>
                                    <option value="0" <cfif session.search.stateID EQ 0>selected</cfif>>All States</option>
                                    <cfoutput query="states">
                                        <option value="#nStateID#" <cfif ListFind(session.search.stateID, nStateID)>selected</cfif>>#txtState#</option>
                                    </cfoutput>
                                </select>
                                
                            </div>
                            <cfoutput>
                                <input type="hidden" name="StateID" id="StateIDD" value="#session.search.stateID#">
                            </cfoutput>
                        </div>

                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                                <span class="input-group-text" id="inputTown">Town</span>
                                <cfinput type="text" name="Town" value="#session.search.town#" class="form-control" id="inputTown">
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                                <label class="input-group-text" for="inputState">Begin Year</label>
                                <select class="form-select" name="BeginYear" id="inputEarliestYear">
                                    <cfloop from="#local.EarliestYear#" to="#local.LatestYear#" index="adder">
                                    <cfoutput>
                                        <option value="#adder#" <cfif session.search.beginYear EQ adder>selected</cfif>>#adder#</option>
                                    </cfoutput>
                                    </cfloop>
                                </select>
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                                <label class="input-group-text" for="inputState">End Year</label>
                                <select class="form-select" name="EndYear" id="inputLatestyear">
                                    <cfloop from="#local.LatestYear#" to="#local.EarliestYear#" step="-1" index="adder">
                                    <cfoutput>
                                        <option value="#adder#" <cfif session.search.endYear EQ adder>selected</cfif>>#adder#</option>
                                    </cfoutput>
                                    </cfloop>
                                </select>
                            </div>
                        </div>
                     </div>
                     <div class="row d-flex justify-content-center" >
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                              <label class="input-group-text" for="inputType">Type</label>
                              <select class="form-select" name="Type" id="inputType">
                                    <option value="all" selected>All Types</option>
                                    <cfoutput query="shapes">
                                    <option value="#txtTownmarkShape#" <cfif session.search.type EQ txtTownmarkShape>selected</cfif>>#txtTownmarkShape#</option>
                                    </cfoutput>
                              </select>
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                              <label class="input-group-text" for="inputColor">Color</label>
                              <select class="form-select" name="Color" id="inputColor">
                                    <option value="all" selected>All Colors</option> 
                                    <cfoutput query="colors">
                                    <option value="#txtTownmarkColor#" <cfif session.search.color IS txtTownmarkColor>selected</cfif>>#txtTownmarkColor#</option>
                                    </cfoutput>
                              </select> 
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                                <label class="input-group-text" for="inputState">Include Manuscripts</label>
                                <cfselect class="form-select" name="includeManuscripts" id="inputState">
                                    <option value="0" <cfif session.search.includeManuscripts EQ 0>selected</cfif>>No</option>
                                    <option value="1" <cfif session.search.includeManuscripts EQ 1>selected</cfif>>Yes</option>
                                </cfselect>
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <div class="input-group mb-4">
                                <label class="input-group-text" for="inputState">Images Only</label>
                                <cfselect class="form-select" name="imagesOnly" id="inputState">
                                    <option value="0" <cfif session.search.stateID EQ 0>selected</cfif>>No</option>
                                    <option value="1" <cfif session.search.imagesOnly EQ 1>selected</cfif>>Yes</option>
                                </cfselect>
                            </div>
                        </div>
                        <input type="hidden" name="subsearchValue" id="subsearchValue" value="">
                     </div>
                     <div class="row d-flex justify-content-center" >
                        <div class="col-lg-3 checkbox-field">
                            <!--- <cfdump var="#session.search#"> --->
                            <input name="withoutYear" value="1" <cfif session.search.withoutYear EQ 1 >checked</cfif> type="checkbox"> <span>Ignore Dates</span>
                            
                        </div>
                        <div class="col-lg-3">
                        
                        </div>
                        <div class="col-lg-3">
                        
                        </div>
                        <div class="col-lg-3">
                            <button type="submit" name="btnAdvSearch" class="btn btn-success" style="float:right;">Search</button>
                            <!--- <cfinput name="btnRest" type="Reset" class="btn btn-dark" value="Reset Form"> --->
                            <!--- <a href="/?clearSearch=1"><button type="button" class="btn btn-dark">Clear Search</button></a> --->
                        </div>
                     </div>
                    </cfform>
                
                </div> 
            </div>
        </div>
     </div>
	</cfcase>
    
	<cfcase value="2"> 
        <div class="container">
            <div class="row mt-4">
                <div class="col-12"> 
                    <script language="javascript"> 
                    function toggleIt(showHideDiv, switchTextDiv) {
                        var ele = document.getElementById(showHideDiv);
                        var text = document.getElementById(switchTextDiv);
                        if(ele.style.display == "block") {
                                ele.style.display = "none";
                            text.innerHTML = "Advanced Search";
                        }
                        else {
                            ele.style.display = "block";
                            text.innerHTML = "Close Advanced Search";
                        }
                    }
                    </script>
                    
                    <cfinvoke component         =    "_components.states" 
                              method            =    "getList" 
                              returnvariable    =    "states">
                    </cfinvoke> 
                    
                    <cfinvoke component         =    "_components.townmarkColors" 
                              method            =    "getList" 
                              returnvariable    =    "colors">
                    </cfinvoke> 
                    
                    <cfinvoke component         =    "_components.townmarkShapes" 
                              method            =    "getList" 
                              returnvariable    =    "shapes">
                    </cfinvoke> 
                    
                    <cfset local.EarliestYear = 1700>
                    <cfset local.LatestYear = 1870>
                    
                    <!--- Advanced Search (show/hide) --->
                    <div class="row mt-2" style="display:block;">
                        <div class="col-12"> 
                            <p align="center"><a id="myHeader1" href="javascript:toggleIt('myContent1','myHeader1');" class="btn btn-success">Advanced Search</a></p>
                        </div>
                    </div>

                    <!--- Advanced Search Form --->
                    <div class="row mt-4 d-flex justify-content-center" >
                        <div class="col-lg-3"></div>
                        <div class="col-lg-6" style=""> 
                            <div id="myContent1" style="display:none;background-color: whitesmoke; padding: 2em 2em; border: 1px solid grey;">
                                <cfform action="/" method="post">
                                    <div class="input-group mb-3">
                                        <label class="input-group-text" for="inputState" style="width:6em;">State</label>
                                        <cfselect class="form-select" name="StateID" id="inputState">
                                            <option value="205521" <cfif session.search.stateID EQ 205521>selected</cfif>>Select States</option>
                                            <option value="0" <cfif session.search.stateID EQ 0>selected</cfif>>All States</option>
                                            <cfoutput query="states">
                                            <option value="#nStateID#" <cfif session.search.stateID EQ nStateID>selected</cfif>>#txtState#</option>
                                            </cfoutput>
                                        </cfselect>
                                    </div>
                                    <div class="input-group mb-3">
                                        <div class="input-group mb-3">
                                          <span class="input-group-text" id="basic-addon3" style="width:6em;">Town</span>
                                          <cfinput type="text" name="Town" value="#session.search.town#" class="form-control" id="basic-url" aria-describedby="basic-addon3">
                                        </div>
                                    </div>

                                    <div class="input-group mb-3">
                                        <span class="input-group-text" for="inputEarliestYear" style="width:6em;">Begin Year</span>
                                        <select class="form-select" name="BeginYear" id="inputEarliestYear">
                                            <cfloop from="#local.EarliestYear#" to="#local.LatestYear#" index="adder">
                                            <cfoutput>
                                                <option value="#adder#" <cfif session.search.beginYear EQ adder>selected</cfif>>#adder#</option>
                                            </cfoutput>
                                            </cfloop>
                                        </select>
                                        <span class="input-group-text" for="inputLatestyear" style="width:6em;">End Year</span>
                                        <select class="form-select" name="EndYear" id="inputLatestyear">
                                            <cfloop from="#local.LatestYear#" to="#local.EarliestYear#" step="-1" index="adder">
                                            <cfoutput>
                                                <option value="#adder#" <cfif session.search.endYear EQ adder>selected</cfif>>#adder#</option>
                                            </cfoutput>
                                            </cfloop>
                                        </select>
                                    </div>

                                    <div class="input-group mb-3">
                                      <label class="input-group-text" for="inputType" style="width:6em;">Type</label>
                                      <select class="form-select" name="Type" id="inputType">
                                            <option value="all" selected>All Types</option>
                                            <cfoutput query="shapes">
                                            <option value="#txtTownmarkShape#" <cfif session.search.type EQ txtTownmarkShape>selected</cfif>>#txtTownmarkShape#</option>
                                            </cfoutput>
                                      </select>
                                    </div>
                                    <div class="input-group mb-3">
                                      <label class="input-group-text" for="inputColor" style="width:6em;">Color</label>
                                      <select class="form-select" name="Color" id="inputColor">
                                            <option value="all" selected>All Colors</option> 
                                            <cfoutput query="colors">
                                            <option value="#txtTownmarkColor#" <cfif session.search.color IS txtTownmarkColor>selected</cfif>>#txtTownmarkColor#</option>
                                            </cfoutput>
                                      </select> 
                                    </div>
                                    <div class="input-group mb-3">
                                        <label class="input-group-text" for="inputState" style="width:6em;">Include Manuscripts</label>
                                        <cfselect class="form-select" name="includeManuscripts" id="inputState">
                                            <option value="0" <cfif session.search.stateID EQ 0>selected</cfif>>No</option>
                                            <option value="1" <cfif session.search.includeManuscripts EQ 1>selected</cfif>>Yes</option>
                                        </cfselect>
                                    </div>
                                    <div class="input-group mb-3">
                                        <label class="input-group-text" for="inputState" style="width:6em;">Images Only</label>
                                        <cfselect class="form-select" name="imagesOnly" id="inputState">
                                            <option value="0" <cfif session.search.stateID EQ 0>selected</cfif>>No</option>
                                            <option value="1" <cfif session.search.imagesOnly EQ 1>selected</cfif>>Yes</option>
                                        </cfselect>
                                    </div>
                                    <div class="col-lg-3">
                                        <input name="withoutYear" value="1" <cfif session.search.withoutYear EQ 1 >checked</cfif> type="checkbox"> Without Year
                                    </div>
                                    <input type="hidden" name="subsearchValue" id="subsearchValue" value="">
                                    <button type="hidden" name="subsearchbutton" id="subsearchbutton" class="btn btn-success">subSearch</button>
                                    <button type="submit" name="btnAdvSearch" class="btn btn-success" >Search</button>
                                    <!--- <cfinput name="btnRest" type="Reset" class="btn btn-dark" value="Reset Form"> --->
                                    <!--- <a href="/?clearSearch=1"><button type="button" class="btn btn-dark">Clear Search</button></a> --->
                                </cfform>
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <!--- <input name="withoutYear" value="1" <cfif session.search.withoutYear EQ 1 >checked</cfif> type="checkbox"> Without Year --->
                        </div>
                    </div>
                </div>
            </div>    
        </div>
	</cfcase>
</cfswitch>

<script language="javascript">
    // Initialize Select2 for the State dropdown
    $(document).ready(function () {
 
    var chosenSelect = $("#StateID").chosen();

    chosenSelect.trigger("chosen:updated");
    
    chosenSelect.change(handleStateChange);
    // document.getElementById("StateID_chosen").style.width = "50%";
    $(".chosen-select").chosen({
        no_results_text: "Oops, nothing found!"
        })
    });
   //   $('#StateIDStateID').select2(); // Corrected ID to match your HTML
   function handleStateChange() {
    var selectedValues = $("#StateID").val();

    if (selectedValues) {
        var selectedString = selectedValues.join(',');
        $("#StateIDD").val(selectedString);
        console.log("Selected Values:", selectedValues);
        console.log("Selected String:", selectedString);
    } else {
        // Handle the case when no option is selected
        $("#StateIDD").val('');
        console.log("No option selected");
    }
}




  </script>
  

