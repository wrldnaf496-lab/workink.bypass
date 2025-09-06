javascript:(function () {
    // ถ้ามี UI อยู่แล้วไม่ต้องสร้างซ้ำ
    if (document.getElementById("scriptLoaderUI")) {
        document.getElementById("scriptLoaderUI").remove();
    }

    // สร้างกล่อง UI
    const box = document.createElement("div");
    box.id = "scriptLoaderUI";
    box.style.cssText = `
        position:fixed;
        top:10%;
        left:50%;
        transform:translateX(-50%);
        width:400px;
        background:#111;
        color:#eee;
        border:2px solid #47f;
        border-radius:8px;
        padding:15px;
        z-index:999999;
        font-family:monospace;
        box-shadow:0 0 15px #000;
    `;

    box.innerHTML = `
        <h3 style="margin:0 0 10px 0;text-align:center;">🔥 Script Loader 🔥</h3>
        <input type="text" id="scriptName" placeholder="Script Name" 
            style="width:100%;padding:5px;margin-bottom:10px;">
        <input type="text" id="scriptURL" placeholder="https://example.com/script.js"
            style="width:100%;padding:5px;margin-bottom:10px;">
        <button id="runBtn" style="width:100%;padding:8px;background:#47f;color:#fff;border:none;cursor:pointer;">
            ▶ Run Script
        </button>
        <button id="closeBtn" style="width:100%;margin-top:8px;padding:8px;background:#444;color:#fff;border:none;cursor:pointer;">
            ❌ Close
        </button>
        <pre id="output" style="margin-top:10px;font-size:12px;max-height:150px;overflow:auto;background:#222;padding:8px;border-radius:4px;"></pre>
    `;

    document.body.appendChild(box);

    const runBtn = document.getElementById("runBtn");
    const closeBtn = document.getElementById("closeBtn");
    const output = document.getElementById("output");

    runBtn.onclick = async () => {
        const url = document.getElementById("scriptURL").value.trim();
        const name = document.getElementById("scriptName").value.trim() || "CustomScript";

        if (!url.match(/^https?:\/\/.+\.js$/)) {
            output.textContent = "❌ Invalid script URL";
            return;
        }

        try {
            output.textContent = `⏳ Fetching ${url} ...`;
            const res = await fetch(url);
            const code = await res.text();
            new Function(code)(); // bypass CSP ด้วยการ eval function
            output.textContent = `✅ Loaded [${name}] from ${url}`;
        } catch (err) {
            output.textContent = "❌ Error: " + err.message;
        }
    };

    closeBtn.onclick = () => box.remove();
})();
