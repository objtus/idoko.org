/** idoko.org 上の charamake 用。100%health の main.js のうちフッター周りだけ。 */
(function () {
  "use strict";

  var FOOTER_URL = "/18/site/footer-idoko.html";

  function scrollTop() {
    var wrapper = document.querySelector("#wrapper") || document.documentElement;
    wrapper.scrollTo({ top: 0, behavior: "smooth" });
  }

  function initFooterUi() {
    document.querySelectorAll("#back_to_top, #logo_to_top").forEach(function (btn) {
      btn.addEventListener("click", scrollTop);
    });

    var msg = document.getElementById("random-msg");
    if (msg && !msg.dataset.initialized) {
      msg.dataset.initialized = "true";
      var hour = new Date().getHours();
      var messages =
        hour >= 6 && hour < 18
          ? ["♪", "♥", "♫", "☀", "☁"]
          : ["☽", "♢", "◍", "☾", "☆", "✧"];
      msg.textContent = messages[Math.floor(Math.random() * messages.length)];
      msg.style.cursor = "pointer";
      msg.addEventListener("click", function () {
        msg.textContent = messages[Math.floor(Math.random() * messages.length)];
      });
    }
  }

  function loadFooter() {
    var host = document.getElementById("footerhtml");
    if (!host) return;

    fetch(FOOTER_URL)
      .then(function (res) {
        if (!res.ok) throw new Error("footer");
        return res.text();
      })
      .then(function (html) {
        host.innerHTML = html;
        initFooterUi();
      })
      .catch(function () {
        host.innerHTML =
          '<p><a href="/18/">18+</a> · <a href="https://yuinoid.neocities.org/">100%health</a></p>';
      });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", loadFooter);
  } else {
    loadFooter();
  }
})();