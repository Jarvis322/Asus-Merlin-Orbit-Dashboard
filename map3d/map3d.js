// 3D network map. The router sits in the middle, every band is an orbit and
// every device a point on it. Weak signal pushes a device outwards, and the
// particles on a link follow that device's live download and upload rate.
// Labels are real buttons laid over the canvas, so keyboard, screen reader and
// translation work the same as in the rest of the page.
import {
  AdditiveBlending, BufferAttribute, BufferGeometry, CanvasTexture, Color, DirectionalLight,
  Group, HemisphereLight, Line, LineBasicMaterial, LineLoop, Mesh, MeshBasicMaterial,
  MeshStandardMaterial, NormalBlending, IcosahedronGeometry, PerspectiveCamera, Points,
  PointsMaterial, Scene, SphereGeometry, Sprite, SpriteMaterial, Vector3, WebGLRenderer,
} from 'three';

const TAU = Math.PI * 2;
const OUTER = 3.6;
const PARTICLES_PER_LINK = 14;
const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)');

function dotTexture() {
  const canvas = document.createElement('canvas');
  canvas.width = canvas.height = 64;
  const g = canvas.getContext('2d');
  const fill = g.createRadialGradient(32, 32, 0, 32, 32, 32);
  fill.addColorStop(0, 'rgba(255,255,255,1)');
  fill.addColorStop(0.35, 'rgba(255,255,255,.55)');
  fill.addColorStop(1, 'rgba(255,255,255,0)');
  g.fillStyle = fill;
  g.fillRect(0, 0, 64, 64);
  return new CanvasTexture(canvas);
}

// 0 idle, rising slowly: 100 kbit/s is visible, 100 Mbit/s fills the link.
const flow = kbps => (kbps > 20 ? Math.min(1, Math.log10(kbps / 20) / 3.7) : 0);
// -40 dBm or better stays on the ring, -85 dBm drifts furthest out.
const drift = signal => (signal == null ? 0 : Math.max(0, Math.min(1, (-40 - signal) / 45)) * 0.34 - 0.08);

export function createMap(host, { onSelect }) {
  const renderer = new WebGLRenderer({ antialias: true, alpha: true, powerPreference: 'low-power' });
  renderer.setPixelRatio(Math.min(2, devicePixelRatio || 1));
  const root = document.createElement('div');
  root.className = 'map3d';
  const stage = document.createElement('div');
  stage.className = 'map3d-stage';
  stage.tabIndex = 0;
  stage.setAttribute('role', 'group');
  stage.setAttribute('aria-label', '3D network map. Arrow keys rotate it.');
  const labels = document.createElement('div');
  labels.className = 'map3d-labels';
  stage.appendChild(renderer.domElement);
  root.append(stage, labels);
  host.appendChild(root);

  const scene = new Scene();
  const camera = new PerspectiveCamera(36, 1, 0.1, 100);
  scene.add(new HemisphereLight(0xdfeaff, 0x1a2036, 1.6));
  const sun = new DirectionalLight(0xffffff, 1.4);
  sun.position.set(3, 5, 4);
  scene.add(sun);

  const texture = dotTexture();
  const world = new Group();
  scene.add(world);

  // A narrow screen looks from higher up, which spreads the orbits out.
  const view = { azimuth: 0.35, elevation: innerWidth < 1000 ? 1.08 : 0.74, zoom: 1 };
  let light = false, nodes = [], rings = [], selected = null, hovered = null;
  let over = false, width = 0, height = 0, frame = 0, last = 0, clock = 0, disposed = false, idleSince = 0;

  const router = new Group();
  const core = new Mesh(new IcosahedronGeometry(0.34, 1), new MeshStandardMaterial({ roughness: 0.35, metalness: 0.55, flatShading: true }));
  const cage = new Mesh(new IcosahedronGeometry(0.47, 1), new MeshBasicMaterial({ wireframe: true, transparent: true, opacity: 0.22 }));
  const halo = new Sprite(new SpriteMaterial({ map: texture, transparent: true, depthWrite: false }));
  halo.scale.set(2.2, 2.2, 1);
  router.add(halo, core, cage);
  scene.add(router);
  const routerTag = document.createElement('span');
  routerTag.className = 'map3d-router';
  labels.appendChild(routerTag);

  const disposeGroup = group => {
    group.traverse(object => {
      object.geometry?.dispose();
      object.material?.dispose();
    });
    group.clear();
  };

  function circle(radius, y, color, opacity) {
    const points = [];
    for (let i = 0; i < 128; i++) points.push(new Vector3(Math.cos(i / 128 * TAU) * radius, y, Math.sin(i / 128 * TAU) * radius));
    return new LineLoop(new BufferGeometry().setFromPoints(points), new LineBasicMaterial({ color, transparent: true, opacity }));
  }

  // data: { model, light, rings: [{id, label, sub, color, radius}], nodes: [{key, name, sub, icon, color, ring, signal, rate}] }
  function update(data) {
    light = data.light;
    routerTag.textContent = data.model;
    disposeGroup(world);
    labels.querySelectorAll('.map3d-node,.map3d-ring').forEach(el => el.remove());

    core.material.color.set(light ? 0x3b6fd4 : 0x8fd6ff);
    core.material.emissive.set(light ? 0x0d2150 : 0x123a5c);
    cage.material.color.set(light ? 0x2b4a86 : 0x9fd8ff);
    halo.material.color.set(light ? 0x6f9bff : 0x3d7fd6);
    halo.material.opacity = light ? 0.28 : 0.55;
    halo.material.blending = light ? NormalBlending : AdditiveBlending;

    const widest = Math.max(1, ...data.rings.map(r => r.radius));
    rings = data.rings.map((ring, index) => {
      // Never closer than this, so the inner orbit clears the router and its name.
      const radius = Math.max(1.6, ring.radius / widest * OUTER);
      const y = (index - (data.rings.length - 1) / 2) * 0.24;
      world.add(circle(radius, y, ring.color, light ? 0.75 : 0.42));
      const el = document.createElement('span');
      el.className = 'map3d-ring';
      el.style.setProperty('--c', ring.color);
      const name = document.createElement('b');
      name.textContent = ring.label;
      const sub = document.createElement('span');
      sub.textContent = ring.sub;
      el.append(name, sub);
      labels.appendChild(el);
      return { ...ring, radius, y, el, slot: index };
    });

    const byRing = new Map(rings.map(r => [r.id, data.nodes.filter(n => n.ring === r.id)]));
    nodes = data.nodes.map(item => {
      const ring = rings.find(r => r.id === item.ring) || rings[0];
      const peers = byRing.get(ring.id);
      const angle = (peers.indexOf(item) + 0.5) / peers.length * TAU + ring.slot * 1.9 + 0.4;
      const radius = ring.radius + drift(item.signal);
      const position = new Vector3(Math.cos(angle) * radius, ring.y, Math.sin(angle) * radius);
      const color = new Color(item.color);

      const ball = new Mesh(new SphereGeometry(0.11, 20, 14), new MeshStandardMaterial({ color, emissive: color, emissiveIntensity: light ? 0.15 : 0.45, roughness: 0.4 }));
      ball.position.copy(position);
      const glow = new Sprite(new SpriteMaterial({ map: texture, color, transparent: true, depthWrite: false, opacity: light ? 0.35 : 0.6, blending: light ? NormalBlending : AdditiveBlending }));
      glow.position.copy(position);
      glow.scale.set(0.7, 0.7, 1);
      const link = new Line(new BufferGeometry().setFromPoints([new Vector3(), position]), new LineBasicMaterial({ color, transparent: true, opacity: light ? 0.35 : 0.18 }));

      const particles = new BufferGeometry();
      particles.setAttribute('position', new BufferAttribute(new Float32Array(PARTICLES_PER_LINK * 6), 3));
      const tints = new Float32Array(PARTICLES_PER_LINK * 6);
      const down = new Color(light ? 0x1d5fe0 : 0xe9f1ff), up = new Color(light ? 0xd23a6e : 0xff8fb8);
      for (let i = 0; i < PARTICLES_PER_LINK * 2; i++) (i < PARTICLES_PER_LINK ? down : up).toArray(tints, i * 3);
      particles.setAttribute('color', new BufferAttribute(tints, 3));
      const points = new Points(particles, new PointsMaterial({ size: 0.19, map: texture, vertexColors: true, transparent: true, depthWrite: false, blending: light ? NormalBlending : AdditiveBlending }));
      points.frustumCulled = false;
      world.add(link, ball, glow, points);

      const el = document.createElement('button');
      el.type = 'button';
      el.className = 'map3d-node';
      el.style.setProperty('--c', item.color);
      el.setAttribute('aria-pressed', 'false');
      el.innerHTML = `<i><svg viewBox="0 0 24 24" aria-hidden="true"><use href="#i-${item.icon}"></use></svg></i><b></b><small></small>`;
      el.querySelector('b').textContent = item.name;
      el.querySelector('small').textContent = item.sub;
      const node = { ...item, position, ball, glow, link, points, el, speed: (nodes.find(n => n.key === item.key)?.speed) || [0, 0] };
      el.addEventListener('click', () => choose(selected === node.key ? null : node.key, true));
      el.addEventListener('pointerenter', () => { hovered = node.key; highlight(); });
      el.addEventListener('pointerleave', () => { hovered = null; highlight(); });
      el.addEventListener('focus', () => { hovered = node.key; highlight(); });
      el.addEventListener('blur', () => { hovered = null; highlight(); });
      labels.appendChild(el);
      return node;
    });
    highlight();
    draw();
  }

  function highlight() {
    for (const node of nodes) {
      const on = node.key === selected, warm = on || node.key === hovered;
      node.el.classList.toggle('sel', on);
      node.el.setAttribute('aria-pressed', String(on));
      node.link.material.opacity = warm ? 0.95 : light ? 0.35 : 0.18;
      node.ball.scale.setScalar(warm ? 1.45 : 1);
    }
    draw();
  }

  function choose(key, notify) {
    selected = key;
    highlight();
    if (notify) onSelect(key);
  }

  // Signal and subtitle change on every refresh, without rebuilding the scene.
  function refresh(items) {
    for (const item of items) {
      const node = nodes.find(n => n.key === item.key);
      if (node) node.el.querySelector('small').textContent = item.sub;
    }
  }

  function setRates(rates) {
    for (const node of nodes) node.speed = rates[node.rate] || [0, 0];
    draw();
  }

  function placeParticles(node) {
    const array = node.points.geometry.attributes.position.array;
    [flow(node.speed[0]), flow(node.speed[1])].forEach((amount, direction) => {
      const shown = reducedMotion.matches ? 0 : Math.round(amount * PARTICLES_PER_LINK);
      for (let i = 0; i < PARTICLES_PER_LINK; i++) {
        const at = (direction * PARTICLES_PER_LINK + i) * 3;
        if (i >= shown) { array[at] = array[at + 1] = array[at + 2] = 1e4; continue; }
        const t = (i / shown + clock * (0.18 + amount * 0.5)) % 1;
        const along = direction === 0 ? t : 1 - t;
        // Download and upload travel side by side, a little off the link.
        const lift = Math.sin(along * Math.PI) * (direction === 0 ? 0.16 : -0.16);
        array[at] = node.position.x * along;
        array[at + 1] = node.position.y * along + lift;
        array[at + 2] = node.position.z * along;
      }
    });
    node.points.geometry.attributes.position.needsUpdate = true;
  }

  const projected = new Vector3();
  function toScreen(position) {
    projected.copy(position).project(camera);
    return { x: (projected.x + 1) / 2 * width, y: (1 - projected.y) / 2 * height };
  }

  function placeCamera() {
    const half = Math.tan(camera.fov * Math.PI / 360);
    // Far enough for the widest orbit in both directions, plus room for labels.
    const across = (OUTER + 0.7) / (half * camera.aspect);
    const upright = (OUTER * Math.sin(view.elevation) + 1.1) / half;
    const distance = Math.max(across, upright) / view.zoom + OUTER * Math.cos(view.elevation) * 0.35;
    camera.position.set(
      Math.sin(view.azimuth) * Math.cos(view.elevation) * distance,
      Math.sin(view.elevation) * distance,
      Math.cos(view.azimuth) * Math.cos(view.elevation) * distance,
    );
    camera.lookAt(0, -0.15, 0);
    camera.updateMatrixWorld();
  }

  function placeLabels() {
    const centre = toScreen(router.position);
    routerTag.style.transform = `translate(${centre.x}px, ${centre.y + 34}px) translateX(-50%)`;
    const depthOf = position => camera.position.distanceTo(position);
    const middle = camera.position.length();
    const spots = [];
    for (const node of nodes) {
      const at = toScreen(node.position);
      spots.push(at);
      const near = Math.max(0, Math.min(1, (middle + OUTER - depthOf(node.position)) / (2 * OUTER)));
      node.el.style.transform = `translate(${at.x.toFixed(1)}px, ${at.y.toFixed(1)}px) translate(-50%, -16px) scale(${(0.84 + near * 0.22).toFixed(3)})`;
      node.el.style.zIndex = node.key === selected ? 500 : Math.round(near * 100) + 10;
      node.el.style.opacity = node.key === selected || node.key === hovered ? 1 : (0.6 + near * 0.4).toFixed(2);
    }
    // Orbit names sit at the far side of their orbit, as seen from the camera.
    for (const ring of rings) {
      const at = toScreen(projected.set(-Math.sin(view.azimuth) * ring.radius, ring.y, -Math.cos(view.azimuth) * ring.radius).clone());
      ring.el.style.transform = `translate(${at.x.toFixed(1)}px, ${at.y.toFixed(1)}px) translate(-50%, -50%)`;
      // Step back when a device passes behind the name.
      const covered = spots.some(spot => Math.abs(spot.x - at.x) < 70 && Math.abs(spot.y - at.y) < 24);
      ring.el.style.opacity = covered ? 0.2 : 1;
    }
  }

  function resize() {
    const w = root.clientWidth, h = root.clientHeight;
    if (!w || !h) return false;
    if (w !== width || h !== height) {
      width = w;
      height = h;
      renderer.setSize(w, h, false);
      camera.aspect = w / h;
      camera.updateProjectionMatrix();
    }
    return true;
  }

  function draw() {
    if (disposed || !resize()) return;
    placeCamera();
    nodes.forEach(placeParticles);
    renderer.render(scene, camera);
    placeLabels();
  }

  // Runs only while the map is on screen. With reduced motion nothing moves by itself.
  function tick(now) {
    frame = requestAnimationFrame(tick);
    if (document.hidden || !root.checkVisibility({ visibilityProperty: true, checkVisibilityCSS: true })) { last = now; return; }
    const step = Math.min(0.05, (now - last) / 1000 || 0);
    last = now;
    if (reducedMotion.matches) return;
    clock += step;
    const busy = drag || over || hovered || selected || stage.contains(document.activeElement) || labels.contains(document.activeElement);
    if (!busy && now - idleSince > 2500) view.azimuth += step * 0.05;
    cage.rotation.y += step * 0.35;
    core.rotation.y -= step * 0.18;
    draw();
  }

  let drag = null;
  const turn = (dx, dy) => {
    view.azimuth -= dx;
    view.elevation = Math.max(0.12, Math.min(1.45, view.elevation + dy));
    idleSince = performance.now();
    draw();
  };
  stage.addEventListener('pointerdown', event => {
    drag = { x: event.clientX, y: event.clientY, moved: 0 };
    stage.setPointerCapture(event.pointerId);
  });
  stage.addEventListener('pointermove', event => {
    if (!drag) return;
    const dx = event.clientX - drag.x, dy = event.clientY - drag.y;
    drag.moved += Math.abs(dx) + Math.abs(dy);
    drag.x = event.clientX;
    drag.y = event.clientY;
    turn(dx * 0.007, dy * 0.005);
  });
  stage.addEventListener('pointerup', () => {
    // A click on empty space, not the end of a rotation.
    if (drag && drag.moved < 4 && selected) choose(null, true);
    drag = null;
  });
  stage.addEventListener('pointercancel', () => { drag = null; });
  stage.addEventListener('wheel', event => {
    event.preventDefault();
    view.zoom = Math.max(0.7, Math.min(2, view.zoom * Math.exp(-event.deltaY * 0.0012)));
    idleSince = performance.now();
    draw();
  }, { passive: false });
  stage.addEventListener('keydown', event => {
    const step = { ArrowLeft: [-0.15, 0], ArrowRight: [0.15, 0], ArrowUp: [0, 0.1], ArrowDown: [0, -0.1] }[event.key];
    if (!step) return;
    event.preventDefault();
    turn(step[0], step[1]);
  });

  // The orbit holds still under the pointer, so there is no moving target to click.
  root.addEventListener('pointerover', () => { over = true; });
  root.addEventListener('pointerleave', () => { over = false; });

  const observer = new ResizeObserver(draw);
  observer.observe(root);
  frame = requestAnimationFrame(tick);

  return {
    update,
    refresh,
    setRates,
    select: key => choose(key, false),
    dispose() {
      disposed = true;
      cancelAnimationFrame(frame);
      observer.disconnect();
      disposeGroup(world);
      disposeGroup(router);
      texture.dispose();
      renderer.dispose();
      renderer.forceContextLoss();
      root.remove();
    },
  };
}

window.RTMap3D = { create: createMap };
