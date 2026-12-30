window.tuataraManualText = {"01-what-themes-is":" what themes is a package of popular colour themes for tuatara, each a dark or light version of a palette you may know from other editors, or from an old computer or a desktop. the package has thirty-five themes. each is chosen by its name, which m-x load-theme and (load-theme 'name) take. name (for load-theme ) palette catppuccin-mocha catppuccin mocha, dark catppuccin-latte catppuccin latte, light dracula dracula, dark nord nord, dark one-dark one dark, dark solarized-dark solarized, dark solarized-light solarized, light tokyo-night tokyo night, dark tokyo-night-light tokyo night light, light rose-pine rose pine, dark rose-pine-dawn rose pine dawn, light everforest-dark everforest, dark, medium contrast everforest-light everforest, light, medium contrast kanagawa-wave kanagawa wave, dark ayu-dark ayu dark, dark ayu-mirage ayu mirage, dark ayu-light ayu light, light commodore-64 commodore 64 start screen, dark commodore-128 commodore 128 start screen, dark amiga-500 amiga workbench 1.3, dark amiga-1200 amiga workbench 3, light atari-st atari st desktop, light zx-spectrum zx spectrum start screen, light ibm-3270 ibm 3279 display, dark dec-vt52 dec vt52 terminal, dark risc-os risc os desktop, light iroaseta iroaseta, dark mgem-green-dark mgem green, dark mgem-green-light mgem green, light mgem-clay-dark mgem clay, dark mgem-clay-light mgem clay, light mgem-mono-dark mgem mono, dark mgem-mono-light mgem mono, light mgem-night-dark mgem night, dark mgem-night-light mgem night, light dracula, nord, one dark and iroaseta have no light version from their projects, so none is here. catppuccin's frappe and macchiato, rose pine moon, kanagawa dragon and lotus and solarized's other variants are left out. it is a package, not part of the editor, and it needs no program.","01-what-themes-is#trying-a-theme":"1.1 trying a theme once the package is loaded, m-x load-theme lists every theme, these included, and applies the one you choose. to have one at every start, put it after the package line in the init file: (load-package \"themes\" :source \"https://github.com/tuatara-editor/tuatara-themes\") (load-theme 'catppuccin-mocha)","01-what-themes-is#a-light-and-a-dark-theme":"1.2 a light and a dark theme chapter 4 says how to name a light and a dark theme as a pair, which toggle-light-dark-theme switches between and the window follows with the desktop's style. your own set-face lines in the init file stay on top of any theme.","02-what-a-theme-covers":" what a theme covers which faces a theme colours, where the syntax colours come from, and how the contrast is checked.","02-what-a-theme-covers#the-faces":"2.1 the faces every theme is made for the faces that tuatara's own ao-dark theme colours, so no face is left in the colours of another theme. that is text, the mode line, selections, searches, completion, lists, diffs, diagnostics, org, the calendar and every syntax face. a theme is a palette, as its project publishes it, and the roles that tuatara's faces take from it. a role the theme does not name is made from the roles it does. shades that the projects do not publish, such as the ground of an added line, are mixed from the theme's own colours.","02-what-a-theme-covers#the-syntax-colours":"2.2 the syntax colours they follow each project's own editor port: catppuccin, rose pine and kanagawa: the neovim themes; dracula, nord, one dark, solarized and everforest: the vim ones; tokyo night and ayu: the vs code themes; iroaseta: its helix theme; the mgem themes: tuatara's own ao-dark and ao-light . the computers and terminals of the retro themes had no syntax colours, so those are this package's own choice from each machine's colours.","02-what-a-theme-covers#the-contrast":"2.3 the contrast each theme is checked for contrast by wcag's formula. text, links, the selection, the mode line and the search highlight read at 4.5:1 or more. line numbers, the syntax colours and the smaller marks read at 3:1 or more, and so do comments, with eight exceptions. a colour that falls short in its project's palette is moved toward white or black, no further than it needs, so that it keeps its hue. eight themes, of six projects, keep their project's quiet comments: solarized dark and light, tokyo night and tokyo night light, everforest light, ayu light, one dark and nord. those stay as they are, only lifted to 2.5:1 where the project's own is lower. the package's test asks for 3:1 of every other theme's comments, and lists these eight by name.","02-what-a-theme-covers#two-choices-in-solarized":"2.4 two choices in solarized solarized uses its original green ( #859900 ), as the palette table in its repository gives it, not the brighter one the vim port tries. solarized's text is its emphasised colour ( base1 on dark, base01 on light), since its body colour reads at only 4.1:1.","02-what-a-theme-covers#the-commodore-themes":"2.5 the commodore themes commodore-64 is light blue on blue and commodore-128 light green on dark grey, as the machines start, the latter in 40 columns. the mode line is in the colour of the screen's border, and selections are in reverse video. the commodore 64's light blue reads at only 2.2:1 on its blue, so text is a paler shade of it.","02-what-a-theme-covers#the-other-retro-themes":"2.6 the other retro themes each takes the screen a machine shows as it starts, or the window its users read text in, and uses the machine's own colours for the rest. amiga-500 is white on the blue of workbench 1.3, its screen title bar in the mode line. selections are orange on black, as the amiga inverted the blue. amiga-1200 is black on the grey of workbench 3, with its blue for selections. atari-st is black on the white of a desktop window, with the green desktop in the mode line and selections in reverse video. zx-spectrum is black ink on white paper, the mode line in the black of the spectrum 128's menu bar, and selections in reverse video. ibm-3270 is the green on black of the 3279 display. the 3270 showed fields that could not be typed into in blue and white: comments here are blue and keywords white. dec-vt52 is white phosphor on black. the vt52 had one colour, so this theme has only shades of it. diffs and errors are told apart by brightness alone. risc-os is black on the white of an edit window, the cream title bar of the window with the caret in the mode line, and the red caret as the cursor. pure blue and some greens and yellows read too faintly on these grounds, so they are moved toward white or black as the other palettes' colours are.","02-what-a-theme-covers#the-mgem-themes":"2.7 the mgem themes these go with the four colour schemes of the mgem desktop: green, clay, mono and night. each is tuatara's own ao-light or ao-dark with its blue taken out of the interface and the desktop's colour put in. the background is the one the ao theme has. the mode line is in the desktop's own colour, and the current line, the completions and the other matches of a search are tints of it. headings, prompts and the names of groups in lists are in shades of it dark or light enough to read. the cursor and the number of the current line are in the colour of the border the desktop draws round the window in focus. code is coloured as in the ao themes, in the hues of the desktop's scheme, so strings stay blue. an org todo is green, but orange in the green themes, where the headings are green.","02-what-a-theme-covers#your-own-changes":"2.8 your own changes any set-face line in the init file stays on top of the theme. to see which faces exist and how a theme draws them, use m-x list-faces .","03-where-the-palettes-come-from":" where the palettes come from the repository and commit each palette was read from, and the licences. each palette is read from the project's own repository at the commit named in the table. every project in it publishes its palette under the mit licence, and the notices are in the notice file at the top of the package's repository. iroaseta is by the author of this package. it is under this package's licence here. so are the mgem themes, whose palettes are those of the author's desktop and are published nowhere else; the headings' shades were made for this package. the colours of the old computers and terminals come from no repository and have sections of their own below. theme repository commit licence catppuccin catppuccin/palette ( palette.json ), syntax from catppuccin/nvim 07d02aa110ef9eb7e7427afca5c73ba9cf7f8ebd , edefef779ab08ce1a4a404713e3012b0d202bd35 mit, license , license.md dracula dracula/vim ( autoload/dracula.vim ) c689958744a93851b870e17ede7e9cbd28bc7cf8 mit, license nord nordtheme/vim ( colors/nord.vim ) f13f5dfbb784deddbc1d8195f34dfd9ec73e2295 mit, license one dark joshdick/onedark.vim ( autoload/onedark.vim ) 47bec7a6196a843dad195d2666c3ac84c6e80c78 mit, license solarized altercation/vim-colors-solarized ( colors/solarized.vim ), licence from altercation/solarized 528a59f26d12278698bb946f8fb82a63711eec21 , 62f656a02f93c5190a8753159e34b385588d5ff3 mit, license tokyo night enkia/tokyo-night-vscode-theme ( themes/*.json ) 7c0f11eaef322f293621ca7befe462214b7ea468 mit, license.txt rose pine rose-pine/neovim ( lua/rose-pine/palette.lua ) ff483051a47e27d84bdef47703538df1ed9f4a47 mit, license everforest sainnhe/everforest ( autoload/everforest.vim ) 85a86eb62409e3ec88713bff3d1b9d7374e112e4 mit, license kanagawa rebelot/kanagawa.nvim ( lua/kanagawa/colors.lua ) bb85e4bfc8d89b0e62c8fa53ccdd13d12e2f77b3 mit, license ayu ayu-theme/ayu-colors ( themes/*.yaml ), syntax from ayu-theme/vscode-ayu ( ayu-*.json ) c6e86054896ef10c69ba899dc11fdad0e004d4d3 , 605c9c8504682854d77adc0b630742182a86676b mit, license , license iroaseta helix-editor/helix ( runtime/themes/iroaseta.toml ) e22bbf5489ba95b643b9751038046d736aa92ad1 by the author of this package, gpl-3.0-or-later here","03-where-the-palettes-come-from#the-commodore-colours":"3.1 the commodore colours the commodore 64 and 128 have no palette file: their video chip, the vic-ii, puts out a television signal. the sixteen colours here are worked out for this package from that signal, and are under its licence. the brightness steps and hue angles are those philip \"pepto\" timmermann measured and describes in his article on the chip's colours . brightness, y, is the step times 255/32. the steps are 0 for black; 8 for blue and brown; 10 for red and dark grey; 12 for purple and orange; 15 for grey and light blue; 16 for green and light red; 20 for cyan and light grey; 24 for yellow and light green; 32 for white. the hue angle is 11.25 degrees and 22.5 more for each step: 2 for purple; 4 for red and light red; 5 for orange; 6 for brown; 7 for yellow; 10 for green and light green; 12 for cyan; 15 for blue and light blue. u and v are 48 times the cosine and the sine of the angle, and 0 for black, white and the greys. red is y + 1.140 v, green is y - 0.395 u - 0.581 v and blue is y + 2.032 u, each rounded and kept between 0 and 255. other programs show somewhat different shades, as television sets did.","03-where-the-palettes-come-from#the-colours-of-the-other-old-machines":"3.2 the colours of the other old machines these machines set their colours as levels of red, green and blue, or by turning each gun of the tube on or off, so the colours here are those levels written out. they are under this package's licence. where a machine has fewer colours than a theme needs, the others are this package's own, and are said to be below. amiga: the colour registers take four bits for each of red, green and blue, so a level of n is n times 17. workbench 1.3 starts with blue 05a , white fff , black 002 and orange f80 ; workbench 3 with grey aaa , black 000 , white fff and blue 68b . the other colours of amiga-500 and amiga-1200 are this package's own, in the same steps. atari st: the colour registers take three bits for each, so a level of n is n times 255/7, rounded. the desktop's sixteen colours at start are white 777 , red 700 , green 070 , yellow 770 , blue 007 , magenta 707 , cyan 077 , light grey 555 , dark grey 333 , the light red, green, yellow, blue, magenta and cyan 733 , 373 , 773 , 337 , 737 and 377 , and black 000 . zx spectrum: each of its eight colours is a set of guns on, at a normal level or, with bright, full on. machines and emulators differ on the normal level; this package takes d7 of ff , as many emulators do. ibm 3270: the 3270 data stream names seven colours, blue, red, pink, green, turquoise, yellow and white, which the 3279 display drew with one or more of its guns full on. they are those guns written out. dec vt52: one colour, the white of its phosphor. the shade, a bluish white #e4ecff , is this package's choice, and the dimmer shades are it mixed with black. risc os: the desktop's sixteen standard colours are white, six greys from #dddddd to #333333 in even steps, black, dark blue #004499 , yellow #eeee00 , green #00cc00 , red #dd0000 , cream #eeeebb , dark green #558800 , orange #ffbb00 and light blue #00bbff .","03-where-the-palettes-come-from#not-included":"3.3 not included gruvbox is not here. its repository ( morhetz/gruvbox ) has no licence file, only a line in its readme that says mit/x11, with no copyright notice to keep with copies.","04-choosing-and-pairing-themes":" choosing and pairing themes the editor's commands and settings that choose and pair themes. the package adds themes and nothing else: it has no command or setting of its own. these belong to tuatara and work with every theme, these included. tuatara's own manual describes them in the chapter on packages.","04-choosing-and-pairing-themes#choosing-a-theme":"4.1 choosing a theme m-x load-theme lists every theme, with a description beside each, and applies the one you choose. called from the init file after the package line, as (load-theme 'name) , it applies the theme at every start.","04-choosing-and-pairing-themes#pairing-a-light-and-a-dark-theme":"4.2 pairing a light and a dark theme m-x toggle-light-dark-theme switches between a light and a dark theme. the settings name the pair. if the window follows the desktop's light or dark style, these are the two it switches between: *light-theme* and *dark-theme* , which are tuatara's own two themes until you set them. (setf *dark-theme* 'tokyo-night *light-theme* 'tokyo-night-light) the mgem themes come in such pairs: mgem-green-dark and mgem-green-light , and the same for clay, mono and night."};
// The manual's pages: filter the contents column to the headings whose title or
// text holds what is typed in its box, and change between light and dark
// colours (the choice kept in this browser for the next page). The entry for
// the part being read is marked as the page scrolls. The text of
// every section comes before this script, in window.tuataraManualText, made
// when the manual is built. Links are left alone. No address is ever loaded.
(function () {
  var root = document.documentElement;
  var key = "tuatara-manual-theme";
  var saved = null;
  try { saved = window.localStorage.getItem(key); } catch (e) { saved = null; }
  if (saved === "light" || saved === "dark") { root.setAttribute("data-theme", saved); }

  function dark() {
    var chosen = root.getAttribute("data-theme");
    if (chosen) { return chosen === "dark"; }
    return Boolean(window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches);
  }

  var button = document.querySelector("button.theme");
  if (button) {
    var label = function () {
      button.textContent = dark() ? "Light" : "Dark";
      button.setAttribute("aria-label", dark() ? "Use light colours" : "Use dark colours");
    };
    button.hidden = false;
    label();
    button.addEventListener("click", function () {
      var next = dark() ? "light" : "dark";
      root.setAttribute("data-theme", next);
      try { window.localStorage.setItem(key, next); } catch (e) { /* kept for this page only */ }
      label();
    });
  }

  var nav = document.querySelector("nav.toc");
  var box = nav && nav.querySelector("input");
  if (!box) { return; }
  var texts = window.tuataraManualText || {};

  // The key of a section in the text: a chapter's page name without its
  // ending, then # and the heading's id. On the page of every chapter the
  // links are "10-directories.html#marks", on the whole manual "#10-directories--marks".
  function keyOf(href) {
    var parts = /^#?([0-9]+-[^#.]*?)(?:\.html)?(?:(?:#|--)(.*))?$/.exec(href || "");
    if (!parts) { return null; }
    return parts[2] ? parts[1] + "#" + parts[2] : parts[1];
  }

  // Show ITEM when its title or text holds WORDS, or any entry under it does.
  function show(item, words) {
    var link = item.querySelector(":scope > a");
    var title = link ? link.textContent.toLowerCase() : "";
    var text = (link && texts[keyOf(link.getAttribute("href"))]) || "";
    var hit = words === "" || title.indexOf(words) !== -1 || text.indexOf(words) !== -1;
    item.querySelectorAll(":scope > ol > li").forEach(function (inner) {
      if (show(inner, words)) { hit = true; }
    });
    item.classList.toggle("hidden", !hit);
    return hit;
  }

  box.addEventListener("input", function () {
    var words = box.value.trim().toLowerCase().replace(/\s+/g, " ");
    nav.classList.toggle("filtering", words !== "");
    nav.querySelectorAll("ol.chapters > li").forEach(function (item) { show(item, words); });
  });

  // The entry of the column for the part being read is marked, following as
  // the page is scrolled: the last heading that has reached the middle of
  // the window, and the entries it is under, so a section folded out of sight
  // leaves the section holding it marked. On the whole manual, where no chapter is marked as the one
  // shown, its chapter is unfolded too.
  var whole = !nav.querySelector("li.here");
  var here = location.pathname;
  var marks = [];
  nav.querySelectorAll("ol.chapters a").forEach(function (link) {
    var url = new URL(link.href, location.href);
    if (url.pathname !== here) { return; }
    var target = url.hash ? document.getElementById(decodeURIComponent(url.hash.slice(1)))
                          : document.querySelector("main h1");
    if (target) { marks.push({ link: link, target: target, top: 0 }); }
  });
  if (marks.length === 0) { return; }
  var marked = null;

  function measure() {
    marks.forEach(function (mark) { mark.top = mark.target.getBoundingClientRect().top + window.scrollY; });
    marks.sort(function (a, b) { return a.top - b.top; });
  }

  // Mark or unmark the entry of MARK and every entry it is under.
  function light(mark, on) {
    for (var item = mark.link.closest("li"); item && nav.contains(item); item = item.parentElement.closest("li")) {
      item.querySelector(":scope > a").classList.toggle("in-view", on);
    }
  }

  // Keep LINK in view in whichever part of the column scrolls.
  function reveal(link) {
    [nav, nav.querySelector("ol.chapters")].forEach(function (box) {
      if (!box || box.scrollHeight <= box.clientHeight) { return; }
      var outer = box.getBoundingClientRect();
      var inner = link.getBoundingClientRect();
      if (inner.top < outer.top) { box.scrollTop -= outer.top - inner.top + 24; }
      else if (inner.bottom > outer.bottom) { box.scrollTop += inner.bottom - outer.bottom + 24; }
    });
  }

  // Mark the entry of the last heading at or above the middle of the
  // window, the first when none is: a search in the measured places, the
  // page changed only when the entry is another.
  function follow() {
    var line = window.scrollY + window.innerHeight / 2;
    var low = 0, high = marks.length - 1, found = marks[0];
    while (low <= high) {
      var middle = (low + high) >> 1;
      if (marks[middle].top <= line) { found = marks[middle]; low = middle + 1; } else { high = middle - 1; }
    }
    if (found === marked) { return; }
    if (marked) { light(marked, false); }
    marked = found;
    light(marked, true);
    if (whole) {
      var chapter = marked.link.closest("ol.chapters > li");
      nav.querySelectorAll("ol.chapters > li.here").forEach(function (item) {
        if (item !== chapter) { item.classList.remove("here"); }
      });
      if (chapter) { chapter.classList.add("here"); }
    }
    reveal(marked.link);
  }

  // Measure again when pictures have loaded or the window changed size.
  function again() {
    measure();
    if (marked) { light(marked, false); }
    marked = null;
    follow();
  }

  measure();
  follow();
  window.addEventListener("scroll", follow, { passive: true });
  window.addEventListener("resize", again);
  window.addEventListener("load", again);
}());
