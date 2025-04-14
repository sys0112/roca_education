//==================================================
// 전역변수
//==================================================
var menuInfo;
var passwordRegex = /^(?=.*[a-zA-Z])(?=.*[!@#$%^*+=-])(?=.*[0-9]).{8,16}$/;
var constraints = [];
var headerHeight = 30;

//==================================================
// 입력폼 포맷 설정
//==================================================
// 숫자 입력 관련 모음. 필요한 경우 $(document).ready() 에 사용하면 됨.
// 스크립트에 의해 동적으로 그려지는 input 에는 미리 선언된 이벤트가 자동으로 바인딩 되지 않으므로
// 화면에서 동적 렌더링 이후 마다 매번 다시 호출해줘야 함
function setInputFormat() {
    // 숫자만 입력
	$(".only-num").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/\D/g, "");
	  	e.target.value = val;
	});

    // 숫자와 소수점만 입력
	$(".num-dot").off("input").on("input", function(e) {
		var val = e.target.value;
		// 이미 소수점 입력되었는지 확인
		if (val.match(/\./g)?.length > 1) {
		  	// 마지막 입력된 소수점 제외
		  	val = val.substring(0, val.length - 1);
		} else {
		  	// 사용자 입력값은 모두숫자와 소수점만 받는다.(나머지는 ""처리)
		  	val = val.replace(/[^0-9.]/g, "");
		}
	  	e.target.value = val;
	});
	
	// 영문만 입력
	$(".only-eng").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 영문만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^a-z]/gi, "");
	  	e.target.value = val;
	});

	// 영문 대문자, 숫자만 입력
	$(".only-engnumUpper").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 영문 대문자, 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^a-z0-9]/gi, "");
	  	e.target.value = val.toUpperCase();
	});

	// 한글만 입력
	$(".only-kor").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 한글만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[a-z0-9]|[ \[\]{}()<>?|`~!@#$%^&*-_+=,.;:\"'\\]/g, "");
	  	e.target.value = val;
	});
	
	// 한글, 숫자만 입력
	$(".kornum").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 한글, 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^ㄱ-ㅎ가-힣0-9]/gi, "");
	  	e.target.value = val;
	});
	
	// 영문, 숫자만 입력
	$(".engnum").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 영문, 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^a-z0-9]/gi, "");
	  	e.target.value = val;
	});


    // 금액 처럼 콤마를 써야하는 input 에 클릭하면
	// 콤마를 지우고 커서를 '맨 오른쪽'으로 이동시킨다.
	$('.num-comma').click(function() {

        var val = $(this).val().replaceAll(',', '');

        val = Number(val) == 0 ? '' : val;

        $(this).val( val );

        var len = $(this).val().length;

        $(this)[0].setSelectionRange(len, len);
    });

	// 탭 키를 눌러 포커스되도록 한 경우에도
	// 콤마를 지우고 커서를 '맨 오른쪽'으로 이동시킨다.
    $('.num-comma').focus(function() {

        var val = $(this).val().replaceAll(',', '');

        val = Number(val) == 0 ? '' : val;

        $(this).val( val );

        var len = $(this).val().length;

        $(this)[0].setSelectionRange(len, len);
    });

    // blur 되면 천 단위로 콤마를 다시 찍어준다.
    $('.num-comma').blur(function() {
        var str = $(this).val();
        str = str.replace(/[^-+\.\d]/g, '');
        str = Number(str) + '';

        var regExp = /^([-+]?\d+)(\d{3})(\.\d+)?/;

        while (regExp.test(str)) {
            str = str.replace(regExp, '$1' + ',' + '$2' + '$3');
        }

        $(this).val( str );
    });

    // 전화번호 입력 시 숫자와 하이픈만 입력되도록 한다.
    $('.tel-num').keyup(function() {
        //$(this).val($(this).val().replace(/[^0-9-]/gi, ''));
        $(this).val($(this).val().replace(/[^0-9]/gi, ''));
    });

    // 포커스 되면 하이픈을 지운다.
    //$('.tel-num').focus(function() {
    //    $(this).val( $(this).val().replaceAll('-', '') );
    //});

    // 하이픈을 입력하지 않아도, 하이픈을 아무렇게 입력해도
    // 전화번호 포맷에 맞게 다시 만들어준다.
    $('.tel-num').blur(function() {

        var str = $(this).val().toString().replaceAll('-', '');

        if ( str.length ==  9 ) {
        	$(this).val( str.substring(0,  2) + '-' + str.substring(2,  5) + '-' + str.substring(5,  9) );
        	
        } else if ( str.length == 10 ) {
        	if ( str.substring(0, 2) == '02' ) {
        		$(this).val( str.substring(0,  2) + '-' + str.substring(2,  6) + '-' + str.substring(6, 10) );
        	} else {
        		$(this).val( str.substring(0,  3) + '-' + str.substring(3,  6) + '-' + str.substring(6, 10) );
        	}
        	
        } else if ( str.length == 11 ) {
        	$(this).val( str.substring(0,  3) + '-' + str.substring(3,  7) + '-' + str.substring(7, 11) );
        }
    });

	// 날짜입력 제어
	$(".date-num").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/\D/g, "").substring(0, 8);
	  	var length = val.length;
	  
	  	// 출력할 결과 변수
	  	var result = '';
	  
	  	// 5개일때 - 20221 : 바로 출력
	  	if(length < 6) result = val;
	  	// 6~7일 때 - 202210 : 2022-101으로 출력
	  	else if(length < 8){
	  		result += val.substring(0,4);
	    	result += "-";
	    	result += val.substring(4);
	  	// 8개 일 때 - 2022-1010 : 2022-10-10으로 출력
	  	} else{
	  		result += val.substring(0,4);
	    	result += "-";
	    	result += val.substring(4,6);
	    	result += "-";
	    	result += val.substring(6);
	  	}
	  	e.target.value = result;
	});

	// 시간입력 제어
	$(".time-num").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/\D/g, "").substring(0, 4);
	  	var length = val.length;
	  
	  	// 출력할 결과 변수
	  	var result = '';
	  
	  	// 2개일때 - 13 : 바로 출력
	  	if(length < 3) {
			result = val;
	  	}else {
	  		result += val.substring(0,2);
	    	result += ":";
	    	result += val.substring(2);
	  	}
	  	e.target.value = result;
	});
	
	// 주민등록번호 입력
	$(".ssn").off("input").on("input", function(e) {
		var val = e.target.value;
	
	  	e.target.value = formatSocialSecurityNumber(val);
	});
}

//----------------------------------------------
// 주민등록번호 포맷
//----------------------------------------------
function formatSocialSecurityNumber(str) {
	let originStr = str;
	let maskingStr;

	if (checkNull(originStr) == true) {
		return originStr;
	}

	if (originStr.length >= 14) {
		return originStr;
	}

	originStr = originStr.replace(/([^0-9])/g, "");
	maskingStr = originStr.replace(/(\d{6})(\d{7})/, "$1-$2");

	return maskingStr;
}

// null 체크
function checkNull(str) {
	if (typeof str == "undefined" || str == null || str == "") {
		return true;
	}
	else {
		return false;
	}
}



/** AJAX 함수 시작 */
// AJAX 호출
function ajaxRequest(options) {
	
	let contentType = (options.contentType != null) ? options.contentType : 'application/x-www-form-urlencoded; charset=UTF-8';
	let processData = (options.processData != null) ? options.processData : true;
	let async = (options.async != null) ? options.async : true;
	
	let showsLoadingImage = (options.showsLoadingImage != null) ? options.showsLoadingImage : true;
	
	$.ajax({
		url: options.url,
		type: options.type || 'post',
		data: options.data,
		contentType: contentType,
		processData: processData,
		dataType: options.dataType || 'json',
		async: async,
		beforeSend: options.beforeSend || function(request) {	// 여러 건의 ajax를 동시에 호출해서 로딩바 동기화가 필요할 경우, beforeSend()와 complete()를 오버라이딩해서 사용할 것
			//setTimeout(function() {
				if (showsLoadingImage) showLoadingImage(options.loadingMsg);
			//}, 100);
		},
		complete: options.complete || function() {
			if (showsLoadingImage) hideLoadingImage();
			
			if (typeof options.complete == 'string') {
				window[options.complete];
			} else if (typeof options.complete == 'function') {
				options.complete();
			}
		},
		success: function(responseData) {
			if (showsLoadingImage) hideLoadingImage();

			//----------------------------------------
			// 세션 종료 체크
			//----------------------------------------
			if (responseData.resultCode == '-9999') {
				dangerModal.show("시스템 알림", responseData.resultMsg);
				$("#dangerModal").find(".confirm").off("click").on("click", function() {
					location.href= contextRoot + "/";
				});	
				return;
			}
			
			responseData.paramData = options.data;
			
			let resultList = responseData.resultList;
			let paginationInfo = responseData.paginationInfo;
			
			// 목록이 있으면 목록을, 없으면 상세를 두 번째 파라미터로 반환
			if (resultList == null) {
				resultList = responseData.resultDetail;
			}
			
			if (typeof options.success == 'string') {
				window[options.success](responseData, resultList, paginationInfo);
				
			} else if (typeof options.success == 'function') {
				options.success(responseData, resultList, paginationInfo);
			}
		},
		error: options.error || function(jqXhr, textStatus, errorThrown) {
			if (showsLoadingImage) hideLoadingImage();

			ajaxError(jqXhr, textStatus, errorThrown, options.failCallBack);
		}
	});
}

// AJAX 오류 처리
function ajaxError(jqXhr, textStatus, errorThrown, failCallBack) {
	//modalAlert('오류가 발생했습니다. 관리자에게 문의하시기 바랍니다.');
	console.log('오류 발생');
	console.log(jqXhr);
	console.log(textStatus);
	
	if (typeof failCallBack == 'function') {
		failCallBack(jqXhr, textStatus, errorThrown);
		
	} else if (typeof failCallBack == 'string') {
		window[failCallBack](jqXhr, textStatus, errorThrown);
	}   
}

// 로딩 이미지 출력
function showLoadingImage(loadingMsg) {
	$('#loadingMsg').html(loadingMsg);
	$('#preLoader').show();
	$('body').addClass('modal-open');
}

// 로딩 이미지 숨김
function hideLoadingImage() {
	$('#loadingMsg').html('');
	$('.preLoader').hide();

	if ($('.modal.fade.show').length == 1) {
		$('body').removeClass('modal-open');
	}
}

/** AJAX 함수 종료  */

/** jQuery 커스텀 함수 시작 */

// 세부 공통코드 목록을 드랍다운에 추가
$.fn.setCommonCodeList = function(params) {
	var selectbox = $(this);
	
    selectbox.children().remove();
    
    if (params.optionValue) {
		selectbox.append("<option value=" + params.optionValue + ">" + params.optionLabel + "</option>");
	} else if (params.optionLabel) {
		selectbox.append("<option value=''>" + params.optionLabel + "</option>");
	} else {
		//selectbox.append("<option value=''>전체</option>");
	}
    
    var url = params.url || '/common/selectCommonCodeList.do';
    
    var ajaxOption = {
		url : url,
		data : { codeLvl 		: params.codeLvl
				,daeCd  		: params.daeCd
				,soCd   		: params.soCd
				,sayongYn 		: params.sayongYn
				,item01 		: params.item01 
				,item02 		: params.item02 
				,item03 		: params.item03 
				,item04 		: params.item04 
				,item05			: params.item05 
				,item06 		: params.item06 
				,item07 		: params.item07 
				,item08 		: params.item08 
				,item09			: params.item09 
				,item10 		: params.item10
				,s_sysGb		: params.s_sysGb
				,s_year 		: params.s_year
				,s_gwajeongGb	: params.s_gwajeongGb
				,s_jangbiGb		: params.s_jangbiGb
				,s_gyobeomGb	: params.s_gyobeomGb
				,s_gwonyeokGb	: params.s_gwonyeokGb
				,s_hunryeonGb	: params.s_hunryeonGb
				,s_hakgundanCd	: params.s_hakgundanCd
	            ,s_chasu	    : params.s_chasu
				,s_psDaedae	    : params.s_psDaedae
				,s_psJungdae	: params.s_psJungdae
				,s_psSodae	    : params.s_psSodae
			}, 
		showsLoadingImage : false,
		success : function (responseData, resultList) {
			var labelField = params.labelField || 'name';
			var valueField = params.valueField || 'code';
			
			// 조회값 파라미터에 셋팅 (caller에서 참조할 수 있도록)
			params.dataList = resultList;

			$.each(resultList, function(index, item) {
				selectbox.append("<option value='" + item[valueField] + "'>" + item[labelField] + "</option>");
			});
		   
			if (params.defaultValue) {
		    	selectbox.val(params.defaultValue);
		    	selectbox.trigger('change');
			}
		   
			if (typeof params.callbackFunc == 'string') {
				window[params.callbackFunc](params);

			} else if (typeof params.callbackFunc == 'function') {
				params.callbackFunc(params);
			}
		}
	}
	
	ajaxRequest(ajaxOption);
}

// 대대, 중대, 소대 목록을 드랍다운에 추가
$.fn.setNdaeCodeList = function(params) {
	var selectbox = $(this);
	
    selectbox.children().remove();
    
    if (params.optionValue) {
		selectbox.append("<option value=" + params.optionValue + ">" + params.optionLabel + "</option>");
	} else if (params.optionLabel) {
		selectbox.append("<option value=''>" + params.optionLabel + "</option>");
	} else {
		//selectbox.append("<option value=''>전체</option>");
	}
    
    var url = params.url || '/common/selectNdaeCodeList.do';
    
    var ajaxOption = {
		url : url,
		data : { daedae_gb 		: params.daedae_gb
		        ,s_year 		: params.s_year
				,s_gwajeongGb	: params.s_gwajeongGb
	            ,s_chasu	    : params.s_chasu
				,s_psDaedae	    : params.s_psDaedae
				,s_psJungdae	: params.s_psJungdae
				,s_psSodae	    : params.s_psSodae

			}, 
		showsLoadingImage : false,
		success : function (responseData, resultList) {
			var labelField = params.labelField || 'daedaeNm';
			var valueField = params.valueField || 'daedaeCd';
			
			$.each(responseData.resultList, function(index, item) {
				selectbox.append("<option value='" + item[valueField] + "'>" + item[labelField] + "</option>");
			});
		   
			if (params.defaultValue) {
		    	selectbox.val(params.defaultValue);
		    	selectbox.trigger('change');
			}
		   
			if (typeof params.callbackFunc == 'string') {
				window[params.callbackFunc](params);

			} else if (typeof params.callbackFunc == 'function') {
				params.callbackFunc(params);
			}
		}
	}
	
	ajaxRequest(ajaxOption);
}


// 학군단, 분리학군단
$.fn.sethakgunCodeList = function(params) {
	var selectbox = $(this);
	
    selectbox.children().remove();
    
    if (params.optionValue) {
		selectbox.append("<option value=" + params.optionValue + ">" + params.optionLabel + "</option>");
	} else if (params.optionLabel) {
		selectbox.append("<option value=''>" + params.optionLabel + "</option>");
	} else {
		//selectbox.append("<option value=''>전체</option>");
	}
    var url = params.url || '/assessment/assessment/grade/selectHakgundanList.do';
    var ajaxOption = {
		url : url,
		data : { 
			gubun : params.gubun
			,gwonyeok_gb : params.gwonyeok_gb
			,hakgundan_cd : params.hakgundan_cd
		}, 
		showsLoadingImage : false,
		success : function (responseData, resultList) {
			var labelField = params.labelField || 'NAME';
			var valueField = params.valueField || 'CODE';
			
			$.each(resultList, function(index, item) {
				selectbox.append("<option value='" + item[valueField] + "'>" + item[labelField] + "</option>");
			});
		   
			if (params.defaultValue) {
		    	selectbox.val(params.defaultValue);
		    	selectbox.trigger('change');
			}
		   
			if (typeof params.callbackFunc == 'string') {
				window[params.callbackFunc](params);

			} else if (typeof params.callbackFunc == 'function') {
				params.callbackFunc(params);
			}
		}
	}
	
	ajaxRequest(ajaxOption);
}

// form 입력 데이터를 오브젝트로 반환
$.fn.serializeFormData = function() {
	var form = $(this);
	// disabled 제거 
	var disabled = form.find(":input:disabled").removeAttr("disabled");
    var arr = form.serializeArray();
    var data = {};
    
    $.each(arr, function(idx, el) {
    	
    	if (data[el.name] == null) {
    		data[el.name] = el.value;
    		
    	} else {
    		// 동명의 key가 존재하면 checkbox로 판단하고 콤마(,) 구분자로 값을 붙여서 반환
    		data[el.name] += "," + el.value;
    	}
    });

	// disabled 복원
	disabled.attr("disabled", "disabled");

    return data;
}

// form 요소 초기화
$.fn.clearForm = function() {
	var form = $(this);
	
	$.each(form.find("input, textarea, select, span, div"), function(index, el) {
		var elementId = $(el).attr('id');
		var elementType = $(el).attr('type');
		if (elementType == 'checkbox' || elementType == 'radio') {
			$(el).prop('checked', false);
		} else if (el.tagName == 'SPAN' /* || el.tagName == 'DIV' */) {
			$(el).html("");
		} else {
			$(el).val("");	 
		}
	});
}

// 데이터를 form 요소에 세팅(table 태그)
$.fn.setDataToForm = function(data) {
	if (data == null) {
		return;
	}
	
	var form = $(this);
	
	$.each(form.find("input, textarea, select, span, div"), function(index, el) {
		var elementId = $(el).attr('id');
		var elementType = $(el).attr('type');
		var value = data[elementId];
		if (value == null) value = "";
		if (value != null) {
			if (elementType == 'checkbox' || elementType == 'radio') {
				//if (value == true || value.toUpperCase() == 'Y' || value.toUpperCase() == 'ON' || value.toUpperCase() == 'CHECKED') {
				if (data[el.name] && data[el.name].indexOf(elementId.replace(el.name, "")) > -1) {
					$(el).prop('checked', true);
				} else {
					$(el).prop('checked', false);
				}
				 
			} else if (el.tagName == 'SPAN' /* || el.tagName == 'DIV' */ ) {
				$(el).html(value);
			} else {
				$(el).val(value);	 
			}
		}
	});
}

// 데이터를 form 요소에 세팅(부트스트랩 입력폽)
$.fn.setDataToFormModal = function(data) {

	if (data == null) {
		return;
	}
	
	var form = $(this);
	
	 $.each(form.find("input, textarea, select, span, div"), function(index, el) {
		 var elementId = $(el).attr('id');
		 var elementType = $(el).attr('type');
		 var value = data[elementId];
		 if (value == null) value = "";
		 if (value != null) {
			 if (elementType == 'checkbox' || elementType == 'radio') {
				 if (value == true || value.toUpperCase() == 'Y' || value.toUpperCase() == 'ON' || value.toUpperCase() == 'CHECKED') {
					 $(el).prop('checked', true);
				 } else {
					 $(el).prop('checked', false);
				 }
				 
//			 } else if (el.tagName == 'SPAN' || el.tagName == 'DIV') {
//				 $(el).html(value);
			 } else {
				 $(el).val(value);	 
			 }
		 }
	 });
}

/** jQuery 커스텀 함수 종료 */

//==================================================
// json 객체에서 값 찾기
//==================================================
/*
function findDataJSON(item, target, todo) {
	if (item != null) {
	    let array = Object.keys(item); //키값을 가져옴
	    if (array != null) {
	    	for (let i of array) {
	    		if (i === target) {
	    			// 키값이 찾고자 하는 키랑 일치하면
	    			todo(i, item[i], item); //콜백 : 키, 값, 객체
	    		} else if (item[i].constructor === Object) {
	    			//객체면 다시 순회
	    			findDataJSON(item[i], target, todo);
	    		} else if (item[i].constructor === Array) {
	    			//배열이면 배열에서 순회
	    			let miniArray = item[i];
	    			for (let f in miniArray) {
	    				findDataJSON(miniArray[f], target, todo);
	    			}
	    		}
	    	}
	    }
	}
}
*/

//==================================================
// Select, Select2 관련 함수
//==================================================
function PopulateSelect(select, dataSource, addBlank) {
	var index, len, newOption;
    if (addBlank) { select.appendChild(new Option('', '')); }
    $.each(dataSource, function (index, value) {
    	newOption = new Option(value.name, value.code);
        select.appendChild(newOption);
	});
};
 
function SelectEditor(args) {
    var $input;
    var defaultValue;
    var scope = this;
    var calendarOpen = false;
    this.keyCaptureList = [ Slick.keyCode.UP, Slick.keyCode.DOWN, Slick.keyCode.ENTER ];
    this.init = function () {
        $input = $("<select style='width: 100%;'></select>");
        //$input.width(args.container.clientWidth);
        PopulateSelect($input[0], args.column.dataSource, true);
        $input.appendTo(args.container);
        $input.focus().select();

        $input.select2({
            placeholder: '선택',
			allowClear: false,
			minimumResultsForSearch: Infinity,
        });
    };
    this.destroy = function () {
        $input.select2('close');
        $input.select2('destroy');
        $input.remove();
    };
    this.show = function () {
    };
    this.hide = function () {
    };
    this.position = function (position) {
    };
    this.focus = function () {
        $input.select2('input_focus');
    };
    this.loadValue = function (item) {
        defaultValue = item[args.column.field];
        $input.val(defaultValue);
        $input[0].defaultValue = defaultValue;
        $input.trigger("change.select2");
    };
    this.serializeValue = function () {
        return $input.val();
    };
    this.applyValue = function (item, state) {
        item[args.column.field] = state;
    };
    this.isValueChanged = function () {
        return (!($input.val() == "" && defaultValue == null)) && ($input.val() != defaultValue);
    };
    this.validate = function () {
        return {
            valid: true,
            msg: null
        };
    };
    this.init();
}

function SelectFormatter(row, cell, value, columnDef, dataContext) {
	// value에 해당하는 name 찾기
	var obj;
	obj = columnDef.dataSource.filter(function(e) {
			return e.code == value;
		  });
	try {
		return obj[0].name;
	} catch(e) {
		return "";
	}
}

function Select2Editor(args) {
    var $input;
    var defaultValue;
    var scope = this;
    var calendarOpen = false;
    this.keyCaptureList = [ Slick.keyCode.UP, Slick.keyCode.DOWN, Slick.keyCode.ENTER ];
    this.init = function () {
        $input = $("<select style='width: 100%;'></select>");
        //$input.width(args.container.clientWidth);
        PopulateSelect($input[0], args.column.dataSource, true);
        $input.appendTo(args.container);
        $input.focus().select();

        $input.select2({
            placeholder: '선택',
			allowClear: false,
			//minimumResultsForSearch: Infinity,
        });
    };
    this.destroy = function () {
        $input.select2('close');
        $input.select2('destroy');
        $input.remove();
    };
    this.show = function () {
    };
    this.hide = function () {
    };
    this.position = function (position) {
    };
    this.focus = function () {
        $input.select2('input_focus');
    };
    this.loadValue = function (item) {
        defaultValue = item[args.column.field];
        $input.val(defaultValue);
        $input[0].defaultValue = defaultValue;
        $input.trigger("change.select2");
    };
    this.serializeValue = function () {
        return $input.val();
    };
    this.applyValue = function (item, state) {
        item[args.column.field] = state;
    };
    this.isValueChanged = function () {
        return (!($input.val() == "" && defaultValue == null)) && ($input.val() != defaultValue);
    };
    this.validate = function () {
        return {
            valid: true,
            msg: null
        };
    };
    this.init();
}

function Select2Formatter(row, cell, value, columnDef, dataContext) {
	// value에 해당하는 name 찾기
	var obj;
	obj = columnDef.dataSource.filter(function(e) {
			return e.code == value;
		  });
	try {
		return obj[0].name;
	} catch(e) {
		return "";
	}
}

//==================================================
// 정렬방향 판단 함수
//==================================================
var sortCol = "";
function comparer(a, b) {
	var x = a[sortCol], y = b[sortCol];
	return (x == y ? 0 : (x > y ? 1 : -1));
}

//==================================================
// 엑셀저장
//==================================================
function exportExcelForGrid(fileName, columns, datas, menuInfo){
	// 엑셀 내려받기 용도 저장 모달 열기
	openModalPopup("excelPurposeModal");
	
	$("#excelPurposeModal").find(".confirm").off("click").on("click", function() {
		if (!excelPurposeModal.setReturnItem()) return;
		
		var data = menuInfo;
		data.purpose = excelPurposeModal.returnItem.purpose;
		data.fileName = JSON.parse(JSON.stringify(fileName));
		data.columns = JSON.parse(JSON.stringify(columns));
		data.datas = JSON.parse(JSON.stringify(datas));
		var ajaxOption = {
			url : contextRoot + "/common/saveExcelPurpose.do",
			data : data,
			success : exportExcelForGridCallback
		};
		ajaxRequest(ajaxOption);

		// 모달 닫기
		closeModalPopup("excelPurposeModal");
	});
}

function exportExcelForGridCallback(responseData) {
	if (responseData.resultCode != "0") {
		warningModal.show("확인", "사용용도 저장에 실패하였습니다. 다시 시도해 주십시오.");
		return;
	}
	
	var fileName = responseData.paramData.fileName;
	var columns = responseData.paramData.columns;
	var datas = responseData.paramData.datas;
	var excelOptions = {
		headerStyle: {
		    font: {
		        bold: true,  //enable bold
		        font: 12, // font size
		        color: '00ffffff' //font color --Note: Add 00 before the color code
		    },
		    fill: {   //fill background
		        type: 'pattern', 
		        patternType: 'solid',
		        fgColor: '00428BCA' //background color --Note: Add 00 before the color code
		    }
		},
		cellStyle: {
		    font: {
		        bold: false,  //enable bold
		        font: 12, // font size
		        color: '00000000' //font color --Note: Add 00 before the color code
		    },
		    fill: {   //fill background
		        type: 'pattern',
		        patternType: 'solid',
		        fgColor: '00ffffff' //background color --Note: Add 00 before the color code
		    }
		},
	};	

	var excelData = [];
	for(var i = 0 ; i < datas.length ; i++){
		var data = datas[i];
		var str = "{";
		
		for(var j = 0 ; j < columns.length ; j++){
			if(j != 0) str += ",";
			
			var column = columns[j];
			
			var columnGroup = column.columnGroup;
			if(columnGroup == undefined) columnGroup = "";
			else columnGroup = "(" + columnGroup.replace(/(<([^>]+)>)/ig,"").replace("⊠", "") + ")";
			
			var columnName = column.name;
			// 체크박스 행 선택기 컬럼은 name이 없으므로 '선택' 할당
			if (typeof columnName != "string") columnName = "선택";
			columnName = columnName.replace(/(<([^>]+)>)/ig,"")
			
			var value = eval("data['" + column.field + "']");
			if(value == undefined) value = "";
			
			// 컬럼에 dataSource 속성 있으면 해당 dataSource의 Text 가져오기
			if (column.dataSource) {
				for (let i=0; i < column.dataSource.length; i++) {
					if (column.dataSource[i].code == value) {
						value = column.dataSource[i].name;
						break;
					}
				}
			}
			
			if(typeof(value) == "string"){
				if(value.indexOf("\"") > 0) value = value.replace(/"/g, "\\\"");
				str += "\"" + columnGroup + columnName + "\":\"" + value.replace(/\r/g, '').replace(/\n/g, '') + "\"";
			}else{
				str += "\"" + columnGroup + columnName + "\":" + value + "";
			}
		}
		str += "}";
		
		excelData[i] = JSON.parse(str);
	}
	
	$('body').exportToExcel(fileName + ".xlsx", fileName, excelData, excelOptions, function (response) {
     	var link = document.createElement('a');
		link.setAttribute('href', response);
		link.setAttribute('download', fileName + '.xlsx');
		link.click();
	});
}

//==================================================
// 트리구조 데이터의 상위노드 idx 찾기
//==================================================
function parentIdx(arrays, col, text) {
	for (var i = 0; i < arrays.length; i++) {
		if (arrays[i][col] == text) {
			return i;
		}
	}
}

//==================================================
// 두 날짜사이 일수 구하기
//==================================================
function getDaysDifference(date1, date2) {
	var startDate = new Date(date1);
	var endDate = new Date(date2);
	var diffTime = endDate.getTime() - startDate.getTime();
	var diffDays = diffTime / (1000 * 60 * 60 * 24);
	
	return diffDays;
}

//==================================================
// form validation
//==================================================
function formValid(form) {
	let ban_word_list = [];
	if(form.classList.contains("daenamusup")){
		
		var titleContents = document.querySelector('#naeyongVarchar').value;
		var titleJemok = document.querySelector('#jemok').value;
		var word_list=new Array("18년","18놈","18새끼","ㄱㅐㅅㅐㄲl","ㄱㅐㅈㅏ","가슴만져","가슴빨아","가슴빨어","가슴조물락","가슴주물럭","가슴쪼물딱","가슴쪼물락","가슴핧아","가슴핧어","강간","개가튼년","개가튼뇬","개같은년","개걸레","개고치","개너미","개넘","개년","개놈","개늠","개똥","개떵","개떡","개라슥","개보지","개부달","개부랄","개불랄","개붕알","개새","개세","개쓰래기","개쓰레기","개씁년","개씁블","개씁자지","개씨발","개씨블","개자식","개자지","개잡년","개젓가튼넘","개좆","개지랄","개후라년","개후라들놈","개후라새끼","걔잡년","거시기","걸래년","걸레같은년","걸레년","걸레핀년","게부럴","게세끼","게이","게새끼","게늠","게자식","게지랄놈","고환","귀두","깨쌔끼","난자마셔","난자먹어","난자핧아","내꺼빨아","내꺼핧아","내버지","내자지","내잠지","내조지","너거애비","노옴","누나강간","니기미","니뿡","니뽕","니씨브랄","니아범","니아비","니애미","니애뷔","니애비","니할애비","닝기미","닌기미","니미","닳은년","덜은새끼","돈새끼","돌으년","돌은넘","돌은새끼","동생강간","동성애자","딸딸이","똥구녁","똥꾸뇽","똥구뇽","똥","띠발뇬","띠팔","띠펄","띠풀","띠벌","띠벨","띠빌","마스터","막간년","막대쑤셔줘","막대핧아줘","맛간년","맛없는년","맛이간년","멜리스","미친구녕","미친구멍","미친넘","미친년","미친놈","미친눔","미친새끼","미친쇄리","미친쇠리","미친쉐이","미친씨부랄","미튄","미티넘","미틴","미틴넘","미틴년","미틴놈","미틴것","백보지","버따리자지","버지구녕","버지구멍","버지냄새","버지따먹기","버지뚫어","버지뜨더","버지물마셔","버지벌려","버지벌료","버지빨아","버지빨어","버지썰어","버지쑤셔","버지털","버지핧아","버짓물","버짓물마셔","벌창같은년","벵신","병닥","병딱","병신","보쥐","보지","보지핧어","보짓물","보짓물마셔","봉알","부랄","불알","붕알","붜지","뷩딱","븅쉰","븅신","빙띤","빙신","빠가십새","빠가씹새","빠구리","빠굴이","뻑큐","뽕알","뽀지","뼝신","사까시","상년","새꺄","새뀌","새끼","색갸","색끼","색스","색키","샤발","서버","써글","써글년","성교","성폭행","세꺄","세끼","섹스","섹스하자","섹스해","섹쓰","섹히","수셔","쑤셔","쉐끼","쉑갸","쉑쓰","쉬발","쉬방","쉬밸년","쉬벌","쉬불","쉬붕","쉬빨","쉬이발","쉬이방","쉬이벌","쉬이불","쉬이붕","쉬이빨","쉬이팔","쉬이펄","쉬이풀","쉬팔","쉬펄","쉬풀","쉽쌔","시댕이","시발","시발년","시발놈","시발새끼","시방새","시밸","시벌","시불","시붕","시이발","시이벌","시이불","시이붕","시이팔","시이펄","시이풀","시팍새끼","시팔","시팔넘","시팔년","시팔놈","시팔새끼","시펄","실프","십8","십때끼","십떼끼","십버지","십부랄","십부럴","십새","십세이","십셰리","십쉐","십자석","십자슥","십지랄","십창녀","십창","십탱","십탱구리","십탱굴이","십팔새끼","ㅆㅂ","ㅆㅂㄹㅁ","ㅆㅂㄻ","ㅆㅣ","쌍넘","쌍년","쌍놈","쌍눔","쌍보지","쌔끼","쌔리","쌕스","쌕쓰","썅년","썅놈","썅뇬","썅늠","쓉새","쓰바새끼","쓰브랄쉽세","씌발","씌팔","씨가랭넘","씨가랭년","씨가랭놈","씨발","씨발년","씨발롬","씨발병신","씨방새","씨방세","씨밸","씨뱅가리","씨벌","씨벌년","씨벌쉐이","씨부랄","씨부럴","씨불","씨불알","씨붕","씨브럴","씨블","씨블년","씨븡새끼","씨빨","씨이발","씨이벌","씨이불","씨이붕","씨이팔","씨파넘","씨팍새끼","씨팍세끼","씨팔","씨펄","씨퐁넘","씨퐁뇬","씨퐁보지","씨퐁자지","씹년","씹물","씹미랄","씹버지","씹보지","씹부랄","씹브랄","씹빵구","씹뽀지","씹새","씹새끼","씹세","씹쌔끼","씹자석","씹자슥","씹자지","씹지랄","씹창","씹창녀","씹탱","씹탱굴이","씹탱이","씹팔","아가리","애무","애미","애미랄","애미보지","애미씨뱅","애미자지","애미잡년","애미좃물","애비","애자","양아치","어미강간","어미따먹자","어미쑤시자","영자","엄창","에미","에비","엔플레버","엠플레버","염병","염병할","염뵹","엿먹어라","오랄","오르가즘","왕버지","왕자지","왕잠지","왕털버지","왕털보지","왕털자지","왕털잠지","우미쑤셔","운디네","운영자","유두","유두빨어","유두핧어","유방","유방만져","유방빨아","유방주물럭","유방쪼물딱","유방쪼물럭","유방핧아","유방핧어","육갑","이그니스","이년","이프리트","자기핧아","자지","자지구녕","자지구멍","자지꽂아","자지넣자","자지뜨더","자지뜯어","자지박어","자지빨아","자지빨아줘","자지빨어","자지쑤셔","자지쓰레기","자지정개","자지짤라","자지털","자지핧아","자지핧아줘","자지핧어","작은보지","잠지","잠지뚫어","잠지물마셔","잠지털","잠짓물마셔","잡년","잡놈","저년","점물","젓가튼","젓가튼쉐이","젓같내","젓같은","젓까","젓나","젓냄새","젓대가리","젓떠","젓마무리","젓만이","젓물","젓물냄새","젓밥","정액마셔","정액먹어","정액발사","정액짜","정액핧아","정자마셔","정자먹어","정자핧아","젖같은","젖까","젖밥","젖탱이","조개넓은년","조개따조","조개마셔줘","조개벌려조","조개속물","조개쑤셔줘","조개핧아줘","조까","조또","족같내","족까","족까내","존나","존나게","존니","졸라","좀마니","좀물","좀쓰레기","좁빠라라","좃가튼뇬","좃간년","좃까","좃까리","좃깟네","좃냄새","좃넘","좃대가리","좃도","좃또","좃만아","좃만이","좃만한것","좃만한쉐이","좃물","좃물냄새","좃보지","좃부랄","좃빠구리","좃빠네","좃빠라라","좃털","좆같은놈","좆같은새끼","좆까","좆까라","좆나","좆년","좆도","좆만아","좆만한년","좆만한놈","좆만한새끼","좆먹어","좆물","좆밥","좆빨아","좆새끼","좆털","좋만한것","주글년","주길년","쥐랄","지랄","지랼","지럴","지뢀","쪼까튼","쪼다","쪼다새끼","찌랄","찌질이","창남","창녀","창녀버지","창년","처먹고","처먹을","쳐먹고","쳐쑤셔박어","촌씨브라리","촌씨브랑이","촌씨브랭이","크리토리스","큰보지","클리토리스","트랜스젠더","페니스","항문수셔","항문쑤셔","허덥","허버리년","허벌년","허벌보지","허벌자식","허벌자지","허접","허젚","허졉","허좁","헐렁보지","혀로보지핧기","호냥년","호로","호로새끼","호로자슥","호로자식","호로짜식","호루자슥","호모","호졉","호좁","후라덜넘","후장","후장꽂아","후장뚫어","흐접","흐젚","흐졉","bitch","fuck","fuckyou","nflavor","penis","pennis","pussy","sex");
		
		for(var i = 0;i < word_list.length;i++){ 
			if(titleContents.indexOf(word_list[i]) > -1 || titleJemok.indexOf(word_list[i]) > -1) {
				if(ban_word_list.indexOf('"' + word_list[i] + '"') < 0){
					ban_word_list.push('"' + word_list[i] + '"');
				}
			}
		}
	}
	
  if (form.classList.contains("form-valid")) {
    let errors = validate(form, constraints, {fullMessages: false});
    showErrors(form, errors || {});
    if (errors) { //성공이면 undefined
      //submitBtn.disabled = false;
      if (form.querySelectorAll(".form-control.is-invalid").length > 0) {
        form.querySelector(".form-control.is-invalid").focus(); // jquery validation은 :invalid 적용안되는 경우 있어서 클래스로 변경 (by h.kang, 2020.11.16)
      }

      if (form.querySelectorAll(".form-check-input.is-invalid").length > 0) {
        form.querySelector(".form-check-input.is-invalid").focus(); // jquery validation은 :invalid 적용안되는 경우 있어서 클래스로 변경 (by h.kang, 2020.11.16)
      }
      return false;
    }
  } else {
    // bootstrap validation 사용
    form.classList.add("was-validated");
    if (form.checkValidity() === false) {
      if (form.querySelectorAll(".form-control.is-invalid").length > 0) {
        form.querySelector(".form-control.is-invalid").focus();
      }

      if (form.querySelectorAll(".form-check-input.is-invalid").length > 0) {
        form.querySelector(".form-check-input.is-invalid").focus();
      }
      return false;
    }
  }
	if(ban_word_list.length > 0){
		alert("입력하신 제목과 내용에 금칙어를 포함하고 있습니다.");
		return false;
	}else {
		return true;
	}
}

// Updates the inputs with the validation errors
function showErrors(form, errors) {
  // We loop through all the inputs and show the errors for that input
  form.querySelectorAll("input[name], select[name], textarea[name]").forEach((input) => {
    // Since the errors can be null if no errors were found we need to handle
    // that
    if(input.offsetWidth > 0 && input.offsetHeight > 0) {

      showErrorsForInput(input, errors && errors[input.name]);
    }
  });
}

// Shows the errors for a specific input
function showErrorsForInput(input, errors) {
  let formGroup = input.closest('.row, .form-group');

  if(formGroup) {
    // This is the root of the input
    // Find where the error messages will be insert into
    let messages = formGroup.querySelector(".invalid-feedback");
    // First we remove any old messages and resets the classes
    resetInput(input, messages);
    // If we have errors
    if (errors) {
      // we first mark the group has having errors
      input.classList.add("is-invalid");
      if(input.parentNode !== messages.parentNode) {
        messages.classList.add('d-block');
      }
      // then we append all the errors
      errors.forEach((error) => {
        addError(messages, error);
      });
    } else {
      // otherwise we simply mark it as success
      input.classList.add("is-valid");
    }
  }
}

function resetInput(input, messages) {
  // Remove the success and error classes
  input.classList.remove("is-invalid");
  input.classList.remove("is-valid");
  if(messages)messages.classList.remove('d-block');
}

// Adds the specified error with the following markup
// <p class="help-block error">[message]</p>
function addError(messages, error) {
  messages.innerHTML = error;
}

//연도, 과정구분, 훈련과정 공통요소에 대한 변화 감지
//item03 훈련과정 코드

function subScribeEvent(pageId,item03){	
	if(item03 == '210'){
		$(pageId).find("#s_year").trigger('change');
		$(pageId).find("#s_gwajeongGb").trigger('change');
		$(pageId).find("#s_hunryeonChasu").trigger('change');
		$(pageId).find("#s_gunyeokGb").trigger('change');
		$(pageId).find("#s_hakgundanCd").trigger('change');
	}else{
		$(pageId).find("#s_year").trigger('change');
		$(pageId).find("#s_gwajeongGb").trigger('change');
		$(pageId).find("#s_hunryeonChasu").trigger('change');
		$(pageId).find("#s_psDaedae").trigger('change');
		$(pageId).find("#s_psJungdae").trigger('change');
		$(pageId).find("#s_psSodae").trigger('change');
	}
}

function setOnchangeListner(pageId){	
	// 연도 변경 이벤트
	function changeYear(){
		$(pageId).find("#s_year").on("change", function(e) {
			loadTraining();
		});
	}
	
	//대대불러오기
	function loadDaedae(){
		$(pageId).find('#s_psDaedae').empty()
		$(pageId).find('#s_psJungdae').empty()
		$(pageId).find('#s_psSodae').empty()
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psDaedae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psDaedae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb : '01',
			defaultValue:'',
			s_year 	   : $(pageId).find("#s_year").val(),
			s_gwajeongGb  : $(pageId).find("#s_gwajeongGb").val(),
			s_chasu       : $(pageId).find("#s_hunryeonChasu").val()
		});
		loadJungdae();
	}

	//중대 셀렉터 불러오기
	function loadJungdae(){
		// const param = {
		// 	labelField:'daedaeNm',
		// 	valueField:'daedaeCd',
		// 	defaultValue:'',
		// 	daedae_gb: '02',
		// 	s_year: $(pageId).find("#s_year").val(),
		// 	s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
		// 	s_chasu: $(pageId).find("#s_hunryeonChasu").val(),
		// 	s_psDaedae: $(pageId).find("#s_psDaedae").val()
		// }
		// console.log("jungdae param:",param);
		$(pageId).find('#s_psJungdae').empty()
		$(pageId).find('#s_psSodae').empty()
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psJungdae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psJungdae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			defaultValue:'',
			daedae_gb: '02',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psDaedae: $(pageId).find("#s_psDaedae").val()
		});
		loadSodae();
	}
	//소대 셀렉터 불러오기
	function loadSodae(){
		const param = {
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb: '03',
			defaultValue:'',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psJungdae: $(pageId).find("#s_psJungdae").val()
		}
		console.log("sodae param:",param);
		$(pageId).find('#s_psSodae').empty()
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psSodae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psSodae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb: '03',
			defaultValue:'',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psJungdae: $(pageId).find("#s_psJungdae").val()
		});
		loadBundae();
	}
	//분대 셀렉터 불러오기
	function loadBundae(){
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psBundae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psBundae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb: '04',
			defaultValue:'',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psSodae: $(pageId).find("#s_psSodae").val()
		});
	}

	function loadGunyeokGb(){
		$(pageId).find('#s_gwonyeokGb').empty();
		$(pageId).find('#s_gwonyeokGb').append("<option value=''>전체</option>");
		$(pageId).find('#s_gwonyeokGb').setCommonCodeList({
			daeCd  	 : 'RA010',
			valueField  : 'code',
			labelField  : 'name',
			defaultValue: '',
		});
	}

	function loadHakgundanCd(){
		$(pageId).find('#s_hakgundanCd').empty();
		$(pageId).find('#s_hakgundanCd').append("<option value=''>전체</option>");
		$(pageId).find('#s_hakgundanCd').sethakgunCodeList({
			url: contextRoot + "/common/selectRntcList.do",  
			gubun		 : 'HAKGUNDAN',
			gwonyeok_gb : $(pageId).find('#s_gwonyeokGb').val(),
			valueField  : 'hakgundanCd',
			labelField  : 'hakgundanNm',
			defaultValue: '',
		});		
	}

	function loadBunriHakgundanCd(){
		$(pageId).find('#s_bunriHakgundanCd').empty();
		$(pageId).find('#s_bunriHakgundanCd').append("<option value=''>전체</option>");
		$(pageId).find('#s_bunriHakgundanCd').sethakgunCodeList({
			url: contextRoot + "/common/selectRntcSubList.do",
			gubun		 : 'BUNRI',
			hakgundan_cd : $(pageId).find('#s_hakgundanCd').val(),
			gwonyeok_gb : $(pageId).find('#s_gwonyeokGb').val(),
			valueField  : 'hakgundanCdSub',
			labelField  : 'hakgundanNmSub',
			defaultValue: ''
		});
	}
	
    // 훈련명
    function loadTraining(){
		const param = {
			s_year: $(pageId).find("#s_year").val(),
            s_gwajeongGb  :  $(pageId).find("#s_gwajeongGb").val(),
		}

		var ajaxOption = {
			url : contextRoot + "/assessment/assessment/grade/registerTraining/selectTrainingSubjectList.do",
			data : param,
			success : function(responseData) {
				$(pageId).find('#s_hunryeonChasu').empty();
				$(pageId).find('#s_hunryeonChasu').append("<option value=''>전체</option>");
				$(pageId).find('#s_hunryeonChasu').setCommonCodeList({
					url: contextRoot + "/assessment/assessment/grade/registerTraining/selectTrainingSubjectList.do",
					valueField: 'chasu',
					labelField: 'hunryeonNm',
					s_year: $(pageId).find("#s_year").val(),
					s_gwajeongGb  :  $(pageId).find("#s_gwajeongGb").val(),
				});
				if(pageId == '#assessmentRegisterOncampus'){
					loadGunyeokGb();
				}else{
					loadDaedae();
				}
				$(pageId).find("#s_submitYn").prop('selectedIndex', 2);
			},
			error : function(error) {
				console.log("training error:",error);
			}
		};
		ajaxRequest(ajaxOption);
    }

    // ... 다른 load 함수들 정의 ...

    // 과정구분 셀렉트박스 설정
	function loadGwajeongGb(){
		$(pageId).find('#s_gwajeongGb').setCommonCodeList({
			daeCd: 'DC010',
			item02: "Y",
			sayongYn: "Y",
			item03: $(pageId).find("#s_gwajeongGb").val(),
			callbackFunc: function() {
				loadTraining(); // 함수를 직접 호출
			}
		});
	}


	changeYear()
	loadGwajeongGb()

	if(pageId == '#assessmentRegisterOncampus'){
		$(pageId).find("#s_gwonyeokGb").on("change", function(e) {
			loadHakgundanCd();
		});
		$(pageId).find("#s_hakgundanCd").on("change", function(e) {
			loadBunriHakgundanCd();
		});

		$(pageId).find("#s_submitYn").prop('selectedIndex', 2);

	}else{
		$(pageId).find("#s_psDaedae").on("change", function(e) {
			loadJungdae();
		});

		$(pageId).find("#s_psJungdae").on("change", function(e) {
			loadSodae();
		});

		$(pageId).find("#s_psSodae").on("change", function(e) {
			loadBundae();
		});

		$(pageId).find("#s_submitYn").prop('selectedIndex', 2);
	}	
}

function userSelectClickEvent(pageId){
	openModalPopup('searchUserModal');
	$("#searchUserModal").find(".confirm").on("click", function(e) {
		if (searchUserModal.setReturnItem()) {
			var returnItem = searchUserModal.returnItem;
			
			// 사용자 ID와 이름 설정
			$(pageId).find("#s_userId").val(returnItem.userId);
			$(pageId).find("#s_userNm").val(returnItem.userNm);
			closeModalPopup('searchUserModal');
		}
	});
}

function subjectSelectClickEvent(pageId){
	openModalPopup('searchSubjectModal');
	$("#searchSubjectModal").find(".confirm").on("click", function(e) {
		if (searchSubjectModal.setReturnItem()) {
			var returnItem = searchSubjectModal.returnItem;
			
			// 과목 코드와 과목명 설정
			$(pageId).find("#s_gwamokCd").val(returnItem.gwamokCd);
			$(pageId).find("#s_gwamokNm").val(returnItem.gwamokNm);
			closeModalPopup('searchSubjectModal');
		}
	});
}

function showInputForm(pageId, inputMethod) {
	hideInputForm(pageId);

	let targetId = null;
	if (inputMethod == "01") targetId = "#scoreForm";
	else if (inputMethod == "02") targetId = "#gradeForm";
	else if (inputMethod == "03") targetId = "#standardForm";

	if (targetId) {
		$(pageId).find(targetId).css("display", "").css("visibility", "visible").find("*").each(function () {
			const originalDisplay = $(this).data("original-display");
			$(this).css("display", originalDisplay || "");
		});
	}
}

function hideInputForm(pageId) {
	$(pageId).find("#scoreForm, #gradeForm, #standardForm").each(function () {
		// 자식 요소들의 원래 display 값을 저장
		$(this).find("*").each(function () {
			const currentDisplay = $(this).css("display");
			if (currentDisplay !== "none") {
				$(this).data("original-display", currentDisplay);
			}
			$(this).css("display", "none");
		});
		$(this).css("visibility", "hidden");
	});
}

//세부과제 목록 BOX 그리기
function selectFormDataCallback(pageId,item) {
	// 기존 텍스트 설정
	$(pageId).find("#pyeonggaNaeyong").text(item.pyeonggaNaeyong);
	// console.log("item.inputMethod:",item.inputMethod);
	$(pageId).find("#panjeongMethod").text(item.inputMethod == "01" ? "절대평가" : item.inputMethod == "02" ? "상대평가" : item.inputMethod);
	$(pageId).find("#baejeom").text(item.baejeom);
	$(pageId).find("#pyeonggaGbNm").prop("checked", item.pyeonggaGbNm === 'Y');
	$(pageId).find("#pyeonggaGb").text(item.pyeonggaGbNm === 'Y' ? '사용' : '미사용');
	$(pageId).find("#gamjeomScore").text(item.gamjeomJeomsu ? item.gamjeomJeomsu + "점" : '');
	$(pageId).find("#inputMethodNm").text(item.inputMethodNm);
	$(pageId).find("#gamjeomUse").prop("checked", item.gamjeomUse === 'Y');
	$(pageId).find("#gamjeomUseNm").text(item.gamjeomUse === 'Y' ? '사용' : '미사용');


	// 모든 체크박스 초기화
	const checkboxes = $(pageId).find(".form-check-input");
	checkboxes.prop('checked', false);

	// gwajeTeukseong 값에 따라 해당 체크박스 체크
	if (item.gwajeTeukseong) {
		const checkboxMap = {
			'01': 0, // L&T
			'02': 1, // 행동화
			'03': 2, // 토의
			'04': 3, // 과제물
			'05': 4  // 요약
		};

		const index = checkboxMap[item.gwajeTeukseong];
		if (index !== undefined) {
			checkboxes.eq(index).prop('checked', true);
		}
	}
	showInputForm(pageId,item.panjeongMethod)
}
//==================================================
// 전역변수
//==================================================
var menuInfo;
var passwordRegex = /^(?=.*[a-zA-Z])(?=.*[!@#$%^*+=-])(?=.*[0-9]).{8,16}$/;
var constraints = [];
var headerHeight = 30;

//==================================================
// 입력폼 포맷 설정
//==================================================
// 숫자 입력 관련 모음. 필요한 경우 $(document).ready() 에 사용하면 됨.
// 스크립트에 의해 동적으로 그려지는 input 에는 미리 선언된 이벤트가 자동으로 바인딩 되지 않으므로
// 화면에서 동적 렌더링 이후 마다 매번 다시 호출해줘야 함
function setInputFormat() {
    // 숫자만 입력
	$(".only-num").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/\D/g, "");
	  	e.target.value = val;
	});

    // 숫자와 소수점만 입력
	$(".num-dot").off("input").on("input", function(e) {
		var val = e.target.value;
		// 이미 소수점 입력되었는지 확인
		if (val.match(/\./g)?.length > 1) {
		  	// 마지막 입력된 소수점 제외
		  	val = val.substring(0, val.length - 1);
		} else {
		  	// 사용자 입력값은 모두숫자와 소수점만 받는다.(나머지는 ""처리)
		  	val = val.replace(/[^0-9.]/g, "");
		}
	  	e.target.value = val;
	});
	
	// 영문만 입력
	$(".only-eng").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 영문만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^a-z]/gi, "");
	  	e.target.value = val;
	});

	// 영문 대문자, 숫자만 입력
	$(".only-engnumUpper").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 영문 대문자, 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^a-z0-9]/gi, "");
	  	e.target.value = val.toUpperCase();
	});

	// 한글만 입력
	$(".only-kor").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 한글만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[a-z0-9]|[ \[\]{}()<>?|`~!@#$%^&*-_+=,.;:\"'\\]/g, "");
	  	e.target.value = val;
	});
	
	// 한글, 숫자만 입력
	$(".kornum").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 한글, 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^ㄱ-ㅎ가-힣0-9]/gi, "");
	  	e.target.value = val;
	});
	
	// 영문, 숫자만 입력
	$(".engnum").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 영문, 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/[^a-z0-9]/gi, "");
	  	e.target.value = val;
	});


    // 금액 처럼 콤마를 써야하는 input 에 클릭하면
	// 콤마를 지우고 커서를 '맨 오른쪽'으로 이동시킨다.
	$('.num-comma').click(function() {

        var val = $(this).val().replaceAll(',', '');

        val = Number(val) == 0 ? '' : val;

        $(this).val( val );

        var len = $(this).val().length;

        $(this)[0].setSelectionRange(len, len);
    });

	// 탭 키를 눌러 포커스되도록 한 경우에도
	// 콤마를 지우고 커서를 '맨 오른쪽'으로 이동시킨다.
    $('.num-comma').focus(function() {

        var val = $(this).val().replaceAll(',', '');

        val = Number(val) == 0 ? '' : val;

        $(this).val( val );

        var len = $(this).val().length;

        $(this)[0].setSelectionRange(len, len);
    });

    // blur 되면 천 단위로 콤마를 다시 찍어준다.
    $('.num-comma').blur(function() {
        var str = $(this).val();
        str = str.replace(/[^-+\.\d]/g, '');
        str = Number(str) + '';

        var regExp = /^([-+]?\d+)(\d{3})(\.\d+)?/;

        while (regExp.test(str)) {
            str = str.replace(regExp, '$1' + ',' + '$2' + '$3');
        }

        $(this).val( str );
    });

    // 전화번호 입력 시 숫자와 하이픈만 입력되도록 한다.
    $('.tel-num').keyup(function() {
        //$(this).val($(this).val().replace(/[^0-9-]/gi, ''));
        $(this).val($(this).val().replace(/[^0-9]/gi, ''));
    });

    // 포커스 되면 하이픈을 지운다.
    //$('.tel-num').focus(function() {
    //    $(this).val( $(this).val().replaceAll('-', '') );
    //});

    // 하이픈을 입력하지 않아도, 하이픈을 아무렇게 입력해도
    // 전화번호 포맷에 맞게 다시 만들어준다.
    $('.tel-num').blur(function() {

        var str = $(this).val().toString().replaceAll('-', '');

        if ( str.length ==  9 ) {
        	$(this).val( str.substring(0,  2) + '-' + str.substring(2,  5) + '-' + str.substring(5,  9) );
        	
        } else if ( str.length == 10 ) {
        	if ( str.substring(0, 2) == '02' ) {
        		$(this).val( str.substring(0,  2) + '-' + str.substring(2,  6) + '-' + str.substring(6, 10) );
        	} else {
        		$(this).val( str.substring(0,  3) + '-' + str.substring(3,  6) + '-' + str.substring(6, 10) );
        	}
        	
        } else if ( str.length == 11 ) {
        	$(this).val( str.substring(0,  3) + '-' + str.substring(3,  7) + '-' + str.substring(7, 11) );
        }
    });

	// 날짜입력 제어
	$(".date-num").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/\D/g, "").substring(0, 8);
	  	var length = val.length;
	  
	  	// 출력할 결과 변수
	  	var result = '';
	  
	  	// 5개일때 - 20221 : 바로 출력
	  	if(length < 6) result = val;
	  	// 6~7일 때 - 202210 : 2022-101으로 출력
	  	else if(length < 8){
	  		result += val.substring(0,4);
	    	result += "-";
	    	result += val.substring(4);
	  	// 8개 일 때 - 2022-1010 : 2022-10-10으로 출력
	  	} else{
	  		result += val.substring(0,4);
	    	result += "-";
	    	result += val.substring(4,6);
	    	result += "-";
	    	result += val.substring(6);
	  	}
	  	e.target.value = result;
	});

	// 시간입력 제어
	$(".time-num").off("input").on("input", function(e) {
	  	// 사용자 입력값은 모두 숫자만 받는다.(나머지는 ""처리)
	  	var val = e.target.value.replace(/\D/g, "").substring(0, 4);
	  	var length = val.length;
	  
	  	// 출력할 결과 변수
	  	var result = '';
	  
	  	// 2개일때 - 13 : 바로 출력
	  	if(length < 3) {
			result = val;
	  	}else {
	  		result += val.substring(0,2);
	    	result += ":";
	    	result += val.substring(2);
	  	}
	  	e.target.value = result;
	});
	
	// 주민등록번호 입력
	$(".ssn").off("input").on("input", function(e) {
		var val = e.target.value;
	
	  	e.target.value = formatSocialSecurityNumber(val);
	});
}

//----------------------------------------------
// 주민등록번호 포맷
//----------------------------------------------
function formatSocialSecurityNumber(str) {
	let originStr = str;
	let maskingStr;

	if (checkNull(originStr) == true) {
		return originStr;
	}

	if (originStr.length >= 14) {
		return originStr;
	}

	originStr = originStr.replace(/([^0-9])/g, "");
	maskingStr = originStr.replace(/(\d{6})(\d{7})/, "$1-$2");

	return maskingStr;
}

// null 체크
function checkNull(str) {
	if (typeof str == "undefined" || str == null || str == "") {
		return true;
	}
	else {
		return false;
	}
}



/** AJAX 함수 시작 */
// AJAX 호출
function ajaxRequest(options) {
	
	let contentType = (options.contentType != null) ? options.contentType : 'application/x-www-form-urlencoded; charset=UTF-8';
	let processData = (options.processData != null) ? options.processData : true;
	let async = (options.async != null) ? options.async : true;
	
	let showsLoadingImage = (options.showsLoadingImage != null) ? options.showsLoadingImage : true;
	
	$.ajax({
		url: options.url,
		type: options.type || 'post',
		data: options.data,
		contentType: contentType,
		processData: processData,
		dataType: options.dataType || 'json',
		async: async,
		beforeSend: options.beforeSend || function(request) {	// 여러 건의 ajax를 동시에 호출해서 로딩바 동기화가 필요할 경우, beforeSend()와 complete()를 오버라이딩해서 사용할 것
			//setTimeout(function() {
				if (showsLoadingImage) showLoadingImage(options.loadingMsg);
			//}, 100);
		},
		complete: options.complete || function() {
			if (showsLoadingImage) hideLoadingImage();
			
			if (typeof options.complete == 'string') {
				window[options.complete];
			} else if (typeof options.complete == 'function') {
				options.complete();
			}
		},
		success: function(responseData) {
			if (showsLoadingImage) hideLoadingImage();

			//----------------------------------------
			// 세션 종료 체크
			//----------------------------------------
			if (responseData.resultCode == '-9999') {
				dangerModal.show("시스템 알림", responseData.resultMsg);
				$("#dangerModal").find(".confirm").off("click").on("click", function() {
					location.href= contextRoot + "/";
				});	
				return;
			}
			
			responseData.paramData = options.data;
			
			let resultList = responseData.resultList;
			let paginationInfo = responseData.paginationInfo;
			
			// 목록이 있으면 목록을, 없으면 상세를 두 번째 파라미터로 반환
			if (resultList == null) {
				resultList = responseData.resultDetail;
			}
			
			if (typeof options.success == 'string') {
				window[options.success](responseData, resultList, paginationInfo);
				
			} else if (typeof options.success == 'function') {
				options.success(responseData, resultList, paginationInfo);
			}
		},
		error: options.error || function(jqXhr, textStatus, errorThrown) {
			if (showsLoadingImage) hideLoadingImage();

			ajaxError(jqXhr, textStatus, errorThrown, options.failCallBack);
		}
	});
}

// AJAX 오류 처리
function ajaxError(jqXhr, textStatus, errorThrown, failCallBack) {
	//modalAlert('오류가 발생했습니다. 관리자에게 문의하시기 바랍니다.');
	console.log('오류 발생');
	console.log(jqXhr);
	console.log(textStatus);
	
	if (typeof failCallBack == 'function') {
		failCallBack(jqXhr, textStatus, errorThrown);
		
	} else if (typeof failCallBack == 'string') {
		window[failCallBack](jqXhr, textStatus, errorThrown);
	}   
}

// 로딩 이미지 출력
function showLoadingImage(loadingMsg) {
	$('#loadingMsg').html(loadingMsg);
	$('#preLoader').show();
	$('body').addClass('modal-open');
}

// 로딩 이미지 숨김
function hideLoadingImage() {
	$('#loadingMsg').html('');
	$('.preLoader').hide();

	if ($('.modal.fade.show').length == 1) {
		$('body').removeClass('modal-open');
	}
}

/** AJAX 함수 종료  */

/** jQuery 커스텀 함수 시작 */

// 세부 공통코드 목록을 드랍다운에 추가
$.fn.setCommonCodeList = function(params) {
	var selectbox = $(this);
	
    selectbox.children().remove();
    
    if (params.optionValue) {
		selectbox.append("<option value=" + params.optionValue + ">" + params.optionLabel + "</option>");
	} else if (params.optionLabel) {
		selectbox.append("<option value=''>" + params.optionLabel + "</option>");
	} else {
		//selectbox.append("<option value=''>전체</option>");
	}
    
    var url = params.url || '/common/selectCommonCodeList.do';
    
    var ajaxOption = {
		url : url,
		data : { codeLvl 		: params.codeLvl
				,daeCd  		: params.daeCd
				,soCd   		: params.soCd
				,sayongYn 		: params.sayongYn
				,item01 		: params.item01 
				,item02 		: params.item02 
				,item03 		: params.item03 
				,item04 		: params.item04 
				,item05			: params.item05 
				,item06 		: params.item06 
				,item07 		: params.item07 
				,item08 		: params.item08 
				,item09			: params.item09 
				,item10 		: params.item10
				,s_sysGb		: params.s_sysGb
				,s_year 		: params.s_year
				,s_gwajeongGb	: params.s_gwajeongGb
				,s_jangbiGb		: params.s_jangbiGb
				,s_gyobeomGb	: params.s_gyobeomGb
				,s_gwonyeokGb	: params.s_gwonyeokGb
				,s_hunryeonGb	: params.s_hunryeonGb
				,s_hakgundanCd	: params.s_hakgundanCd
	            ,s_chasu	    : params.s_chasu
				,s_psDaedae	    : params.s_psDaedae
				,s_psJungdae	: params.s_psJungdae
				,s_psSodae	    : params.s_psSodae
			}, 
		showsLoadingImage : false,
		success : function (responseData, resultList) {
			var labelField = params.labelField || 'name';
			var valueField = params.valueField || 'code';
			
			// 조회값 파라미터에 셋팅 (caller에서 참조할 수 있도록)
			params.dataList = resultList;

			$.each(resultList, function(index, item) {
				selectbox.append("<option value='" + item[valueField] + "'>" + item[labelField] + "</option>");
			});
		   
			if (params.defaultValue) {
		    	selectbox.val(params.defaultValue);
		    	selectbox.trigger('change');
			}
		   
			if (typeof params.callbackFunc == 'string') {
				window[params.callbackFunc](params);

			} else if (typeof params.callbackFunc == 'function') {
				params.callbackFunc(params);
			}
		}
	}
	
	ajaxRequest(ajaxOption);
}

// 대대, 중대, 소대 목록을 드랍다운에 추가
$.fn.setNdaeCodeList = function(params) {
	var selectbox = $(this);
	
    selectbox.children().remove();
    
    if (params.optionValue) {
		selectbox.append("<option value=" + params.optionValue + ">" + params.optionLabel + "</option>");
	} else if (params.optionLabel) {
		selectbox.append("<option value=''>" + params.optionLabel + "</option>");
	} else {
		//selectbox.append("<option value=''>전체</option>");
	}
    
    var url = params.url || '/common/selectNdaeCodeList.do';
    
    var ajaxOption = {
		url : url,
		data : { daedae_gb 		: params.daedae_gb
		        ,s_year 		: params.s_year
				,s_gwajeongGb	: params.s_gwajeongGb
	            ,s_chasu	    : params.s_chasu
				,s_psDaedae	    : params.s_psDaedae
				,s_psJungdae	: params.s_psJungdae
				,s_psSodae	    : params.s_psSodae

			}, 
		showsLoadingImage : false,
		success : function (responseData, resultList) {
			var labelField = params.labelField || 'daedaeNm';
			var valueField = params.valueField || 'daedaeCd';
			
			$.each(responseData.resultList, function(index, item) {
				selectbox.append("<option value='" + item[valueField] + "'>" + item[labelField] + "</option>");
			});
		   
			if (params.defaultValue) {
		    	selectbox.val(params.defaultValue);
		    	selectbox.trigger('change');
			}
		   
			if (typeof params.callbackFunc == 'string') {
				window[params.callbackFunc](params);

			} else if (typeof params.callbackFunc == 'function') {
				params.callbackFunc(params);
			}
		}
	}
	
	ajaxRequest(ajaxOption);
}


// 학군단, 분리학군단
$.fn.sethakgunCodeList = function(params) {
	var selectbox = $(this);
	
    selectbox.children().remove();
    
    if (params.optionValue) {
		selectbox.append("<option value=" + params.optionValue + ">" + params.optionLabel + "</option>");
	} else if (params.optionLabel) {
		selectbox.append("<option value=''>" + params.optionLabel + "</option>");
	} else {
		//selectbox.append("<option value=''>전체</option>");
	}
    var url = params.url || '/assessment/assessment/grade/selectHakgundanList.do';
    var ajaxOption = {
		url : url,
		data : { 
			gubun : params.gubun
			,gwonyeok_gb : params.gwonyeok_gb
			,hakgundan_cd : params.hakgundan_cd
		}, 
		showsLoadingImage : false,
		success : function (responseData, resultList) {
			var labelField = params.labelField || 'NAME';
			var valueField = params.valueField || 'CODE';
			
			$.each(resultList, function(index, item) {
				selectbox.append("<option value='" + item[valueField] + "'>" + item[labelField] + "</option>");
			});
		   
			if (params.defaultValue) {
		    	selectbox.val(params.defaultValue);
		    	selectbox.trigger('change');
			}
		   
			if (typeof params.callbackFunc == 'string') {
				window[params.callbackFunc](params);

			} else if (typeof params.callbackFunc == 'function') {
				params.callbackFunc(params);
			}
		}
	}
	
	ajaxRequest(ajaxOption);
}

// form 입력 데이터를 오브젝트로 반환
$.fn.serializeFormData = function() {
	var form = $(this);
	// disabled 제거 
	var disabled = form.find(":input:disabled").removeAttr("disabled");
    var arr = form.serializeArray();
    var data = {};
    
    $.each(arr, function(idx, el) {
    	
    	if (data[el.name] == null) {
    		data[el.name] = el.value;
    		
    	} else {
    		// 동명의 key가 존재하면 checkbox로 판단하고 콤마(,) 구분자로 값을 붙여서 반환
    		data[el.name] += "," + el.value;
    	}
    });

	// disabled 복원
	disabled.attr("disabled", "disabled");

    return data;
}

// form 요소 초기화
$.fn.clearForm = function() {
	var form = $(this);
	
	$.each(form.find("input, textarea, select, span, div"), function(index, el) {
		var elementId = $(el).attr('id');
		var elementType = $(el).attr('type');
		if (elementType == 'checkbox' || elementType == 'radio') {
			$(el).prop('checked', false);
		} else if (el.tagName == 'SPAN' /* || el.tagName == 'DIV' */) {
			$(el).html("");
		} else {
			$(el).val("");	 
		}
	});
}

// 데이터를 form 요소에 세팅(table 태그)
$.fn.setDataToForm = function(data) {
	if (data == null) {
		return;
	}
	
	var form = $(this);
	
	$.each(form.find("input, textarea, select, span, div"), function(index, el) {
		var elementId = $(el).attr('id');
		var elementType = $(el).attr('type');
		var value = data[elementId];
		if (value == null) value = "";
		if (value != null) {
			if (elementType == 'checkbox' || elementType == 'radio') {
				//if (value == true || value.toUpperCase() == 'Y' || value.toUpperCase() == 'ON' || value.toUpperCase() == 'CHECKED') {
				if (data[el.name] && data[el.name].indexOf(elementId.replace(el.name, "")) > -1) {
					$(el).prop('checked', true);
				} else {
					$(el).prop('checked', false);
				}
				 
			} else if (el.tagName == 'SPAN' /* || el.tagName == 'DIV' */ ) {
				$(el).html(value);
			} else {
				$(el).val(value);	 
			}
		}
	});
}

// 데이터를 form 요소에 세팅(부트스트랩 입력폽)
$.fn.setDataToFormModal = function(data) {

	if (data == null) {
		return;
	}
	
	var form = $(this);
	
	 $.each(form.find("input, textarea, select, span, div"), function(index, el) {
		 var elementId = $(el).attr('id');
		 var elementType = $(el).attr('type');
		 var value = data[elementId];
		 if (value == null) value = "";
		 if (value != null) {
			 if (elementType == 'checkbox' || elementType == 'radio') {
				 if (value == true || value.toUpperCase() == 'Y' || value.toUpperCase() == 'ON' || value.toUpperCase() == 'CHECKED') {
					 $(el).prop('checked', true);
				 } else {
					 $(el).prop('checked', false);
				 }
				 
//			 } else if (el.tagName == 'SPAN' || el.tagName == 'DIV') {
//				 $(el).html(value);
			 } else {
				 $(el).val(value);	 
			 }
		 }
	 });
}

/** jQuery 커스텀 함수 종료 */

//==================================================
// json 객체에서 값 찾기
//==================================================
/*
function findDataJSON(item, target, todo) {
	if (item != null) {
	    let array = Object.keys(item); //키값을 가져옴
	    if (array != null) {
	    	for (let i of array) {
	    		if (i === target) {
	    			// 키값이 찾고자 하는 키랑 일치하면
	    			todo(i, item[i], item); //콜백 : 키, 값, 객체
	    		} else if (item[i].constructor === Object) {
	    			//객체면 다시 순회
	    			findDataJSON(item[i], target, todo);
	    		} else if (item[i].constructor === Array) {
	    			//배열이면 배열에서 순회
	    			let miniArray = item[i];
	    			for (let f in miniArray) {
	    				findDataJSON(miniArray[f], target, todo);
	    			}
	    		}
	    	}
	    }
	}
}
*/

//==================================================
// Select, Select2 관련 함수
//==================================================
function PopulateSelect(select, dataSource, addBlank) {
	var index, len, newOption;
    if (addBlank) { select.appendChild(new Option('', '')); }
    $.each(dataSource, function (index, value) {
    	newOption = new Option(value.name, value.code);
        select.appendChild(newOption);
	});
};
 
function SelectEditor(args) {
    var $input;
    var defaultValue;
    var scope = this;
    var calendarOpen = false;
    this.keyCaptureList = [ Slick.keyCode.UP, Slick.keyCode.DOWN, Slick.keyCode.ENTER ];
    this.init = function () {
        $input = $("<select style='width: 100%;'></select>");
        //$input.width(args.container.clientWidth);
        PopulateSelect($input[0], args.column.dataSource, true);
        $input.appendTo(args.container);
        $input.focus().select();

        $input.select2({
            placeholder: '선택',
			allowClear: false,
			minimumResultsForSearch: Infinity,
        });
    };
    this.destroy = function () {
        $input.select2('close');
        $input.select2('destroy');
        $input.remove();
    };
    this.show = function () {
    };
    this.hide = function () {
    };
    this.position = function (position) {
    };
    this.focus = function () {
        $input.select2('input_focus');
    };
    this.loadValue = function (item) {
        defaultValue = item[args.column.field];
        $input.val(defaultValue);
        $input[0].defaultValue = defaultValue;
        $input.trigger("change.select2");
    };
    this.serializeValue = function () {
        return $input.val();
    };
    this.applyValue = function (item, state) {
        item[args.column.field] = state;
    };
    this.isValueChanged = function () {
        return (!($input.val() == "" && defaultValue == null)) && ($input.val() != defaultValue);
    };
    this.validate = function () {
        return {
            valid: true,
            msg: null
        };
    };
    this.init();
}

function SelectFormatter(row, cell, value, columnDef, dataContext) {
	// value에 해당하는 name 찾기
	var obj;
	obj = columnDef.dataSource.filter(function(e) {
			return e.code == value;
		  });
	try {
		return obj[0].name;
	} catch(e) {
		return "";
	}
}

function Select2Editor(args) {
    var $input;
    var defaultValue;
    var scope = this;
    var calendarOpen = false;
    this.keyCaptureList = [ Slick.keyCode.UP, Slick.keyCode.DOWN, Slick.keyCode.ENTER ];
    this.init = function () {
        $input = $("<select style='width: 100%;'></select>");
        //$input.width(args.container.clientWidth);
        PopulateSelect($input[0], args.column.dataSource, true);
        $input.appendTo(args.container);
        $input.focus().select();

        $input.select2({
            placeholder: '선택',
			allowClear: false,
			//minimumResultsForSearch: Infinity,
        });
    };
    this.destroy = function () {
        $input.select2('close');
        $input.select2('destroy');
        $input.remove();
    };
    this.show = function () {
    };
    this.hide = function () {
    };
    this.position = function (position) {
    };
    this.focus = function () {
        $input.select2('input_focus');
    };
    this.loadValue = function (item) {
        defaultValue = item[args.column.field];
        $input.val(defaultValue);
        $input[0].defaultValue = defaultValue;
        $input.trigger("change.select2");
    };
    this.serializeValue = function () {
        return $input.val();
    };
    this.applyValue = function (item, state) {
        item[args.column.field] = state;
    };
    this.isValueChanged = function () {
        return (!($input.val() == "" && defaultValue == null)) && ($input.val() != defaultValue);
    };
    this.validate = function () {
        return {
            valid: true,
            msg: null
        };
    };
    this.init();
}

function Select2Formatter(row, cell, value, columnDef, dataContext) {
	// value에 해당하는 name 찾기
	var obj;
	obj = columnDef.dataSource.filter(function(e) {
			return e.code == value;
		  });
	try {
		return obj[0].name;
	} catch(e) {
		return "";
	}
}

//==================================================
// 정렬방향 판단 함수
//==================================================
var sortCol = "";
function comparer(a, b) {
	var x = a[sortCol], y = b[sortCol];
	return (x == y ? 0 : (x > y ? 1 : -1));
}

//==================================================
// 엑셀저장
//==================================================
function exportExcelForGrid(fileName, columns, datas, menuInfo){
	// 엑셀 내려받기 용도 저장 모달 열기
	openModalPopup("excelPurposeModal");
	
	$("#excelPurposeModal").find(".confirm").off("click").on("click", function() {
		if (!excelPurposeModal.setReturnItem()) return;
		
		var data = menuInfo;
		data.purpose = excelPurposeModal.returnItem.purpose;
		data.fileName = JSON.parse(JSON.stringify(fileName));
		data.columns = JSON.parse(JSON.stringify(columns));
		data.datas = JSON.parse(JSON.stringify(datas));
		var ajaxOption = {
			url : contextRoot + "/common/saveExcelPurpose.do",
			data : data,
			success : exportExcelForGridCallback
		};
		ajaxRequest(ajaxOption);

		// 모달 닫기
		closeModalPopup("excelPurposeModal");
	});
}

function exportExcelForGridCallback(responseData) {
	if (responseData.resultCode != "0") {
		warningModal.show("확인", "사용용도 저장에 실패하였습니다. 다시 시도해 주십시오.");
		return;
	}
	
	var fileName = responseData.paramData.fileName;
	var columns = responseData.paramData.columns;
	var datas = responseData.paramData.datas;
	var excelOptions = {
		headerStyle: {
		    font: {
		        bold: true,  //enable bold
		        font: 12, // font size
		        color: '00ffffff' //font color --Note: Add 00 before the color code
		    },
		    fill: {   //fill background
		        type: 'pattern', 
		        patternType: 'solid',
		        fgColor: '00428BCA' //background color --Note: Add 00 before the color code
		    }
		},
		cellStyle: {
		    font: {
		        bold: false,  //enable bold
		        font: 12, // font size
		        color: '00000000' //font color --Note: Add 00 before the color code
		    },
		    fill: {   //fill background
		        type: 'pattern',
		        patternType: 'solid',
		        fgColor: '00ffffff' //background color --Note: Add 00 before the color code
		    }
		},
	};	

	var excelData = [];
	for(var i = 0 ; i < datas.length ; i++){
		var data = datas[i];
		var str = "{";
		
		for(var j = 0 ; j < columns.length ; j++){
			if(j != 0) str += ",";
			
			var column = columns[j];
			
			var columnGroup = column.columnGroup;
			if(columnGroup == undefined) columnGroup = "";
			else columnGroup = "(" + columnGroup.replace(/(<([^>]+)>)/ig,"").replace("⊠", "") + ")";
			
			var columnName = column.name;
			// 체크박스 행 선택기 컬럼은 name이 없으므로 '선택' 할당
			if (typeof columnName != "string") columnName = "선택";
			columnName = columnName.replace(/(<([^>]+)>)/ig,"")
			
			var value = eval("data['" + column.field + "']");
			if(value == undefined) value = "";
			
			// 컬럼에 dataSource 속성 있으면 해당 dataSource의 Text 가져오기
			if (column.dataSource) {
				for (let i=0; i < column.dataSource.length; i++) {
					if (column.dataSource[i].code == value) {
						value = column.dataSource[i].name;
						break;
					}
				}
			}
			
			if(typeof(value) == "string"){
				if(value.indexOf("\"") > 0) value = value.replace(/"/g, "\\\"");
				str += "\"" + columnGroup + columnName + "\":\"" + value.replace(/\r/g, '').replace(/\n/g, '') + "\"";
			}else{
				str += "\"" + columnGroup + columnName + "\":" + value + "";
			}
		}
		str += "}";
		
		excelData[i] = JSON.parse(str);
	}
	
	$('body').exportToExcel(fileName + ".xlsx", fileName, excelData, excelOptions, function (response) {
     	var link = document.createElement('a');
		link.setAttribute('href', response);
		link.setAttribute('download', fileName + '.xlsx');
		link.click();
	});
}

//==================================================
// 트리구조 데이터의 상위노드 idx 찾기
//==================================================
function parentIdx(arrays, col, text) {
	for (var i = 0; i < arrays.length; i++) {
		if (arrays[i][col] == text) {
			return i;
		}
	}
}

//==================================================
// 두 날짜사이 일수 구하기
//==================================================
function getDaysDifference(date1, date2) {
	var startDate = new Date(date1);
	var endDate = new Date(date2);
	var diffTime = endDate.getTime() - startDate.getTime();
	var diffDays = diffTime / (1000 * 60 * 60 * 24);
	
	return diffDays;
}

//==================================================
// form validation
//==================================================
function formValid(form) {
	let ban_word_list = [];
	if(form.classList.contains("daenamusup")){
		
		var titleContents = document.querySelector('#naeyongVarchar').value;
		var titleJemok = document.querySelector('#jemok').value;
		var word_list=new Array("18년","18놈","18새끼","ㄱㅐㅅㅐㄲl","ㄱㅐㅈㅏ","가슴만져","가슴빨아","가슴빨어","가슴조물락","가슴주물럭","가슴쪼물딱","가슴쪼물락","가슴핧아","가슴핧어","강간","개가튼년","개가튼뇬","개같은년","개걸레","개고치","개너미","개넘","개년","개놈","개늠","개똥","개떵","개떡","개라슥","개보지","개부달","개부랄","개불랄","개붕알","개새","개세","개쓰래기","개쓰레기","개씁년","개씁블","개씁자지","개씨발","개씨블","개자식","개자지","개잡년","개젓가튼넘","개좆","개지랄","개후라년","개후라들놈","개후라새끼","걔잡년","거시기","걸래년","걸레같은년","걸레년","걸레핀년","게부럴","게세끼","게이","게새끼","게늠","게자식","게지랄놈","고환","귀두","깨쌔끼","난자마셔","난자먹어","난자핧아","내꺼빨아","내꺼핧아","내버지","내자지","내잠지","내조지","너거애비","노옴","누나강간","니기미","니뿡","니뽕","니씨브랄","니아범","니아비","니애미","니애뷔","니애비","니할애비","닝기미","닌기미","니미","닳은년","덜은새끼","돈새끼","돌으년","돌은넘","돌은새끼","동생강간","동성애자","딸딸이","똥구녁","똥꾸뇽","똥구뇽","똥","띠발뇬","띠팔","띠펄","띠풀","띠벌","띠벨","띠빌","마스터","막간년","막대쑤셔줘","막대핧아줘","맛간년","맛없는년","맛이간년","멜리스","미친구녕","미친구멍","미친넘","미친년","미친놈","미친눔","미친새끼","미친쇄리","미친쇠리","미친쉐이","미친씨부랄","미튄","미티넘","미틴","미틴넘","미틴년","미틴놈","미틴것","백보지","버따리자지","버지구녕","버지구멍","버지냄새","버지따먹기","버지뚫어","버지뜨더","버지물마셔","버지벌려","버지벌료","버지빨아","버지빨어","버지썰어","버지쑤셔","버지털","버지핧아","버짓물","버짓물마셔","벌창같은년","벵신","병닥","병딱","병신","보쥐","보지","보지핧어","보짓물","보짓물마셔","봉알","부랄","불알","붕알","붜지","뷩딱","븅쉰","븅신","빙띤","빙신","빠가십새","빠가씹새","빠구리","빠굴이","뻑큐","뽕알","뽀지","뼝신","사까시","상년","새꺄","새뀌","새끼","색갸","색끼","색스","색키","샤발","서버","써글","써글년","성교","성폭행","세꺄","세끼","섹스","섹스하자","섹스해","섹쓰","섹히","수셔","쑤셔","쉐끼","쉑갸","쉑쓰","쉬발","쉬방","쉬밸년","쉬벌","쉬불","쉬붕","쉬빨","쉬이발","쉬이방","쉬이벌","쉬이불","쉬이붕","쉬이빨","쉬이팔","쉬이펄","쉬이풀","쉬팔","쉬펄","쉬풀","쉽쌔","시댕이","시발","시발년","시발놈","시발새끼","시방새","시밸","시벌","시불","시붕","시이발","시이벌","시이불","시이붕","시이팔","시이펄","시이풀","시팍새끼","시팔","시팔넘","시팔년","시팔놈","시팔새끼","시펄","실프","십8","십때끼","십떼끼","십버지","십부랄","십부럴","십새","십세이","십셰리","십쉐","십자석","십자슥","십지랄","십창녀","십창","십탱","십탱구리","십탱굴이","십팔새끼","ㅆㅂ","ㅆㅂㄹㅁ","ㅆㅂㄻ","ㅆㅣ","쌍넘","쌍년","쌍놈","쌍눔","쌍보지","쌔끼","쌔리","쌕스","쌕쓰","썅년","썅놈","썅뇬","썅늠","쓉새","쓰바새끼","쓰브랄쉽세","씌발","씌팔","씨가랭넘","씨가랭년","씨가랭놈","씨발","씨발년","씨발롬","씨발병신","씨방새","씨방세","씨밸","씨뱅가리","씨벌","씨벌년","씨벌쉐이","씨부랄","씨부럴","씨불","씨불알","씨붕","씨브럴","씨블","씨블년","씨븡새끼","씨빨","씨이발","씨이벌","씨이불","씨이붕","씨이팔","씨파넘","씨팍새끼","씨팍세끼","씨팔","씨펄","씨퐁넘","씨퐁뇬","씨퐁보지","씨퐁자지","씹년","씹물","씹미랄","씹버지","씹보지","씹부랄","씹브랄","씹빵구","씹뽀지","씹새","씹새끼","씹세","씹쌔끼","씹자석","씹자슥","씹자지","씹지랄","씹창","씹창녀","씹탱","씹탱굴이","씹탱이","씹팔","아가리","애무","애미","애미랄","애미보지","애미씨뱅","애미자지","애미잡년","애미좃물","애비","애자","양아치","어미강간","어미따먹자","어미쑤시자","영자","엄창","에미","에비","엔플레버","엠플레버","염병","염병할","염뵹","엿먹어라","오랄","오르가즘","왕버지","왕자지","왕잠지","왕털버지","왕털보지","왕털자지","왕털잠지","우미쑤셔","운디네","운영자","유두","유두빨어","유두핧어","유방","유방만져","유방빨아","유방주물럭","유방쪼물딱","유방쪼물럭","유방핧아","유방핧어","육갑","이그니스","이년","이프리트","자기핧아","자지","자지구녕","자지구멍","자지꽂아","자지넣자","자지뜨더","자지뜯어","자지박어","자지빨아","자지빨아줘","자지빨어","자지쑤셔","자지쓰레기","자지정개","자지짤라","자지털","자지핧아","자지핧아줘","자지핧어","작은보지","잠지","잠지뚫어","잠지물마셔","잠지털","잠짓물마셔","잡년","잡놈","저년","점물","젓가튼","젓가튼쉐이","젓같내","젓같은","젓까","젓나","젓냄새","젓대가리","젓떠","젓마무리","젓만이","젓물","젓물냄새","젓밥","정액마셔","정액먹어","정액발사","정액짜","정액핧아","정자마셔","정자먹어","정자핧아","젖같은","젖까","젖밥","젖탱이","조개넓은년","조개따조","조개마셔줘","조개벌려조","조개속물","조개쑤셔줘","조개핧아줘","조까","조또","족같내","족까","족까내","존나","존나게","존니","졸라","좀마니","좀물","좀쓰레기","좁빠라라","좃가튼뇬","좃간년","좃까","좃까리","좃깟네","좃냄새","좃넘","좃대가리","좃도","좃또","좃만아","좃만이","좃만한것","좃만한쉐이","좃물","좃물냄새","좃보지","좃부랄","좃빠구리","좃빠네","좃빠라라","좃털","좆같은놈","좆같은새끼","좆까","좆까라","좆나","좆년","좆도","좆만아","좆만한년","좆만한놈","좆만한새끼","좆먹어","좆물","좆밥","좆빨아","좆새끼","좆털","좋만한것","주글년","주길년","쥐랄","지랄","지랼","지럴","지뢀","쪼까튼","쪼다","쪼다새끼","찌랄","찌질이","창남","창녀","창녀버지","창년","처먹고","처먹을","쳐먹고","쳐쑤셔박어","촌씨브라리","촌씨브랑이","촌씨브랭이","크리토리스","큰보지","클리토리스","트랜스젠더","페니스","항문수셔","항문쑤셔","허덥","허버리년","허벌년","허벌보지","허벌자식","허벌자지","허접","허젚","허졉","허좁","헐렁보지","혀로보지핧기","호냥년","호로","호로새끼","호로자슥","호로자식","호로짜식","호루자슥","호모","호졉","호좁","후라덜넘","후장","후장꽂아","후장뚫어","흐접","흐젚","흐졉","bitch","fuck","fuckyou","nflavor","penis","pennis","pussy","sex");
		
		for(var i = 0;i < word_list.length;i++){ 
			if(titleContents.indexOf(word_list[i]) > -1 || titleJemok.indexOf(word_list[i]) > -1) {
				if(ban_word_list.indexOf('"' + word_list[i] + '"') < 0){
					ban_word_list.push('"' + word_list[i] + '"');
				}
			}
		}
	}
	
  if (form.classList.contains("form-valid")) {
    let errors = validate(form, constraints, {fullMessages: false});
    showErrors(form, errors || {});
    if (errors) { //성공이면 undefined
      //submitBtn.disabled = false;
      if (form.querySelectorAll(".form-control.is-invalid").length > 0) {
        form.querySelector(".form-control.is-invalid").focus(); // jquery validation은 :invalid 적용안되는 경우 있어서 클래스로 변경 (by h.kang, 2020.11.16)
      }

      if (form.querySelectorAll(".form-check-input.is-invalid").length > 0) {
        form.querySelector(".form-check-input.is-invalid").focus(); // jquery validation은 :invalid 적용안되는 경우 있어서 클래스로 변경 (by h.kang, 2020.11.16)
      }
      return false;
    }
  } else {
    // bootstrap validation 사용
    form.classList.add("was-validated");
    if (form.checkValidity() === false) {
      if (form.querySelectorAll(".form-control.is-invalid").length > 0) {
        form.querySelector(".form-control.is-invalid").focus();
      }

      if (form.querySelectorAll(".form-check-input.is-invalid").length > 0) {
        form.querySelector(".form-check-input.is-invalid").focus();
      }
      return false;
    }
  }
	if(ban_word_list.length > 0){
		alert("입력하신 제목과 내용에 금칙어를 포함하고 있습니다.");
		return false;
	}else {
		return true;
	}
}

// Updates the inputs with the validation errors
function showErrors(form, errors) {
  // We loop through all the inputs and show the errors for that input
  form.querySelectorAll("input[name], select[name], textarea[name]").forEach((input) => {
    // Since the errors can be null if no errors were found we need to handle
    // that
    if(input.offsetWidth > 0 && input.offsetHeight > 0) {

      showErrorsForInput(input, errors && errors[input.name]);
    }
  });
}

// Shows the errors for a specific input
function showErrorsForInput(input, errors) {
  let formGroup = input.closest('.row, .form-group');

  if(formGroup) {
    // This is the root of the input
    // Find where the error messages will be insert into
    let messages = formGroup.querySelector(".invalid-feedback");
    // First we remove any old messages and resets the classes
    resetInput(input, messages);
    // If we have errors
    if (errors) {
      // we first mark the group has having errors
      input.classList.add("is-invalid");
      if(input.parentNode !== messages.parentNode) {
        messages.classList.add('d-block');
      }
      // then we append all the errors
      errors.forEach((error) => {
        addError(messages, error);
      });
    } else {
      // otherwise we simply mark it as success
      input.classList.add("is-valid");
    }
  }
}

function resetInput(input, messages) {
  // Remove the success and error classes
  input.classList.remove("is-invalid");
  input.classList.remove("is-valid");
  if(messages)messages.classList.remove('d-block');
}

// Adds the specified error with the following markup
// <p class="help-block error">[message]</p>
function addError(messages, error) {
  messages.innerHTML = error;
}

//연도, 과정구분, 훈련과정 공통요소에 대한 변화 감지
//item03 훈련과정 코드

function subScribeEvent(pageId,item03){	
	if(item03 == '210'){
		$(pageId).find("#s_year").trigger('change');
		$(pageId).find("#s_gwajeongGb").trigger('change');
		$(pageId).find("#s_hunryeonChasu").trigger('change');
		$(pageId).find("#s_gunyeokGb").trigger('change');
		$(pageId).find("#s_hakgundanCd").trigger('change');
	}else{
		$(pageId).find("#s_year").trigger('change');
		$(pageId).find("#s_gwajeongGb").trigger('change');
		$(pageId).find("#s_hunryeonChasu").trigger('change');
		$(pageId).find("#s_psDaedae").trigger('change');
		$(pageId).find("#s_psJungdae").trigger('change');
		$(pageId).find("#s_psSodae").trigger('change');
	}
}

function setOnchangeListner(pageId){	
	// 연도 변경 이벤트
	function changeYear(){
		$(pageId).find("#s_year").on("change", function(e) {
			loadTraining();
		});
	}
	
	//대대불러오기
	function loadDaedae(){
		$(pageId).find('#s_psDaedae').empty()
		$(pageId).find('#s_psJungdae').empty()
		$(pageId).find('#s_psSodae').empty()
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psDaedae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psDaedae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb : '01',
			defaultValue:'',
			s_year 	   : $(pageId).find("#s_year").val(),
			s_gwajeongGb  : $(pageId).find("#s_gwajeongGb").val(),
			s_chasu       : $(pageId).find("#s_hunryeonChasu").val()
		});
		loadJungdae();
	}

	//중대 셀렉터 불러오기
	function loadJungdae(){
		// const param = {
		// 	labelField:'daedaeNm',
		// 	valueField:'daedaeCd',
		// 	defaultValue:'',
		// 	daedae_gb: '02',
		// 	s_year: $(pageId).find("#s_year").val(),
		// 	s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
		// 	s_chasu: $(pageId).find("#s_hunryeonChasu").val(),
		// 	s_psDaedae: $(pageId).find("#s_psDaedae").val()
		// }
		// console.log("jungdae param:",param);
		$(pageId).find('#s_psJungdae').empty()
		$(pageId).find('#s_psSodae').empty()
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psJungdae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psJungdae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			defaultValue:'',
			daedae_gb: '02',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psDaedae: $(pageId).find("#s_psDaedae").val()
		});
		loadSodae();
	}
	//소대 셀렉터 불러오기
	function loadSodae(){
		const param = {
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb: '03',
			defaultValue:'',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psJungdae: $(pageId).find("#s_psJungdae").val()
		}
		console.log("sodae param:",param);
		$(pageId).find('#s_psSodae').empty()
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psSodae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psSodae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb: '03',
			defaultValue:'',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psJungdae: $(pageId).find("#s_psJungdae").val()
		});
		loadBundae();
	}
	//분대 셀렉터 불러오기
	function loadBundae(){
		$(pageId).find('#s_psBundae').empty()
		$(pageId).find('#s_psBundae').append("<option value=''>전체</option>");
		$(pageId).find('#s_psBundae').setNdaeCodeList({
			labelField:'daedaeNm',
			valueField:'daedaeCd',
			daedae_gb: '04',
			defaultValue:'',
			s_year: $(pageId).find("#s_year").val(),
			s_gwajeongGb: $(pageId).find("#s_gwajeongGb").val(),
			s_psSodae: $(pageId).find("#s_psSodae").val()
		});
	}

	function loadGunyeokGb(){
		$(pageId).find('#s_gwonyeokGb').empty();
		$(pageId).find('#s_gwonyeokGb').append("<option value=''>전체</option>");
		$(pageId).find('#s_gwonyeokGb').setCommonCodeList({
			daeCd  	 : 'RA010',
			valueField  : 'code',
			labelField  : 'name',
			defaultValue: '',
		});
	}

	function loadHakgundanCd(){
		$(pageId).find('#s_hakgundanCd').empty();
		$(pageId).find('#s_hakgundanCd').append("<option value=''>전체</option>");
		$(pageId).find('#s_hakgundanCd').sethakgunCodeList({
			url: contextRoot + "/common/selectRntcList.do",  
			gubun		 : 'HAKGUNDAN',
			gwonyeok_gb : $(pageId).find('#s_gwonyeokGb').val(),
			valueField  : 'hakgundanCd',
			labelField  : 'hakgundanNm',
			defaultValue: '',
		});		
	}

	function loadBunriHakgundanCd(){
		$(pageId).find('#s_bunriHakgundanCd').empty();
		$(pageId).find('#s_bunriHakgundanCd').append("<option value=''>전체</option>");
		$(pageId).find('#s_bunriHakgundanCd').sethakgunCodeList({
			url: contextRoot + "/common/selectRntcSubList.do",
			gubun		 : 'BUNRI',
			hakgundan_cd : $(pageId).find('#s_hakgundanCd').val(),
			gwonyeok_gb : $(pageId).find('#s_gwonyeokGb').val(),
			valueField  : 'hakgundanCdSub',
			labelField  : 'hakgundanNmSub',
			defaultValue: ''
		});
	}
	
    // 훈련명
    function loadTraining(){
		const param = {
			s_year: $(pageId).find("#s_year").val(),
            s_gwajeongGb  :  $(pageId).find("#s_gwajeongGb").val(),
		}

		var ajaxOption = {
			url : contextRoot + "/assessment/assessment/grade/registerTraining/selectTrainingSubjectList.do",
			data : param,
			success : function(responseData) {
				$(pageId).find('#s_hunryeonChasu').empty();
				$(pageId).find('#s_hunryeonChasu').append("<option value=''>전체</option>");
				$(pageId).find('#s_hunryeonChasu').setCommonCodeList({
					url: contextRoot + "/assessment/assessment/grade/registerTraining/selectTrainingSubjectList.do",
					valueField: 'chasu',
					labelField: 'hunryeonNm',
					s_year: $(pageId).find("#s_year").val(),
					s_gwajeongGb  :  $(pageId).find("#s_gwajeongGb").val(),
				});
				if(pageId == '#assessmentRegisterOncampus'){
					loadGunyeokGb();
				}else{
					loadDaedae();
				}
				$(pageId).find("#s_submitYn").prop('selectedIndex', 2);
			},
			error : function(error) {
				console.log("training error:",error);
			}
		};
		ajaxRequest(ajaxOption);
    }

    // ... 다른 load 함수들 정의 ...

    // 과정구분 셀렉트박스 설정
	function loadGwajeongGb(){
		$(pageId).find('#s_gwajeongGb').setCommonCodeList({
			daeCd: 'DC010',
			item02: "Y",
			sayongYn: "Y",
			item03: $(pageId).find("#s_gwajeongGb").val(),
			callbackFunc: function() {
				loadTraining(); // 함수를 직접 호출
			}
		});
	}


	changeYear()
	loadGwajeongGb()

	if(pageId == '#assessmentRegisterOncampus'){
		$(pageId).find("#s_gwonyeokGb").on("change", function(e) {
			loadHakgundanCd();
		});
		$(pageId).find("#s_hakgundanCd").on("change", function(e) {
			loadBunriHakgundanCd();
		});

		$(pageId).find("#s_submitYn").prop('selectedIndex', 2);

	}else{
		$(pageId).find("#s_psDaedae").on("change", function(e) {
			loadJungdae();
		});

		$(pageId).find("#s_psJungdae").on("change", function(e) {
			loadSodae();
		});

		$(pageId).find("#s_psSodae").on("change", function(e) {
			loadBundae();
		});

		$(pageId).find("#s_submitYn").prop('selectedIndex', 2);
	}	
}

function userSelectClickEvent(pageId){
	openModalPopup('searchUserModal');
	$("#searchUserModal").find(".confirm").on("click", function(e) {
		if (searchUserModal.setReturnItem()) {
			var returnItem = searchUserModal.returnItem;
			
			// 사용자 ID와 이름 설정
			$(pageId).find("#s_userId").val(returnItem.userId);
			$(pageId).find("#s_userNm").val(returnItem.userNm);
			closeModalPopup('searchUserModal');
		}
	});
}

function subjectSelectClickEvent(pageId){
	openModalPopup('searchSubjectModal');
	$("#searchSubjectModal").find(".confirm").on("click", function(e) {
		if (searchSubjectModal.setReturnItem()) {
			var returnItem = searchSubjectModal.returnItem;
			
			// 과목 코드와 과목명 설정
			$(pageId).find("#s_gwamokCd").val(returnItem.gwamokCd);
			$(pageId).find("#s_gwamokNm").val(returnItem.gwamokNm);
			closeModalPopup('searchSubjectModal');
		}
	});
}

function showInputForm(pageId, inputMethod) {
	hideInputForm(pageId);

	let targetId = null;
	if (inputMethod == "01") targetId = "#scoreForm";
	else if (inputMethod == "02") targetId = "#gradeForm";
	else if (inputMethod == "03") targetId = "#standardForm";

	if (targetId) {
		$(pageId).find(targetId).css("display", "").css("visibility", "visible").find("*").each(function () {
			const originalDisplay = $(this).data("original-display");
			$(this).css("display", originalDisplay || "");
		});

		$(pageId).find("#commonForm").css("display", "").css("visibility", "visible").find("*").each(function () {
			const originalDisplay = $(this).data("original-display");
			$(this).css("display", originalDisplay || "");
		});
	}
}

function hideInputForm(pageId) {
	$(pageId).find("#scoreForm, #gradeForm, #standardForm, #commonForm").each(function () {
		// 자식 요소들의 원래 display 값을 저장
		$(this).find("*").each(function () {
			const currentDisplay = $(this).css("display");
			if (currentDisplay !== "none") {
				$(this).data("original-display", currentDisplay);
			}
			$(this).css("display", "none");
		});
		$(this).css("visibility", "hidden");
	});
}

//세부과제 목록 BOX 그리기
function selectFormDataCallback(pageId,item) {
	// 기존 텍스트 설정
	$(pageId).find("#pyeonggaNaeyong").text(item.pyeonggaNaeyong);
	// console.log("item.inputMethod:",item.inputMethod);
	$(pageId).find("#panjeongMethod").text(item.inputMethod == "01" ? "절대평가" : item.inputMethod == "02" ? "상대평가" : item.inputMethod);
	$(pageId).find("#baejeom").text(item.baejeom);
	$(pageId).find("#pyeonggaGbNm").prop("checked", item.pyeonggaGbNm === 'Y');
	$(pageId).find("#pyeonggaGb").text(item.pyeonggaGbNm === 'Y' ? '사용' : '미사용');
	$(pageId).find("#gamjeomScore").text(item.gamjeomJeomsu ? item.gamjeomJeomsu + "점" : '');
	$(pageId).find("#inputMethodNm").text(item.inputMethodNm);
	$(pageId).find("#gamjeomUse").prop("checked", item.gamjeomUse === 'Y');
	$(pageId).find("#gamjeomUseNm").text(item.gamjeomUse === 'Y' ? '사용' : '미사용');


	// 모든 체크박스 초기화
	const checkboxes = $(pageId).find(".form-check-input");
	checkboxes.prop('checked', false);

	// gwajeTeukseong 값에 따라 해당 체크박스 체크
	if (item.gwajeTeukseong) {
		const checkboxMap = {
			'01': 0, // L&T
			'02': 1, // 행동화
			'03': 2, // 토의
			'04': 3, // 과제물
			'05': 4  // 요약
		};

		const index = checkboxMap[item.gwajeTeukseong];
		if (index !== undefined) {
			checkboxes.eq(index).prop('checked', true);
		}
	}
	showInputForm(pageId,item.panjeongMethod)
}
