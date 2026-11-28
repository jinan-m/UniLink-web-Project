var readyResources = [
    {name:'chapter4-html.pdf', title:'Chapter 4 - More Advanced HTML', summary:'HTML Tables and Forms'},
    {name:'chapter5-css.pdf', title:'Chapter 5 - CSS', summary:'Style Sheets and CSS Selectors'},
    {name:'chapter8-php.pdf', title:'Chapter 8 - PHP Basics', summary:'PHP Syntax, Arrays and Functions'}
];
function resourceDownload(name) {
    var item = readyResources.find(function(r) { return r.name === name; });
    if (!item) return '';
    return '<a class="btn-download-link" href="resources/' + item.name + '" download>تحميل PDF</a>';
}
function renderReadyResources(grid) {
    readyResources.forEach(function(r) {
        var art = document.createElement('article');
        art.innerHTML = '<h3>' + escapeHtml(r.title) + '</h3><p>' + escapeHtml(r.summary) + '</p>' + resourceDownload(r.name);
        grid.appendChild(art);
    });
}
async function shareAPI(action, data) {
    var options = {cache:'no-store'};
    var url = 'shares.php';
    if (action === 'list') url += '?' + new URLSearchParams(data || {});
    else {
        options.method = 'POST';
        options.headers = {'Content-Type':'application/json'};
        options.body = JSON.stringify(data || {});
    }
    var response = await fetch(url,options);
    var result = await response.json();
    if (!response.ok || !result.ok) {
        var error = new Error(result.error || 'تعذر تنفيذ الطلب');
        error.status = response.status;
        throw error;
    }
    return result;
}
function renderShareCards(grid, shares) {
    grid.innerHTML = '';
    if (!shares.length) { grid.innerHTML = '<div class="empty-data-msg">لا توجد مشاركات بعد</div>'; return; }
    shares.forEach(function(item) {
        var art = document.createElement('article');
        art.innerHTML = '<h3>' + escapeHtml(item.title) + '</h3>' +
            '<p><span class="badge">' + escapeHtml(item.course_code) + '</span> | ' + escapeHtml(item.content_type) + '</p>' +
            '<p>الجامعة: ' + escapeHtml(item.university) + '</p><p>' + escapeHtml(item.summary) + '</p>';
        if (item.text_body && item.text_body !== item.summary) {
            var details = document.createElement('details');
            var summary = document.createElement('summary'); summary.textContent = 'عرض النص الكامل';
            var body = document.createElement('p'); body.textContent = item.text_body; body.style.whiteSpace = 'pre-wrap';
            details.append(summary,body); art.appendChild(details);
        }
        if (item.file_name) {
            var box = document.createElement('p'); box.innerHTML = resourceDownload(item.file_name); art.appendChild(box);
        }
        grid.appendChild(art);
    });
}
