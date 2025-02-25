"use strict";
(() => {
  var __defProp = Object.defineProperty;
  var __defNormalProp = (obj, key, value) => key in obj ? __defProp(obj, key, { enumerable: !0, configurable: !0, writable: !0, value }) : obj[key] = value;
  var __publicField = (obj, key, value) => __defNormalProp(obj, typeof key != "symbol" ? key + "" : key, value);

  var Utils = Slick.Utils, SlickColGroup = class {
    constructor() {
      // --
      // public API
      __publicField(this, "pluginName", "ColGroup");
      // --
      // protected props
      __publicField(this, "_grid");
      __publicField(this, "_uid", void 0);
      __publicField(this, "_handler", new Slick.EventHandler());
      __publicField(this, "_cache", {});
      __publicField(this, "measureHCellPaddingAndBorder");
    }
    init(grid) {
		this._grid = grid;
        this._uid = this._grid.getContainerNode().className.match(/(?: |^)slickgrid_(\d+)(?!\w)/)[1];
        this._handler.subscribe(this._grid.onColumnsResized, this.handleColumnsResized);
        //this._handler.subscribe(this._grid.invalidate, this.invalidate);
        this._handler.subscribe(this._grid.onHeaderCellRendered, this.render);
        var cache = this._cache[this._uid] = {};
        cache.grid = this._grid;
        cache.headerScrollerEl = this._grid.getContainerNode().querySelector('.slick-header');
        cache.origHeadersEl = cache.headerScrollerEl.querySelector('.slick-header-columns');
        var originalColumnDef = this._grid.getColumns(), v = this.measureVCellPaddingAndBorder();
        cache.origHeadersEl.style.height = v.height + v.heightDiff + 'px';
        cache.origHeadersEl.style.overflow = 'visible';
        if (this._grid.getOptions()['explicitInitialization']) {
            this._grid.init = function (originalInit) {
                return function () {
                    this._uid = this.getContainerNode().className.match(/(?: |^)slickgrid_(\d+)(?!\w)/)[1];
                    originalInit();
                    this.measureHCellPaddingAndBorder = this.memoizeMeasureHCellPaddingAndBorder();
                    this.setColumns(originalColumnDef);
                    this.createCssRules();
                };
            }(this._grid.init);
        } else {
            this.measureHCellPaddingAndBorder = this.memoizeMeasureHCellPaddingAndBorder();
            this.setColumns(originalColumnDef);
            this.createCssRules();
        }
	}
    setColumns(originalSetColumns) {
        for (var i=0; i < originalSetColumns.length; i++) {
            this._uid = this._grid.getContainerNode().className.match(/(?: |^)slickgrid_(\d+)(?!\w)/)[1];
            var cache = this._cache[this._uid];
            cache.columnsDef = originalSetColumns[i];
            cache.innerColumnsDef = this.genInnerColumnsDef(originalSetColumns[i]);
            cache.columnsDefByLevel = this.genColumnsDefByLevel(this._grid.getColumns());
            this.createColumnGroupHeaderRow();
            this.createColumnGroupHeaders();
            this.applyColumnGroupWidths();
        };
    }
    getColumns() {
        return this._cache[this._uid].columnsDef;
    }
    destroy(originalDestroy) {
        return function () {
            this._uid = this.getContainerNode().className.match(/(?: |^)slickgrid_(\d+)(?!\w)/)[1];
            var styleEl = this._cache[this._uid].styleEl;
            styleEl.parentNode.removeChild(styleEl);
            originalDestroy();
        };
    }
	invalidate(origFn) {
console.log(origFn);
        return function () {
            origFn(arguments);
            this.applyColumnGroupWidths();
        }
	}
	render(origFn) {
console.log(origFn);
        return function () {
            origFn(arguments);
            this.applyColumnGroupWidths();
        }
	}
//    handleColumnsResized() {
//        this.applyColumnGroupWidths();
//    }
    memoizeMeasureHCellPaddingAndBorder() {
        var headerColumnWidthDiff = void 0;
        return function () {
            if (headerColumnWidthDiff != null)
                return headerColumnWidthDiff;
            var h = [
                    'paddingLeft',
                    'paddingRight',
                    'borderLeftWidth',
                    'borderRightWidth'
                ], $r = $(this._cache[this._uid].origHeadersEl), $el = $('<div class="ui-state-default slick-header-column" id="" style="visibility:hidden">-</div>').appendTo($r), widthDiff = 0;
            h.forEach(function (val) {
                widthDiff += parseFloat($el.css(val)) || 0;
            });
            $el.remove();
            headerColumnWidthDiff = widthDiff;
            return headerColumnWidthDiff;
        };
    }
    measureVCellPaddingAndBorder() {
        var v = [
                'borderTopWidth',
                'borderBottomWidth',
                'paddingTop',
                'paddingBottom'
            ], $canvas = $(this._cache[this._uid].grid.getCanvasNode()), $r = $('<div class="slick-row" />').appendTo($canvas), $el = $('<div class="slick-cell" id="" style="visibility:hidden">-</div>').appendTo($r), height = void 0, heightDiff = 0;
        height = parseFloat($el.css('height'));
        v.forEach(function (val) {
            heightDiff += parseFloat($el.css(val)) || 0;
        });
        $r.remove();
        return {
            height: height,
            heightDiff: heightDiff
        };
    }
    applyColumnGroupWidths() {
        var cache = this._cache[this._uid];
		var origHeadersWidth = this.getHeadersWidth(), groupHeadersEl = cache.groupHeadersEl, maxLevel = groupHeadersEl.length;
        for (var r = 0; r < maxLevel; r++) {
            groupHeadersEl[r].style.width = origHeadersWidth;
        }
        var hPadding = this.measureHCellPaddingAndBorder();
        setWidthRecursively(cache.columnsDef);
        function setWidthRecursively(columnsDef) {
            var level = arguments.length <= 1 || arguments[1] === undefined ? 0 : arguments[1];
            var offsetsByLevel = arguments.length <= 2 || arguments[2] === undefined ? {} : arguments[2];
            for (var c = 0, C = columnsDef.length; c < C; c++) {
                var column = columnsDef[c], columnSelector = '#slickgrid_' + (_uid + String(column.id).replace(/(#|,|\.)/g, '\\$1')), columnEl = cache.headerScrollerEl.querySelector(columnSelector);
                if (this.hasChildren(column)) {
                    setWidthRecursively(column.children, level + 1, offsetsByLevel);
                    var width = 0;
                    for (var c2 = 0, C2 = column.children.length; c2 < C2; c2++) {
                        var _columnSelector = '#slickgrid_' + (_uid + String(column.children[c2].id).replace(/(#|,|\.)/g, '\\$1')), _columnEl = cache.headerScrollerEl.querySelector(_columnSelector);
                        width += _columnEl.offsetWidth;
                    }
                    columnEl.style.width = width - hPadding + 'px';
                    columnEl.style.marginLeft = (offsetsByLevel[level] || 0) + 'px';
                    offsetsByLevel[level] = 0;
                } else {
                    for (var l = level; l < maxLevel; l++) {
                        offsetsByLevel[l] = (offsetsByLevel[l] || 0) + columnEl.offsetWidth;
                    }
                }
            }
        }
    }
    getHeadersWidth() {
        return this._cache[this._uid].origHeadersEl.style.width;
    }
    createColumnGroupHeaderRow() {
        var cache = this._cache[this._uid], headerScrollerEl = cache.headerScrollerEl, groupHeadersEl = cache.groupHeadersEl = cache.groupHeadersEl || [], columnsDefByLevel = cache.columnsDefByLevel;
        for (var i = 0, len = groupHeadersEl.length; i < len; i++) {
            headerScrollerEl.removeChild(cache.groupHeadersEl[i]);
        }
        var fragment = document.createDocumentFragment();
        for (var _i = 0, _len = columnsDefByLevel.length; _i < _len - 1; _i++) {
            var tmp = document.createElement('div');
            tmp.innerHTML = '<div class="slick-header-columns slick-header-columns-groups" style="left: -1000px" unselectable="on"></div>';
            groupHeadersEl[_i] = tmp.childNodes[0];
            fragment.appendChild(groupHeadersEl[_i]);
        }
        headerScrollerEl.insertBefore(fragment, cache.headerScrollerEl.firstChild);
    }
    createColumnGroupHeaders() {
        var cache = this._cache[this._uid], columnsDefByLevel = cache.columnsDefByLevel;
        for (var r = 0, R = cache.groupHeadersEl.length; r < R; r++) {
            var toCreateColumnsDef = columnsDefByLevel[r], columnsGroupHtml = '';
            for (var c = 0, C = toCreateColumnsDef.length; c < C; c++) {
                var column = toCreateColumnsDef[c];
                if (this.hasChildren(column)) {
                    columnsGroupHtml += '\n<div class="ui-state-default slick-header-column slick-header-columns-group ' + (column.headerCssClass || '') + '"\n  id="slickgrid_' + (this._uid + column.id) + '"\n  title="' + (column.toolTip || '') + '">\n  <span class="slick-column-name">' + (this.hasChildren(column) ? column.name || '' : '') + '</span>\n</div>';
                } else {
                    var tipColumn = cache.origHeadersEl.querySelector('#slickgrid_' + (this._uid + String(column.id).replace(/(#|,|\.)/g, '\\$1')));
                    tipColumn.className += ' h' + (columnsDefByLevel.length - r);
                }
            }
            cache.groupHeadersEl[r].innerHTML = columnsGroupHtml;
        }
        cache.grid.resizeCanvas();
    }
    createCssRules() {
        var cache = this._cache[this._uid], v = this.measureVCellPaddingAndBorder(), rules = ['.hidden {visibility: hidden;}'];
		var maxLevel = cache.columnsDefByLevel.length;
        for (var i = 1; i <= maxLevel; i++) {
            rules.push('\n.slick-header-column.h' + i + ' {\n  margin: ' + (1 - i) * (v.height + v.heightDiff) + 'px 0 0 0;\n  font-size: inherit;\n  height: ' + (i * (v.height + v.heightDiff) - v.heightDiff * 2 + 1) + 'px;\n}');
        }
        var styleEl = cache.styleEl = $('<style type="text/css" rel="stylesheet" />').appendTo($('head'))[0];
        if (styleEl.styleSheet) {
            styleEl.styleSheet.cssText = rules.join(' ');
        } else {
            styleEl.appendChild(document.createTextNode(rules.join(' ')));
        }
    }
    genColumnsDefByLevel(columns) {
        var depth = arguments.length <= 1 || arguments[1] === undefined ? 0 : arguments[1];
        var acc = arguments.length <= 2 || arguments[2] === undefined ? [] : arguments[2];
        for (var i = 0, len = columns.length; i < len; i++) {
            var column = columns[i];
            acc[depth] = acc[depth] || [];
            acc[depth].push(column);
            if (this.hasChildren(column)) {
                this.genColumnsDefByLevel(column.children, depth + 1, acc);
            }
        }
        return acc;
    }
    genInnerColumnsDef(columns) {
        var acc = arguments.length <= 1 || arguments[1] === undefined ? [] : arguments[1];
        var first = arguments.length <= 2 || arguments[2] === undefined ? true : arguments[2];
        for (var i = 0, len = columns.length; i < len; i++) {
            var column = columns[i];
            if (!hasChildren(column)) {
                acc.push(column);
            } else {
                this.genInnerColumnsDef(column.children, acc, false);
            }
        }
        return acc;
    }
    hasChildren(column) {
        return column.children && column.children.length > 0 && Object.prototype.toString.apply(column.children) === '[object Array]' || false;
    }
  };
  window.Slick && Utils.extend(!0, window, {
    Slick: {
      Plugins: {
      	ColGroup: SlickColGroup
      }
    }
  });
})();
