/* ============================================================
   script-status-update.js — Mise à jour statut demande
   Chargement dynamique des statuts liés à une référence
   ============================================================ */

"use strict";

/* ── Éléments ────────────────────────────────────────────── */
const referenceInput = document.getElementById("reference");
const statusBox      = document.getElementById("statusBox");
const statusSelect   = document.getElementById("statusSelect");

let debounce = null;

/* ── Init ────────────────────────────────────────────────── */
if (referenceInput) {
    referenceInput.addEventListener("input", onReferenceInput);
    referenceInput.addEventListener("blur",  onReferenceBlur);
}

/* ── Handlers ────────────────────────────────────────────── */
function onReferenceInput() {
    clearTimeout(debounce);
    const ref = referenceInput.value.trim();

    if (ref.length === 0) {
        clearStatusUI("Saisissez une référence pour charger les statuts.");
        return;
    }

    if (ref.length < 4) {
        clearStatusUI("Continuez à saisir la référence…");
        return;
    }

    setStatusBoxState("loading", "Chargement des statuts…");
    debounce = setTimeout(() => fetchStatuses(ref), 500);
}

function onReferenceBlur() {
    if (referenceInput.value.trim() === "") {
        clearStatusUI();
    }
}

/* ── Fetch ───────────────────────────────────────────────── */
async function fetchStatuses(reference) {
    try {
        const res = await fetch(
            `${window.location.origin}/springMVC/demande-status/status/demande`,
            {
                method:  "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body:    "reference=" + encodeURIComponent(reference),
            }
        );

        if (!res.ok) throw new Error("Réponse serveur : " + res.status);

        const statuses = await res.json();

        if (!Array.isArray(statuses) || statuses.length === 0) {
            setStatusBoxState("empty", "Aucun statut trouvé pour cette demande.");
            resetSelect();
            return;
        }

        renderStatuses(statuses);

    } catch (err) {
        console.error("[fetchStatuses]", err);
        setStatusBoxState("error", "Impossible de joindre le serveur. Vérifiez votre connexion.");
        resetSelect();
    }
}

/* ── Rendu ───────────────────────────────────────────────── */
function renderStatuses(statuses) {
    /* Badges de statuts existants */
    statusBox.innerHTML = statuses
        .map(s => `
            <span class="status-chip" title="${escHtml(s.libelle)}">
                <span class="status-chip-dot"></span>
                ${escHtml(s.libelle)}
            </span>
        `)
        .join("");

    /* Options du select */
    const options = statuses
        .map(s => `<option value="${s.id}">${escHtml(s.libelle)}</option>`)
        .join("");

    statusSelect.innerHTML =
        `<option value="">— Choisir le statut à modifier —</option>` + options;
}

/* ── Helpers ─────────────────────────────────────────────── */
function setStatusBoxState(state, message) {
    const icons = {
        loading: `<span class="status-spinner" aria-hidden="true"></span>`,
        empty:   `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>`,
        error:   `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>`,
    };
    statusBox.className = "status-feedback " + state;
    statusBox.innerHTML = `${icons[state] ?? ""}${escHtml(message)}`;
    statusBox.style.display = "flex";
}

function clearStatusUI(hint) {
    statusBox.innerHTML  = hint
        ? `<span class="status-hint">${escHtml(hint)}</span>`
        : "";
    statusBox.className  = "status-feedback";
    statusBox.style.display = hint ? "flex" : "none";
    resetSelect();
}

function resetSelect() {
    statusSelect.innerHTML = `<option value="">— Choisir un statut —</option>`;
}

function escHtml(str) {
    return String(str)
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;");
}