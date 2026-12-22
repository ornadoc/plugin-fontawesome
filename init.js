// Turns <span class="fa" data-label="regular heart"> into
// <i class="fa-regular fa-heart"> for Font Awesome to draw. Runs before the
// library, so no span with the "fa" class is left for it to read as an icon
// without a name.
(function(){
  var families={solid:1,regular:1,brands:1};
  document.querySelectorAll("span.fa[data-label]").forEach(function(s){
    var label=s.dataset.label.trim(),w=label.split(/\s+/);
    var family=w.length===2?w[0]:"solid",name=w[w.length-1];
    // A bad label shows as text, so the author sees it; with the "fa" class
    // left on, the library would replace it with nothing.
    if(w.length>2||!families[family]||!/^[a-z0-9-]+$/.test(name)){s.className="fa-bad";s.textContent=label;return;}
    var i=document.createElement("i");
    i.className="fa-"+family+" fa-"+name;
    var st=s.getAttribute("style");if(st)i.setAttribute("style",st);
    s.replaceWith(i);
  });
})();
