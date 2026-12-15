(function(){
"use strict";
// Shared by every page. Page-specific scripts go in their own file under
// assets/js/ and are loaded only by the page that needs them.

// Copy email
var copy=document.getElementById("copy");
if(copy){
  copy.addEventListener("click",function(){
    var el=document.getElementById("email"), t=el.textContent, btn=this;
    function sel(){var r=document.createRange();r.selectNodeContents(el);var s=getSelection();s.removeAllRanges();s.addRange(r)}
    try{navigator.clipboard.writeText(t).then(function(){btn.textContent="Copied"},sel)}catch(e){sel()}
  });
}
})();
