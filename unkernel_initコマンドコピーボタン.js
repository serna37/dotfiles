// ==UserScript==
// @name         unkernel.dev「Copy init.sh」ボタン
// @namespace    http://tampermonkey.net/
// @version      1.1
// @description  画面のボタン押下で dotfilesコマンドをコピーする（ドラッグ移動・位置保存対応）
// @match        https://unkernel.dev/*
// @grant        GM_setClipboard
// @grant        GM_setValue
// @grant        GM_getValue
// @run-at       document-idle
// ==/UserScript==

(function () {
  'use strict';

  const COMMAND_TO_COPY =
    'curl -fSsL https://raw.githubusercontent.com/serna37/dotfiles/main/install.sh | sh';
  const BUTTON_ID = 'tm-copy-init-sh-btn';
  const STORAGE_KEY = 'tm_copy_init_sh_btn_pos_v1';
  const DRAG_THRESHOLD = 4; // 4px 以上動いたらドラッグ扱い

  function loadPosition() {
    try {
      if (typeof GM_getValue === 'function') {
        const raw = GM_getValue(STORAGE_KEY, null);
        if (!raw) return null;
        return typeof raw === 'string' ? JSON.parse(raw) : raw;
      }
      const raw = localStorage.getItem(STORAGE_KEY);
      return raw ? JSON.parse(raw) : null;
    } catch (_) {
      return null;
    }
  }

  function savePosition(pos) {
    try {
      const value = JSON.stringify(pos);
      if (typeof GM_setValue === 'function') {
        GM_setValue(STORAGE_KEY, value);
        return;
      }
      localStorage.setItem(STORAGE_KEY, value);
    } catch (_) {
      // 保存失敗時は無視
    }
  }

  function clampPosition(left, top, btn) {
    const margin = 8;
    const rect = btn.getBoundingClientRect();
    const width = rect.width || btn.offsetWidth || 120;
    const height = rect.height || btn.offsetHeight || 38;
    const maxLeft = Math.max(margin, window.innerWidth - width - margin);
    const maxTop = Math.max(margin, window.innerHeight - height - margin);

    return {
      left: Math.min(Math.max(margin, left), maxLeft),
      top: Math.min(Math.max(margin, top), maxTop),
    };
  }

  function applyPosition(btn, pos) {
    const clamped = clampPosition(pos.left, pos.top, btn);
    btn.style.left = `${clamped.left}px`;
    btn.style.top = `${clamped.top}px`;
    btn.style.right = 'auto';
    btn.style.bottom = 'auto';
    return clamped;
  }

  async function copyText(text) {
    // 1. Tampermonkey の GM_setClipboard を優先利用
    if (typeof GM_setClipboard === 'function') {
      try {
        GM_setClipboard(text, { type: 'text', mimetype: 'text/plain' });
        return true;
      } catch (_) {
        // フォールバックへ進む
      }
    }

    // 2. Clipboard API を試行
    if (navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
      try {
        await navigator.clipboard.writeText(text);
        return true;
      } catch (_) {
        // フォールバックへ進む
      }
    }

    // 3. 一時 textarea + execCommand フォールバック
    try {
      const textarea = document.createElement('textarea');
      textarea.value = text;
      textarea.setAttribute('readonly', '');
      textarea.style.position = 'fixed';
      textarea.style.top = '-9999px';
      document.body.appendChild(textarea);
      textarea.select();
      const ok = document.execCommand('copy');
      document.body.removeChild(textarea);
      return ok;
    } catch (_) {
      return false;
    }
  }

  function createButton() {
    if (document.getElementById(BUTTON_ID)) return;
    if (!document.body) return;

    const btn = document.createElement('button');
    btn.id = BUTTON_ID;
    btn.type = 'button';
    btn.textContent = 'Copy dotfiles';
    btn.title = `${COMMAND_TO_COPY}\n（ドラッグで移動可能）`;

    Object.assign(btn.style, {
      position: 'fixed',
      right: '20px',
      bottom: '20px',
      zIndex: '2147483647',
      padding: '10px 14px',
      fontSize: '13px',
      fontFamily: 'ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace',
      fontWeight: '600',
      color: '#ffffff',
      backgroundColor: '#18181b',
      border: '1px solid #3f3f46',
      borderRadius: '8px',
      boxShadow: '0 4px 12px rgba(0, 0, 0, 0.25)',
      cursor: 'grab',
      userSelect: 'none',
      touchAction: 'none',
      transition: 'transform 0.12s ease, background-color 0.15s ease, border-color 0.15s ease',
    });

    document.body.appendChild(btn);

    // 保存済みの位置があれば復元
    const savedPos = loadPosition();
    if (savedPos && typeof savedPos.left === 'number' && typeof savedPos.top === 'number') {
      applyPosition(btn, savedPos);
    }

    let isPointerDown = false;
    let isDragging = false;
    let suppressClick = false;
    let startX = 0;
    let startY = 0;
    let offsetX = 0;
    let offsetY = 0;

    btn.addEventListener('pointerdown', (e) => {
      // 左クリックまたはタッチのみ対象
      if (e.pointerType === 'mouse' && e.button !== 0) return;

      const rect = btn.getBoundingClientRect();
      isPointerDown = true;
      isDragging = false;
      suppressClick = false;
      startX = e.clientX;
      startY = e.clientY;
      offsetX = e.clientX - rect.left;
      offsetY = e.clientY - rect.top;

      btn.setPointerCapture(e.pointerId);
      btn.style.cursor = 'grabbing';
      btn.style.transition = 'none';
    });

    btn.addEventListener('pointermove', (e) => {
      if (!isPointerDown) return;

      const dx = e.clientX - startX;
      const dy = e.clientY - startY;

      if (!isDragging && Math.hypot(dx, dy) >= DRAG_THRESHOLD) {
        isDragging = true;
        suppressClick = true;
      }

      if (isDragging) {
        applyPosition(btn, {
          left: e.clientX - offsetX,
          top: e.clientY - offsetY,
        });
      }
    });

    const finishPointer = (e) => {
      if (!isPointerDown) return;

      isPointerDown = false;
      btn.style.cursor = 'grab';
      btn.style.transition =
        'transform 0.12s ease, background-color 0.15s ease, border-color 0.15s ease';

      if (btn.hasPointerCapture && btn.hasPointerCapture(e.pointerId)) {
        btn.releasePointerCapture(e.pointerId);
      }

      if (isDragging) {
        const rect = btn.getBoundingClientRect();
        const clamped = applyPosition(btn, { left: rect.left, top: rect.top });
        savePosition(clamped);
        isDragging = false;
      }
    };

    btn.addEventListener('pointerup', finishPointer);
    btn.addEventListener('pointercancel', finishPointer);

    // ドラッグ直後のクリックイベントをキャンセル
    btn.addEventListener(
      'click',
      (e) => {
        if (suppressClick) {
          e.preventDefault();
          e.stopImmediatePropagation();
          suppressClick = false;
          return;
        }
      },
      true
    );

    btn.addEventListener('mouseenter', () => {
      if (!isDragging) {
        btn.style.backgroundColor = '#27272a';
        btn.style.transform = 'translateY(-1px)';
      }
    });

    btn.addEventListener('mouseleave', () => {
      if (btn.dataset.state !== 'copied') {
        btn.style.backgroundColor = '#18181b';
      }
      btn.style.transform = 'translateY(0)';
    });

    let resetTimer = null;

    btn.addEventListener('click', async () => {
      const copied = await copyText(COMMAND_TO_COPY);
      clearTimeout(resetTimer);

      if (copied) {
        btn.dataset.state = 'copied';
        btn.textContent = 'Copied!';
        btn.style.backgroundColor = '#15803d';
        btn.style.borderColor = '#22c55e';
      } else {
        btn.dataset.state = 'error';
        btn.textContent = 'Copy failed';
        btn.style.backgroundColor = '#b91c1c';
        btn.style.borderColor = '#ef4444';
      }

      resetTimer = setTimeout(() => {
        btn.dataset.state = '';
        btn.textContent = 'Copy init.sh';
        btn.style.backgroundColor = '#18181b';
        btn.style.borderColor = '#3f3f46';
      }, 1800);
    });

    // ウィンドウリサイズ時に画面外へはみ出さないよう補正
    window.addEventListener('resize', () => {
      const current = loadPosition();
      if (current && typeof current.left === 'number' && typeof current.top === 'number') {
        const clamped = applyPosition(btn, current);
        savePosition(clamped);
      }
    });
  }

  createButton();

  // SPA 等で body が差し替わった場合でもボタンを維持する
  const observer = new MutationObserver(() => {
    if (!document.getElementById(BUTTON_ID)) {
      createButton();
    }
  });

  observer.observe(document.documentElement, {
    childList: true,
    subtree: true,
  });
})();
