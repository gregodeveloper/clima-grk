const container = document.getElementById('container');
const resDiv = document.getElementById('results');
let selectedCity = "São Paulo, BR";
let searchTimeout = null; 

const resourceName = window.GetParentResourceName ? GetParentResourceName() : 'clima';

window.addEventListener('message', (event) => {
    if (event.data.action === "open") {
        container.style.display = "block";
    } else if (event.data.action === "results") {
        resDiv.innerHTML = "";
        
        if (event.data.data.length > 0) {
            resDiv.style.display = "block";
            event.data.data.forEach(item => {
                const el = document.createElement('div');
                el.className = "result-item";
                el.innerHTML = `${item.name}, ${item.state || ''} (${item.country})`;
                el.onclick = () => {
                    selectedCity = `${item.name}, ${item.country}`;
                    document.getElementById('cityInput').value = `${item.name}, ${item.state || ''}`;
                    resDiv.style.display = "none";
                };
                resDiv.appendChild(el);
            });
        } else {
            resDiv.style.display = "none";
        }
    }
});

document.getElementById('cityInput').addEventListener('input', (e) => {
    clearTimeout(searchTimeout);
    const query = e.target.value;
    
    if (query.length > 2) {
        searchTimeout = setTimeout(() => {
            fetch(`https://${resourceName}/search`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ query: query })
            }).catch(err => console.error(err));
        }, 500);
    } else {
        resDiv.style.display = "none";
    }
});

function updateLabel(val) {
    document.getElementById('intervalVal').innerText = val + " minutos";
}

document.getElementById('saveBtn').onclick = () => {
    const intervalVal = document.getElementById('interval').value;
    
    fetch(`https://${resourceName}/save`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            city: selectedCity,
            interval: intervalVal
        })
    }).catch(err => console.error(err));
    
    container.style.display = "none";
};

document.getElementById('closeBtn').onclick = () => {
    fetch(`https://${resourceName}/close`, { 
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({})
    }).catch(err => console.error(err));
    
    container.style.display = "none";
};

document.onkeyup = function (data) {
    if (data.which == 27) { 
        fetch(`https://${resourceName}/close`, { 
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({})
        }).catch(err => console.error(err));
        
        container.style.display = "none";
    }
};