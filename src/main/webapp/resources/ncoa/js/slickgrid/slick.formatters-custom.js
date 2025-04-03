"use strict";
(() => {
  // src/slick.formatters.ts
  var Utils = Slick.Utils,
    PercentCompleteFormatter = (_row, _cell, value) =>
      !Utils.isDefined(value) || value === ""
        ? "-"
        : value < 50
        ? `<span style="color:red;font-weight:bold;">${value}%</span>`
        : `<span style="color:green">${value}%</span>`,
    PercentCompleteBarFormatter = (_row, _cell, value) => {
      if (!Utils.isDefined(value) || value === "") return "";
      let color;
      return (
        value < 30
          ? (color = "red")
          : value < 70
          ? (color = "silver")
          : (color = "green"),
        `<span class="percent-complete-bar" style="background:${color};width:${value}%" title="${value}%"></span>`
      );
    };
  var YesNoFormatter = (_row, _cell, value) => (value ? "Yes" : "No");
  var CheckboxFormatter = (_row, _cell, value) =>
    `<span class="sgi sgi-checkbox-${
      value == "Y" ? "marked-outline" : "blank-outline"
    }" style="margin-top: 3px;"></span>`;
  var CheckmarkFormatter = (_row, _cell, value) =>
    value == "Y" ? '<span class="sgi sgi-check"></span>' : "";
  var ButtonSearchFormatter = (_row, _cell, value) =>
    `<button type="button" class="btn-outline-primary font-14 btn btn-outline-info px-1 btnSearch" style="padding-top: 2px; padding-bottom: 2px;">${value}</button>`;
  var ButtonFileSearchFormatter = (_row, _cell, value) =>
    `<button type="button" class="btn-outline-primary font-14 btn btn-outline-info px-1 btnFileSearch" style="padding-top: 2px; padding-bottom: 2px;">파일선택</button>`;
  var ImageFormatter = (_row, _cell, value) =>
    !value
      ? ""
      : `<img src="${contextRoot}/cmm/fms/getImage.do?atchFileId=${value}" width="100%" height="100%" />`;
  var PasswordFormatter = (_row, _cell, value) => "********";
  var Formatters = {
    PercentComplete: PercentCompleteFormatter,
    PercentCompleteBar: PercentCompleteBarFormatter,
    YesNo: YesNoFormatter,
    Checkmark: CheckmarkFormatter,
    Checkbox: CheckboxFormatter,
    ButtonSearch: ButtonSearchFormatter,
    ButtonFileSearch: ButtonFileSearchFormatter,
    Image: ImageFormatter,
    Password: PasswordFormatter,
  };
  window.Slick &&
    Utils.extend(Slick, {
      Formatters,
    });
})();
//# sourceMappingURL=slick.formatters.js.map
