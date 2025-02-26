<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
		<div class="sidebar-wrapper" data-simplebar="true">
			<div class="sidebar-header">
				<div>
					<img src="${contextRoot}/assets/images/nco_logo.png" class="logo-icon" alt="logo icon">
				</div>
				<div style="text-align: center;">
					<h4 class="logo-text">육군부사관학교</h4>
					<h4 class="logo-text-small">교육정보종합시스템</span>
				</div>
					<div class="toggle-icon ms-auto"><i class='bx bx-arrow-back'></i>
				</div>
			</div>
			<!--navigation-->
			<ul class="metismenu" id="menu">
				<div class="myMenuBtn" style="outline: none; display: flex;">
					<table cellpadding="0px" cellspacing="0px" summary="" style="width:230px;table-layout:fixed;">
						<tr>
							<td style="height:27px;">
								<div style="width:100%;padding:0px 0px;">
									<input id="btnAdd_myMenu" type="button" style="cursor: pointer; width: 100%; height: 27px; padding: 0px; text-align: center; background: url('${contextRoot}/resources/ncoa/images/btn_left_01.jpg') center no-repeat;" onclick="">
								</div>
							</td>
							<td style="height:27px;">
								<div style="width:100%;padding:0px 0px;">
									<input id="btnOpen_myMenu" type="button" style="cursor: pointer; width: 100%; height: 27px; padding: 0px; text-align: center; background: url('${contextRoot}/resources/ncoa/images/btn_left_02.jpg') center no-repeat;" onclick="">
								</div>
							</td>
						</tr>
					</table>
				</div>
				<div id="menuGrid" class="slick-container" style="width: 100%; height: calc(100vh - 60px - 27px - 20px);"></div>
			</ul>
			<!--end navigation-->
		</div>

<script>
	$(document).ready(function() {
	});

	//==================================================
	// 전역변수
	//==================================================
	var gFavorite = "N";	// 즐겨찾기 메뉴 여부
	var gMenuNm1 = "";		// 대분류
	var gMenuNm2 = "";		// 중분류
	
	// Left Menu 가져오기
	function selectMenuLeft(eopmuCd, nm1, nm2) {
		gMenuNm1 = nm1;
		gMenuNm2 = nm2;
		var ajaxOption = {
			url : contextRoot + "/menu/selectMenuLeft.do",
			data : {
				favorite: gFavorite,
				eopmuCd: eopmuCd,
				userId: "${LoginUserVO.userId}",
				userGb: "${LoginUserVO.userGb}",
			},
			showsLoadingImage : false,
			success : selectMenuLeftCallback
		};
		ajaxRequest(ajaxOption);
	}
	// Left Menu 가져오기 Callback
	function selectMenuLeftCallback(responseData, resultList) {
		data = resultList;
		dataView.beginUpdate();
		dataView.setItems(data);
		dataView.setFilter(myFilter);
		dataView.endUpdate();
		
		grid.invalidate();
	}
	
	function requiredFieldValidator(value) {
		if (value == null || value == undefined || !value.length) {
		    return {valid: false, msg: "This is a required field"};
		} else {
		    return {valid: true, msg: null};
		}
	}

	var TaskNameFormatter = function (row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["menuLevel"]-1)) + "px'></span>";
	  	var idx = dataView.getIdxById(dataContext.id);
	  	if (data[idx + 1] && data[idx + 1].menuLevel > data[idx].menuLevel) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	};

	var dataView;
	var grid;
	var data = [];
	var columns = [
	  	{id: "title", name: "Title", field: "title", width: 300, cssClass: "cell-title", formatter: TaskNameFormatter, editor: Slick.Editors.Text, validator: requiredFieldValidator},
	];

	var options = {
		//headerRowHeight: 25,
		//showHeaderRow: false,
	  	//editable: true,
	  	//enableAddRow: true,
	  	enableCellNavigation: false,
	  	asyncEditorLoading: false,
	  	//autoHeight: true,
	};

	var percentCompleteThreshold = 0;
	var searchString = "";

	function myFilter(item) {
	  	if (item["percentComplete"] < percentCompleteThreshold) {
	    	return false;
	  	}

	  	if (searchString != "" && item["title"].indexOf(searchString) == -1) {
	    	return false;
	  	}

	  	if (typeof item.parent != -1) {
	    	var parent = data[item.parent];

	    	while (parent) {
	      		if (parent._collapsed || (parent["percentComplete"] < percentCompleteThreshold) || (searchString != "" && parent["title"].indexOf(searchString) == -1)) {
	       			return false;
	      		}

	      		parent = data[parent.parent];
	    	}
	  	}

	  	return true;
	}

	function percentCompleteSort(a, b) {
	  	return a["percentComplete"] - b["percentComplete"];
	}

	// initialize the model
	dataView = new Slick.Data.DataView({ inlineFilters: true });
	dataView.beginUpdate();
	dataView.setItems(data);
	dataView.setFilter(myFilter);
	dataView.endUpdate();

	// initialize the grid
	grid = new Slick.Grid("#menuGrid", dataView, columns, options);

	grid.onClick.subscribe(function (e, args) {
    	var item = dataView.getItem(args.row);
	  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
	    	if (item) {
	      		if (!item._collapsed) {
	        		item._collapsed = true;
	      		} else {
	        		item._collapsed = false;
	      		}

	      		dataView.updateItem(item.id, item);
	    	}
	    	e.stopImmediatePropagation();
	  	} else {
	    	// menuPath 값 있으면 프로그램페이지 호출 함수 실행
	    	if (item.menuPath != "") callPage(item);
	  	}
	});

	// wire up model events to drive the grid
	dataView.onRowCountChanged.subscribe(function (e, args) {
	  	grid.updateRowCount();
	  	grid.render();
	});
	
	dataView.onRowsChanged.subscribe(function (e, args) {
	  	grid.invalidateRows(args.rows);
	  	grid.render();
	});

</script>
		