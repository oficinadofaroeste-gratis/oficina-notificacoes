(() => {
const root = document.getElementById('root');
const stacks = {};
const active = new Map(); // id -> { el, timeout }
const POSITIONS = ['top-right', 'top-left', 'top', 'bottom-right', 'bottom-left', 'bottom', 'center-right', 'center-left'];
const ICONS = {
    success: 'fa-solid fa-check',
    error: 'fa-solid fa-xmark',
    warning: 'fa-solid fa-triangle-exclamation',
    inform: 'fa-solid fa-info',
};
const LABELS = { success: 'Sucesso', error: 'Erro', warning: 'Atenção', inform: 'Aviso' };
let counter = 0;

function getStack(position) {
    if (!POSITIONS.includes(position)) position = 'top-right';
    if (!stacks[position]) {
        const el = document.createElement('div');
        el.className = `stack ${position}`;
        root.appendChild(el);
        stacks[position] = el;
    }
    return stacks[position];
}

function removeToast(id) {
    const entry = active.get(id);
    if (!entry) return;
    active.delete(id);
    clearTimeout(entry.timeout);
    entry.el.classList.remove('show');
    entry.el.classList.add('leave');
    setTimeout(() => entry.el.remove(), 300);
}

function text(cls, value) {
    const el = document.createElement('div');
    el.className = cls;
    el.textContent = value; // nunca mostra HTML vindo de jogador
    return el;
}

function notify(data) {
    const type = ICONS[data.type] ? data.type : 'inform';
    const duration = Math.max(500, Number(data.duration) || 5000);
    const id = data.id != null ? String(data.id) : `n${++counter}`;
    if (active.has(id)) removeToast(id); // mesmo id troca a antiga

    const stack = getStack(data.position);
    const el = document.createElement('div');
    el.className = `toast ${type}`;

    const seal = document.createElement('div');
    seal.className = 'seal';
    const icon = document.createElement('i');
    icon.className = (typeof data.icon === 'string' && /^[\w\s-]+$/.test(data.icon)) ? data.icon : ICONS[type];
    seal.appendChild(icon);

    const body = document.createElement('div');
    body.className = 'body';
    if (data.title) {
        body.appendChild(text('label', data.label || LABELS[type]));
        body.appendChild(text('title', data.title));
    }
    if (data.description) body.appendChild(text('desc', data.description));

    const timer = document.createElement('div');
    timer.className = 'timer';
    timer.style.transition = `transform ${duration}ms linear`;

    el.append(seal, body, timer);
    stack.appendChild(el);

    const max = Number(data.max) || 5;
    const items = [...stack.children].filter(c => !c.classList.contains('leave'));
    if (items.length > max) {
        items.slice(0, items.length - max).forEach(old => {
            for (const [k, v] of active) if (v.el === old) removeToast(k);
        });
    }

    requestAnimationFrame(() => requestAnimationFrame(() => {
        el.classList.add('show');
        timer.style.transform = 'scaleX(0)';
    }));

    active.set(id, { el, timeout: setTimeout(() => removeToast(id), duration) });
}

window.addEventListener('message', (e) => {
    const msg = e.data;
    if (!msg || msg.action !== 'notify' || !msg.data) return;
    notify(msg.data);
});

window.OficinaNotify = notify; // usado só para testar no navegador
})();
