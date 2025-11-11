$(function(){
	$('[rel="bootTip"]').tooltip();
	setupTablesorter();

	$.validator.addMethod("phoneSGP", function(value, element) {
		return this.optional(element) || /^((\+){0,1}65(\s){0,1}(\-){0,1}(\s){0,1})?([0-9]{8})$/.test(value);
	}, "Please specify a valid phone number.");
	validateConfig = {
			highlight: function(element, errorClass, validClass){
				$(element).parents("div.form-group").addClass("has-error").removeClass("has-success");
			},
			unhighlight: function(element, errorClass, validClass){
				$(element).parents(".has-error").removeClass("has-error").addClass("has-success");
			},
			errorPlacement: function($error, $element){
				$error.addClass("help-block error").appendTo($element.parents("div.controls"));
			}
		};
	// $('form').each(function () {
	// 	$(this).validate(validateConfig);
	// });
	// $('.btn-default.cancel').click(function(){
	// 	window.location = '#buildurl("#getSection()#")#';
	// });

	// Javascript to enable link to tab
	var url = document.location.toString();
	if (url.match('#')) {
	    $('.nav-tabs a[href="#' + url.split('#')[1] + '"]').tab('show');
	} 

	// Change hash for page-reload
	$('.nav-tabs a').on('shown.bs.tab', function (e) {
	    window.location.hash = e.target.hash;
	});

	$('#BeginDate,#EndDate').datepicker({startDate:'01/01/2009',autoclose:true, orientation: "auto"}); 
	// $('#EndDate').datepicker({startDate:'01/01/2009',autoclose:true});	

	
});

function setupTablesorter() {
	$('table.tablesorter').each(function (i, e) {
		var myHeaders = {}
		$(this).find('th.nosort').each(function (i, e) {
			myHeaders[$(this).index()] = { sorter: false };
		});
		//$(this).tablesorter({ headers: myHeaders });
	});
}

function NewWindow(mypage, myname, w, h, scroll, resizable) {
	var winl = (screen.width - w) / 2;
	var wint = (screen.height - h) / 2;
	winprops = 'height='+h+',width='+w+',top='+wint+',left='+winl+',scrollbars='+scroll+',resizable='+resizable+''
	win = window.open(mypage, myname, winprops)
	if (parseInt(navigator.appVersion) >= 4) { win.window.focus(); }
	return false;
}

$(document).ready(function() {
    $('#addProductsForm,#addEditCustomer,#addEditUser,#addEditDiscount').bootstrapValidator({
        excluded: [':disabled', ':hidden', ':not(:visible)', ':checkbox'],
        feedbackIcons: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },

        fields: {

            Item: {
                validators: {
                    notEmpty: {
                        message: 'The Item Number is required and can\'t be empty'
                    }

                }
            },
            
            Description: {
                validators: {
                    notEmpty: {
                        message: 'The  Description is required and can\'t be empty'
                    }
                }
            },
            
            Price: {
                validators: {
                    notEmpty: {
                        message: 'The Price is required and can\'t be empty'
                    }
                }
            },

            SubItem1: {
                validators: {
                    notEmpty: {
                        message: 'The SubItem1 is required and can\'t be empty'
                    }
                }
            },
            SubDescription1: {
                validators: {
                    notEmpty: {
                        message: 'The SubDescription1 is required and can\'t be empty'
                    }
                }
            },
            Email: {
                validators: {
                    notEmpty: {
                        message: 'The email address is required and can\'t be empty'
                    },
                    emailAddress: {
                        message: 'The input is not a valid email address'
                    }
                }
            },
            Password: {
                validators: {
                    notEmpty: {
                        message: 'The password is required and can\'t be empty'
                    },
                    stringLength: {
                        min: 6,
                        message: 'The password must be more than 5 characters'
                    }
                }
            },
            Name: {
                validators: {
                    notEmpty: {
                        message: 'The Name is required and can\'t be empty'
                    }
                }
            },
            Address: {
                validators: {
                    notEmpty: {
                        message: 'The Address is required and can\'t be empty'
                    }
                }
            },
            City: {
                validators: {
                    notEmpty: {
                        message: 'The City is required and can\'t be empty'
                    }
                }
            },
            State: {
                validators: {
                    notEmpty: {
                        message: 'The State is required and can\'t be empty'
                    }
                }
            },
            Postal: {
                validators: {
                    notEmpty: {
                        message: 'Please enter postal code.'
                    },
                    digits: {
                        message: 'The postal code can contain digits only'
                    }
                }
            },
            Country: {
                validators: {
                    notEmpty: {
                        message: 'The Country is required and can\'t be empty'
                    }
                }
            },
            txtName: {
                validators: {
                    notEmpty: {
                        message: 'The Name is required and can\'t be empty'
                    }
                }
            },
            txtUsername: {
                validators: {
                    notEmpty: {
                        message: 'The txtUsername  is required and can\'t be empty'
                    },
                    emailAddress: {
                        message: 'The input is not a valid email address'
                    }
                }
            },
            txtPassword: {
                validators: {
                    notEmpty: {
                        message: 'The password is required and can\'t be empty'
                    },
                    stringLength: {
                        min: 6,
                        message: 'The password must be more than 5 characters'
                    }
                }
            },
            Discount: {
                validators: {
                    notEmpty: {
                        message: 'Please enter Discount value.'
                    },
                    digits: {
                        message: 'The Discount can contain digits only'
                    }
                }
            },
            txtTitle: {
                validators: {
                    notEmpty: {
                        message: 'The title is required and can\'t be empty'
                    }
                }
            },
            ngoalAmount: {
                validators: {
                    notEmpty: {
                        message: 'Please enter goal amount.'
                    },
                    digits: {
                        message: 'The goal amount can contain digits only'
                    }
                }
            },
            txtChurch: {
                validators: {
                    notEmpty: {
                        message: 'The church is required and can\'t be empty'
                    }
                }
            },
            txtWepayEmail: {
                validators: {
                    notEmpty: {
                        message: 'The email address is required and can\'t be empty'
                    },
                    emailAddress: {
                        message: 'The input is not a valid email address'
                    }
                }
            },
            nDonations: {
                validators: {
                    notEmpty: {
                        message: 'Please enter donations.'
                    },
                    digits: {
                        message: 'The donations can contain digits only'
                    }
                }
            },
            txtLocation: {
                validators: {
                    notEmpty: {
                        message: 'The location is required and can\'t be empty'
                    }
                }
            },
            memDescription: {
                validators: {
                    notEmpty: {
                        message: 'The description is required and can\'t be empty'
                    }
                }
            }
        }
    });
        $('#CustomersTable,#productsTable,#usersTable').DataTable({
        	columnDefs: [{
        		targets: "nosort",
        		orderable: false
    		}]
        });
});
    