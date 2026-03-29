<?php
require_once __DIR__ . '/config.php';
require_login();
$userId = $_SESSION['user_id'];

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;
if (!$id) {
    header('Location: dashboard.php');
    exit;
}

$stmt = $mysqli->prepare('SELECT title, data FROM sheets WHERE id = ? AND user_id = ? LIMIT 1');
$stmt->bind_param('ii', $id, $userId);
$stmt->execute();
$stmt->bind_result($title, $jsonData);
if (!$stmt->fetch()) {
    die('Spreadsheet not found or accessible.');
}
$stmt->close();

$sheetData = [];
if ($jsonData) {
    $decoded = json_decode($jsonData, true);
    if (is_array($decoded)) {
        $sheetData = $decoded;
    }
}

function getColLetter($index) {
    $letters = '';
    while ($index > 0) {
        $index--; // 1-based adjust
        $letters = chr(65 + ($index % 26)) . $letters;
        $index = intdiv($index, 26);
    }
    return $letters;
}

?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title><?= htmlspecialchars($title) ?> - Spreadsheet</title>
    <style>
        body {font-family: Arial, sans-serif; margin: 0; padding: 0;}
        #toolbar {background:#f3f4f6;display:flex;gap:8px;align-items:center;padding:8px;border-bottom:1px solid #ccc;flex-wrap:wrap;}
        #toolbar button,input,select {padding:6px 8px;}
        #spreadsheet-container {overflow:auto; height:calc(100vh - 130px); border-top:1px solid #ccc;}
        table.spreadsheet {border-collapse: collapse;min-width:100%;}
        table.spreadsheet th, table.spreadsheet td {border:1px solid #ddd;min-width:100px;vertical-align:top; padding:4px;}
        table.spreadsheet th.row-header{background:#f2f3f5; width:40px; position:sticky; left:0; z-index:2;}
        table.spreadsheet th.col-header {background:#f0f1f4; position:sticky; top:0; z-index:3;}
        table.spreadsheet td.cell {min-width:80px; max-width:140px; white-space:pre-wrap; overflow-wrap:break-word;}
        table.spreadsheet td.cell:focus {outline:2px solid #3182ce;}
        table.spreadsheet td.cell.selected {background:#d6eaff; border:2px solid #2196F3;}
        #notifications {padding:8px;color:#0b6925;}
    </style>
</head>
<body>
<div id="toolbar">
    <a href="dashboard.php">⬅ Dashboard</a>
    <label>Title <input id="sheetTitle" type="text" value="<?= htmlspecialchars($title) ?>" style="width:220px"></label>
    <button id="saveBtn">Save</button>
    <button id="autosaveToggle">Auto Save: Off</button>
    <button data-cmd="bold">B</button>
    <button data-cmd="italic">I</button>
    <button data-cmd="underline">U</button>
    <label>Font size <select id="fontSize"><option value="">-</option><option>10</option><option>12</option><option>14</option><option>16</option><option>18</option><option>20</option><option>24</option></select></label>
    <label>Text <input type="color" id="textColor"></label>
    <label>BG <input type="color" id="bgColor"></label>
    <button data-cmd="alignLeft">Left</button>
    <button data-cmd="alignCenter">Center</button>
    <button data-cmd="alignRight">Right</button>
    <button id="clearFormat">Clear Format</button>
    <button id="setMergeStart">Set Merge Start</button>
    <button id="setMergeEnd">Set Merge End</button>
    <button id="mergeCells">Merge Cells</button>
    <button id="unmergeCells">Unmerge Cells</button>
    <span id="mergeStatus"></span>
    <span id="notifications"></span>
</div>
<div id="spreadsheet-container"><table class="spreadsheet" id="sheetTable"></table></div>

<script>
const MAX_ROWS = 500;
const MAX_COLS = 50;
const sheetId = <?= json_encode($id) ?>;
let sheetData = <?= json_encode($sheetData, JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT) ?> || {};
const selected = {cell: null};
let mergeStart = null;
let mergeEnd = null;
let isSelecting = false;
let selection = {start: null, end: null};

function colLetter(idx) {
    let s='';
    while (idx>0) {
        idx--; s = String.fromCharCode(65 + (idx % 26)) + s;
        idx = Math.floor(idx/26);
    }
    return s;
}

function a1ToCoords(a1) {
    const match = /^([A-Z]+)(\d+)$/.exec(a1);
    if (!match) return null;
    const colLetters = match[1];
    const row = parseInt(match[2], 10);
    let col = 0;
    for (const ch of colLetters) {
        col = col * 26 + (ch.charCodeAt(0) - 64);
    }
    return {row, col};
}

function coordsToA1(row, col) {
    return colLetter(col) + row;
}

function rangeNormalized(a, b) {
    const A = a1ToCoords(a);
    const B = a1ToCoords(b);
    if (!A || !B) return null;
    const startRow = Math.min(A.row, B.row);
    const endRow = Math.max(A.row, B.row);
    const startCol = Math.min(A.col, B.col);
    const endCol = Math.max(A.col, B.col);
    return {startRow, endRow, startCol, endCol};
}

function updateMergeStatus() {
    const status = document.getElementById('mergeStatus');
    if (selection.start && selection.end) {
        status.textContent = `Selection: ${selection.start} to ${selection.end}`;
    } else if (mergeStart && mergeEnd) {
        status.textContent = `Merge range: ${mergeStart} to ${mergeEnd}`;
    } else if (mergeStart) {
        status.textContent = `Selected start: ${mergeStart}`;
    } else {
        status.textContent = '';
    }
}

function clearVisualSelection() {
    document.querySelectorAll('#sheetTable td.cell.selected').forEach(td => td.classList.remove('selected'));
}

function updateVisualSelection() {
    clearVisualSelection();
    if (!selection.start || !selection.end) return;
    const rn = rangeNormalized(selection.start, selection.end);
    if (!rn) return;
    for (let row = rn.startRow; row <= rn.endRow; row++) {
        for (let col = rn.startCol; col <= rn.endCol; col++) {
            const key = coordsToA1(row, col);
            const td = document.querySelector(`#sheetTable td.cell[data-cell='${key}']`);
            if (td) td.classList.add('selected');
        }
    }
}

function setSelectionRange(a1start, a1end) {
    selection.start = a1start;
    selection.end = a1end;
    updateMergeStatus();
    updateVisualSelection();
}

function applyMergeRanges() {
    const ranges = sheetData._mergeRanges || [];
    ranges.forEach(r => {
        const rn = rangeNormalized(r.start, r.end);
        if (!rn) return;
        for (let row = rn.startRow; row <= rn.endRow; row++) {
            for (let col = rn.startCol; col <= rn.endCol; col++) {
                const key = coordsToA1(row, col);
                const td = document.querySelector(`#sheetTable td.cell[data-cell='${key}']`);
                if (!td) continue;
                if (row===rn.startRow && col===rn.startCol) {
                    td.rowSpan = rn.endRow - rn.startRow + 1;
                    td.colSpan = rn.endCol - rn.startCol + 1;
                    td.dataset.mergeRoot = 'true';
                } else {
                    td.style.display = 'none';
                    td.contentEditable = 'false';
                    td.dataset.merged = 'true';
                }
            }
        }
    });
}


function applyCellStyle(cell, entry) {
    if (!entry) return;
    if (entry.value !== undefined) cell.textContent = entry.value;
    if (entry.style) {
        Object.entries(entry.style).forEach(([k,v]) => cell.style[k] = v);
    }
}

function buildSheet() {
    const table = document.getElementById('sheetTable');
    table.innerHTML = '';
    const thead = document.createElement('thead');
    const headerRow = document.createElement('tr');
    const emptyTh = document.createElement('th');
    emptyTh.className='row-header';
    headerRow.appendChild(emptyTh);
    for (let c=1; c<=MAX_COLS; c++) {
        const th = document.createElement('th');
        th.className='col-header';
        th.textContent = colLetter(c);
        headerRow.appendChild(th);
    }
    thead.appendChild(headerRow);
    table.appendChild(thead);

    const tbody = document.createElement('tbody');
    for (let r=1; r<=MAX_ROWS; r++) {
        const tr = document.createElement('tr');
        const rowHeader = document.createElement('th');
        rowHeader.className='row-header';
        rowHeader.textContent = r;
        tr.appendChild(rowHeader);
        for (let c=1; c<=MAX_COLS; c++) {
            const td = document.createElement('td');
            td.className='cell';
            td.setAttribute('contenteditable','true');
            const key = colLetter(c)+r;
            td.dataset.cell = key;
            const entry = sheetData[key];
            if (entry) {
                applyCellStyle(td, entry);
            }
            td.addEventListener('focus', () => selected.cell = td);
            td.addEventListener('mousedown', e => {
                if (td.dataset.merged === 'true') return;
                selected.cell = td;
                isSelecting = true;
                selection.start = key;
                selection.end = key;
                updateMergeStatus();
                updateVisualSelection();
                e.preventDefault();
            });
            td.addEventListener('mouseover', () => {
                if (!isSelecting || td.dataset.merged === 'true') return;
                selection.end = key;
                updateMergeStatus();
                updateVisualSelection();
            });
            td.addEventListener('mouseup', () => {
                if (!isSelecting || td.dataset.merged === 'true') return;
                selection.end = key;
                isSelecting = false;
                updateMergeStatus();
                updateVisualSelection();
            });
            td.addEventListener('blur', () => {
                if (td.dataset.merged === 'true') return;
                const k = td.dataset.cell;
                const val = td.textContent;
                if (!sheetData[k]) sheetData[k] = {value:'', style:{}};
                sheetData[k].value = val;
                if (!val && Object.keys(sheetData[k].style||{}).length===0) delete sheetData[k];
            });
            tr.appendChild(td);
        }
        tbody.appendChild(tr);
    }
    table.appendChild(tbody);
    applyMergeRanges();
}

function showNotification(msg, isError=false) {
    const el = document.getElementById('notifications');
    el.textContent = msg;
    el.style.color = isError ? '#c00' : '#0a6';
    setTimeout(()=>{if (el.textContent===msg) el.textContent='';}, 3000);
}

function saveSheet() {
    const data = {};
    document.querySelectorAll('#sheetTable td.cell').forEach(td => {
        if (td.dataset.merged === 'true') return;
        const key = td.dataset.cell;
        const value = td.textContent;
        const style = {};
        ['fontWeight','fontStyle','textDecoration','fontSize','color','backgroundColor','textAlign'].forEach(css => {
            if (td.style[css]) style[css] = td.style[css];
        });
        if (value || Object.keys(style).length>0) {
            data[key] = {value, style};
        }
    });

    if (sheetData._mergeRanges && Array.isArray(sheetData._mergeRanges)) {
        data._mergeRanges = sheetData._mergeRanges;
    }

    const payload = {
        id: sheetId,
        title: document.getElementById('sheetTitle').value.trim() || 'Untitled',
        data: JSON.stringify(data)
    };

    fetch('save_sheet.php', {
        method:'POST', headers:{'Content-Type':'application/json'}, body:JSON.stringify(payload)
    })
    .then(resp => resp.json())
    .then(json => {
        if (json.success) {
            showNotification('Sheet saved.', false);
            sheetData = data;
        } else {
            showNotification(json.error || 'Save failed.', true);
        }
    })
    .catch(()=> showNotification('Save request failed.', true));
}

function runFormatCommand(cmd) {
    if (!selected.cell) { showNotification('Select a cell first.', true); return; }
    const td = selected.cell;
    switch (cmd) {
        case 'bold': td.style.fontWeight = td.style.fontWeight === '700' || td.style.fontWeight === 'bold' ? '' : 'bold'; break;
        case 'italic': td.style.fontStyle = td.style.fontStyle === 'italic' ? '' : 'italic'; break;
        case 'underline': td.style.textDecoration = td.style.textDecoration === 'underline' ? '' : 'underline'; break;
        case 'alignLeft': td.style.textAlign = 'left'; break;
        case 'alignCenter': td.style.textAlign = 'center'; break;
        case 'alignRight': td.style.textAlign = 'right'; break;
    }
}

buildSheet();

document.addEventListener('mouseup', () => {
    if (isSelecting) {
        isSelecting = false;
        updateMergeStatus();
    }
});

document.getElementById('saveBtn').addEventListener('click', saveSheet);

document.getElementById('fontSize').addEventListener('change', function() {
    if (selected.cell && this.value) selected.cell.style.fontSize = this.value + 'px';
});

['textColor','bgColor'].forEach(id => {
    document.getElementById(id).addEventListener('input', function () {
        if (!selected.cell) return;
        if (id==='textColor') selected.cell.style.color = this.value;
        else selected.cell.style.backgroundColor = this.value;
    });
});

document.querySelectorAll('#toolbar [data-cmd]').forEach(btn => {
    btn.addEventListener('click', () => runFormatCommand(btn.dataset.cmd));
});

document.getElementById('clearFormat').addEventListener('click', () => {
    if (!selected.cell) return; const td=selected.cell; td.style.cssText='';
});

function setMergeCoord(type) {
    if (!selected.cell) { showNotification('Select a cell first.', true); return; }
    if (type === 'start') mergeStart = selected.cell.dataset.cell;
    if (type === 'end') mergeEnd = selected.cell.dataset.cell;
    updateMergeStatus();
}

function mergeSelectedRange() {
    const sourceStart = selection.start || mergeStart;
    const sourceEnd = selection.end || mergeEnd;
    if (!sourceStart || !sourceEnd) { showNotification('Select a range to merge.', true); return; }
    const rn = rangeNormalized(sourceStart, sourceEnd);
    if (!rn) { showNotification('Invalid merge range.', true); return; }
    sheetData._mergeRanges = sheetData._mergeRanges || [];
    sheetData._mergeRanges.push({start: sourceStart, end: sourceEnd});
    mergeStart = null; mergeEnd = null; selection.start = null; selection.end = null;
    updateMergeStatus();
    buildSheet();
}

function unmergeSelected() {
    if (!selected.cell) { showNotification('Select a cell inside merged range to unmerge.', true); return; }
    const key = selected.cell.dataset.cell;
    if (!sheetData._mergeRanges) {
        showNotification('No merged ranges.', true);
        return;
    }
    sheetData._mergeRanges = sheetData._mergeRanges.filter(r => {
        const rn = rangeNormalized(r.start, r.end);
        if (!rn) return true;
        const coords = a1ToCoords(key);
        if (!coords) return true;
        return coords.row < rn.startRow || coords.row > rn.endRow || coords.col < rn.startCol || coords.col > rn.endCol;
    });
    if (sheetData._mergeRanges.length === 0) delete sheetData._mergeRanges;
    selection.start = null;
    selection.end = null;
    mergeStart = null;
    mergeEnd = null;
    buildSheet();
    showNotification('Unmerged cell range.', false);
}

document.getElementById('setMergeStart').addEventListener('click', () => setMergeCoord('start'));

document.getElementById('setMergeEnd').addEventListener('click', () => setMergeCoord('end'));

document.getElementById('mergeCells').addEventListener('click', () => mergeSelectedRange());

document.getElementById('unmergeCells').addEventListener('click', () => unmergeSelected());

let autoSave = false;
let autoSaveInterval;
const autoBtn = document.getElementById('autosaveToggle');
autoBtn.addEventListener('click', () => {
    autoSave = !autoSave;
    autoBtn.textContent = `Auto Save: ${autoSave ? 'On' : 'Off'}`;
    if (autoSave) autoSaveInterval = setInterval(saveSheet, 45000);
    else clearInterval(autoSaveInterval);
});

window.addEventListener('beforeunload', () => { if (autoSave) saveSheet(); });
</script>
</body>
</html>
