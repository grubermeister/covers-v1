<!DOCTYPE html>
<html>
    <head>
        <title></title>
        <style>
            body {
                padding: 0;
                margin: 0;
            }
            .mail-template {
                background-color: #e1e1e2;
                height: 100vh;
            }
            .mail-template .mail-template-container {
                max-width: 700px;
                margin: auto;
                position: relative;
            }
            .mail-template .mail-template-header {
                padding: 20px;
                background-color: #5cb85c;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            .mail-template .logo {
                display: block;
                width: 100%;
            }
            .mail-template .logo img {
                height: auto;
                width: auto;
            }
            .mail-template .mail-template-wrapper {
                padding: 20px;
                width: 700px;
                position: absolute;
                top: -50px;
                margin-top: -50px;
            }
            .mail-template .mail-template-wrapper .template-footer {
                text-align: center;
            }
            .mail-template .mail-template-wrapper .template-content-box {
                border-radius: 8px;
                background-color: #FFFFFF;
                box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
            }
            .mail-template .mail-template-wrapper .template-content-box .template-content {
                padding: 30px;
            }
            .mail-template .mail-template-wrapper .template-content-box .top-header {
                padding: 20px;
            }
            .mail-template .mail-template-wrapper .template-content-box .template-footer {
                padding: 20px 0;
                background-color: #5cb85c;
                border-bottom-left-radius: 5px;
                border-bottom-right-radius: 5px;
            }
            .mail-template .mail-template-wrapper .template-content-box .template-footer p {
                margin: 0px;
                color: #fff;
            }
            p {
                margin-top: 0;
                margin-bottom: 1rem;
                color: #000;
            }
            .top-header .checked-logo {
                margin-top: 30px;
                display: block;
                width: 100%;
                text-align: center;
            }
            .top-header .checked-logo img {
                height: 100px;
                width: 100px;
                border-radius: 50%;
                filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);
            }
        </style>
        </style>
    </head>
    <body>
        <div class="mail-template">
            <div class="mail-template-header" style="display: flex;align-items: center;justify-content: center;text-align:center;">
                <div class="logo">
                    <img src="https://www.worldcovers.org/email-templates/logo.png" alt="logo">
                </div>
            </div>
            <div class="mail-template-container">
                <div class="mail-template-wrapper" style="margin-top: -50px;">
                    <div class="template-content-box">
                        <div class="top-header">
                            <div class="checked-logo">
                                <img src="https://www.worldcovers.org/email-templates/icon.png" alt="checked" style="filter: brightness(0) saturate(100%) invert(62%) sepia(17%) saturate(1209%) hue-rotate(71deg) brightness(97%) contrast(94%);">
                            </div>
                        </div>
                        <div class="template-content">
                            <p>Dear User, </p>
                            <p><strong>Congratulation!</strong> Following Record has been Approved.</p>
                            <p><strong>Postmark:</strong> <cfoutput>#postmarkPlaceholder#</cfoutput>.</p>
                            <p>Regards,</p>
                            <p>Worldcovers</p>
                        </div>
                        <div class="template-footer">
                            <p>© 2024 Worldcovers. All rights reserved.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>