// ==UserScript==
// @name         GCE Custom SSH Copy Button (List + Detail)
// @namespace    http://tampermonkey.net/
// @version      0.5.0
// @description  Add custom gcloud compute ssh copy buttons on GCE VM list rows and detail page
// @match        https://console.cloud.google.com/compute/*
// @grant        GM_setClipboard
// ==/UserScript==

(function () {
  'use strict';

  const CONFIG = {
    sshUser: 'g37serna37serna37serna',
    useTunnelThroughIap: false,
    extraFlags: '',
    listButtonLabel: 'SSH',
    detailButtonLabel: 'Copy Custom SSH'
  };

  function collectRoots() {
    const roots = [document];
    const queue = [document];
    const seen = new Set([document]);

    while (queue.length) {
      const cur = queue.shift();
      const els = cur.querySelectorAll ? cur.querySelectorAll('*') : [];
      for (const el of els) {
        if (el.shadowRoot && !seen.has(el.shadowRoot)) {
          seen.add(el.shadowRoot);
          roots.push(el.shadowRoot);
          queue.push(el.shadowRoot);
        }
      }
    }
    return roots;
  }

  function queryAllDeep(selector, root = null) {
    const targets = root ? [root] : collectRoots();
    const out = [];
    for (const r of targets) {
      if (r.querySelectorAll) out.push(...r.querySelectorAll(selector));
    }
    return out;
  }

  function getProjectId() {
    const qp = new URLSearchParams(window.location.search).get('project');
    if (qp) return qp;

    const projEl = queryAllDeep('[data-project-id], .cfc-project-selector-label')[0];
    return projEl?.getAttribute('data-project-id') || projEl?.textContent?.trim() || '';
  }

  function buildCommand({ user, instance, zone, project }) {
    const parts = ['gcloud compute ssh'];
    if (user) {
      parts.push(`${user}@"${instance}"`);
    } else {
      parts.push(`"${instance}"`);
    }
    if (zone) parts.push(`--zone "${zone}"`);
    if (project) parts.push(`--project "${project}"`);
    if (CONFIG.useTunnelThroughIap) parts.push('--tunnel-through-iap');
    if (CONFIG.extraFlags.trim()) parts.push(CONFIG.extraFlags.trim());
    return parts.join(' ');
  }

  async function copyText(text) {
    if (typeof GM_setClipboard === 'function') {
      GM_setClipboard(text, 'text');
      return;
    }
    await navigator.clipboard.writeText(text);
  }

  function createCopyButton(label, getInfoFn, compact = false) {
    const btn = document.createElement('button');
    btn.type = 'button';
    btn.textContent = label;
    btn.style.cssText = [
      compact
        ? 'margin-left: 8px; padding: 2px 8px; font-size: 11px; vertical-align: middle;'
        : 'margin-left: 8px; padding: 6px 12px; font-size: 12px;',
      'position: relative;',
      'z-index: 5;',
      'border: 1px solid #1a73e8;',
      'border-radius: 4px;',
      'background: #1a73e8;',
      'color: #fff;',
      'font-weight: 500;',
      'cursor: pointer;',
      'white-space: nowrap;'
    ].join('');

    btn.addEventListener('click', async (ev) => {
      ev.stopPropagation();
      ev.preventDefault();

      const info = getInfoFn();
      if (!info || !info.instance) {
        alert('インスタンス情報を取得できませんでした');
        return;
      }

      const cmd = buildCommand({
        user: CONFIG.sshUser,
        project: getProjectId(),
        ...info
      });

      try {
        await copyText(cmd);
        const orig = btn.textContent;
        btn.textContent = 'Copied!';
        setTimeout(() => { btn.textContent = orig; }, 1500);
      } catch (e) {
        console.error('Copy failed:', e);
        prompt('コピーしてください:', cmd);
      }
    });

    return btn;
  }

  function extractFromRow(row) {
    const links = queryAllDeep('a[href]', row);
    for (const a of links) {
      const href = a.getAttribute('href') || '';
      const m = href.match(/\/zones\/([^/]+)\/instances\/([^/?#]+)/);
      if (m) {
        return {
          zone: decodeURIComponent(m[1]),
          instance: decodeURIComponent(m[2])
        };
      }
    }

    const text = row.innerText || row.textContent || '';
    const zoneMatch = text.match(/\b[a-z]+-[a-z]+\d+-[a-z0-9]+\b/);
    const cols = text.split('\t').map((s) => s.trim()).filter(Boolean);
    const instance = cols[0] || '';

    if (instance && zoneMatch) {
      return { zone: zoneMatch[0], instance };
    }
    return null;
  }

  function injectIntoRow(row, btn) {
    // 1. 「名前」リンクの直後に差し込む（横スクロール右端のクリップを回避）
    const nameLink = queryAllDeep('a[href*="/instancesDetail/"], a[href*="/instances/"]', row)[0];
    if (nameLink) {
      nameLink.insertAdjacentElement('afterend', btn);
      return true;
    }

    // 2. フォールバック: 末尾セル
    const cells = queryAllDeep('td, [role="gridcell"]', row);
    if (!cells.length) return false;
    const lastCell = cells[cells.length - 1];
    const existingBtn = queryAllDeep('button', lastCell)[0];
    (existingBtn ? existingBtn.parentElement : lastCell).appendChild(btn);
    return true;
  }

  function injectListButtons() {
    const rows = queryAllDeep('table tbody tr, [role="table"] [role="row"], [role="grid"] [role="row"]');
    rows.forEach((row) => {
      if (row.dataset.tmSshInjected === '1') return;
      if (queryAllDeep('th, [role="columnheader"]', row).length > 0) return;

      const info = extractFromRow(row);
      if (!info || !info.instance) return;

      const btn = createCopyButton(CONFIG.listButtonLabel, () => extractFromRow(row) || info, true);
      btn.dataset.tmSshBtn = 'row';
      btn.title = `Copy SSH for ${info.instance}`;

      if (!injectIntoRow(row, btn)) return;
      row.dataset.tmSshInjected = '1';
    });
  }

  function injectDetailButton() {
    const btnId = 'tm-custom-ssh-copy-btn';
    if (document.getElementById(btnId)) return;

    const m = window.location.pathname.match(/\/zones\/([^/]+)\/instances\/([^/]+)/);
    if (!m) return;

    const anchor =
      queryAllDeep('cfc-page-header .cfc-page-header-actions')[0] ||
      queryAllDeep('[aria-label*="SSH"]')[0]?.parentElement ||
      queryAllDeep('h1')[0]?.parentElement;
    if (!anchor) return;

    const btn = createCopyButton(
      CONFIG.detailButtonLabel,
      () => ({
        zone: decodeURIComponent(m[1]),
        instance: decodeURIComponent(m[2])
      }),
      false
    );
    btn.id = btnId;
    anchor.appendChild(btn);
  }

  const observedRoots = new WeakSet();
  let scheduled = false;

  function scheduleInject() {
    if (scheduled) return;
    scheduled = true;
    requestAnimationFrame(() => {
      scheduled = false;
      attachObserversToShadowRoots();
      injectListButtons();
      injectDetailButton();
    });
  }

  const observer = new MutationObserver(scheduleInject);

  function attachObserversToShadowRoots() {
    for (const root of collectRoots()) {
      if (observedRoots.has(root)) continue;
      observedRoots.add(root);
      const target = root === document ? document.body : root;
      if (target) {
        observer.observe(target, { childList: true, subtree: true });
      }
    }
  }

  window.addEventListener('load', scheduleInject);
  window.addEventListener('popstate', scheduleInject);
  scheduleInject();
})();
