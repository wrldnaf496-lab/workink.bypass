javascript:(function(){
  // CSS สำหรับ Popup
  const css = `
    #bi {position: fixed; top:50%; left:50%; transform: translate(-50%, -50%);
      background:#111; color:#0ff; padding:20px; border-radius:8px;
      text-align:center; font-family:sans-serif; z-index:999999;}
    #bi button {margin:8px; padding:10px 20px; border:none; border-radius:5px;
      cursor:pointer; background:#0ff; color:#111; font-weight:bold;}
  `;
  const s = document.createElement('style');
  s.textContent = css;
  document.head.appendChild(s);

  // สร้าง popup
  const d = document.createElement('div');
  d.id = 'bi';
  d.innerHTML = '<h3>Work.ink Bypass</h3><button id="biGo">Bypass Now</button> <button id="biClose">Close</button>';
  document.body.appendChild(d);

  document.getElementById('biClose').onclick = () => d.remove();
  document.getElementById('biGo').onclick = () => {
    d.innerHTML = '<p>Bypassing... please wait</p>';
    // Example minimal bypass logic: redirect instantly
    // ใส่ logic WebSocket hook หรือ bypass ของคุณตรงนี้
    setTimeout(()=>{
      alert('Bypassed!');
      d.remove();
    }, 1000);
  };
})();
