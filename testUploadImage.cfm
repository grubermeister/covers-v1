<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Image Upload</title>
</head>
<body>
    <h1>Image Upload</h1>
    <cfform id="uploadForm" enctype="multipart/form-data">
        <input type="file" name="image" id="image" accept="image/*">
        <button type="button" onclick="uploadImage()">Upload Image</button>
    </cfform>
    <div id="uploadStatus"></div>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script>
        function uploadImage() {
            // var formData = new FormData(document.getElementById('uploadForm'));
            var files = $("#image").prop("files");
            var f = files[0];
            formData.append("pdf", f);
            // url: '/_components/townmarkImages.cfc?method=UploadMissingImage',


            console.log(f);
            console.log(formData);

            $.ajax({
                type: "POST",              
                url: '_components/mycomp.cfc?method=up',
                data: formData, // Use the formData object
                processData: false, // tell jQuery not to process the data
                contentType: false,
                success: function(response) {
                    // Handle success if needed
                    console.log('Response:', response);
                },
                error: function(xhr, status, error) {
                    // Handle error if needed
                    console.error('Error:', error);
                }
            });
        }
    </script>
</body>
</html>
