import { PGlite } from "https://cdn.jsdelivr.net/npm/@electric-sql/pglite@0.6.3/dist/index.js";

const $ = (s) => document.querySelector(s);
const esc = (v) => String(v).replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
const gbp = (v) => "£" + Number(v).toLocaleString("en-GB", { maximumFractionDigits: 2 });
const price = (p) => gbp(p.price) + (p.tenancy_type === "Let" ? " a month" : "");
const beds = (n) => (n === 0 ? "Studio" : `${n} bed`);
const day = (d) => new Date(d + "T00:00").toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric" });

const PRESETS = [
  ["1-viewings", "Who is viewing each property, and with which agent?"],
  ["2-open-maintenance", "Which maintenance requests have waited longest?"],
  ["3-agent-sale-offers", "Which agents handle more than one sale offer?"],
  ["4-price-reductions", "Which asking prices were reduced, and by how much?"],
];

let db;
const rows = async (sql, params) => (await db.query(sql, params)).rows;

async function load(path) {
  const res = await fetch(path);
  if (!res.ok) throw new Error(`Could not load ${path}`);
  return res.text();
}

// columns: [heading, cell(row), isNumber]
function table(data, columns) {
  const cls = (c) => (c[2] ? ' class="num"' : "");
  return `<table><thead><tr>${columns.map((c) => `<th${cls(c)}>${esc(c[0])}</th>`).join("")}</tr></thead><tbody>${data
    .map((r) => `<tr>${columns.map((c) => `<td${cls(c)}>${esc(c[1](r) ?? "–")}</td>`).join("")}</tr>`)
    .join("")}</tbody></table>`;
}

async function overview() {
  const [k] = await rows(`
    SELECT (SELECT COUNT(*) FROM Properties WHERE Is_Active AND Tenancy_Type = 'Sale') AS sale,
           (SELECT COUNT(*) FROM Properties WHERE Is_Active AND Tenancy_Type = 'Let') AS let,
           (SELECT COUNT(*) FROM Clients) AS clients,
           (SELECT COUNT(*) FROM Viewings WHERE Viewing_Status = 'Booked') AS booked,
           (SELECT COUNT(*) FROM Maintenance WHERE Req_Status <> 'Completed') AS repairs`);
  $("#kpis").innerHTML = [
    ["Homes for sale", k.sale], ["Homes to let", k.let], ["Registered clients", k.clients],
    ["Viewings booked", k.booked], ["Unfinished repairs", k.repairs],
  ].map(([t, n]) => `<div><dt>${t}</dt><dd>${n}</dd></div>`).join("");

  const branches = await rows(`
    SELECT b.Branch_ID, b.Branch_Name,
           (SELECT COUNT(*) FROM Agents a WHERE a.Branch_ID = b.Branch_ID) AS agents,
           (SELECT COUNT(*) FROM Properties p WHERE p.Branch_ID = b.Branch_ID AND p.Is_Active) AS listings,
           (SELECT COUNT(*) FROM Offers o JOIN Properties p ON p.Prop_ID = o.Prop_ID
             WHERE p.Branch_ID = b.Branch_ID AND o.Offer_Status = 'Accepted') AS accepted
    FROM Branches b ORDER BY b.Branch_ID`);
  const short = (b) => b.branch_name.replace("HarbourView ", "");
  $("#branches").innerHTML = table(branches, [
    ["Branch", short], ["Agents", (b) => b.agents, 1], ["Active listings", (b) => b.listings, 1], ["Offers accepted", (b) => b.accepted, 1],
  ]);
  $("#filters").branch.insertAdjacentHTML("beforeend",
    branches.map((b) => `<option value="${b.branch_id}">${esc(short(b))}</option>`).join(""));

  const offers = await rows(`SELECT Offer_Status AS s, COUNT(*)::int AS n FROM Offers GROUP BY 1 ORDER BY 2 DESC, 1`);
  const max = Math.max(...offers.map((o) => o.n));
  $("#offers").innerHTML = offers.map((o) =>
    `<div class="bar"><span>${esc(o.s)}</span><i style="width:${(o.n / max) * 100}%"></i><span class="num">${o.n}</span></div>`).join("");
}

async function properties() {
  const f = $("#filters");
  const list = await rows(`
    SELECT p.*, b.Branch_Name FROM Properties p JOIN Branches b ON b.Branch_ID = p.Branch_ID
    WHERE ($1 = '' OR p.Branch_ID::text = $1)
      AND ($2 = '' OR p.Tenancy_Type = $2)
      AND p.Bedrooms_Count >= $3::int
      AND (p.Is_Active OR NOT $4::boolean)
      AND (strpos(lower(p.Address_Line), lower($5)) > 0 OR strpos(lower(p.Postcode), lower($5)) > 0)
    ORDER BY p.Listing_Date DESC, p.Prop_ID`,
    [f.branch.value, f.tenancy.value, Number(f.beds.value), f.active.checked, f.q.value.trim()]);
  $("#count").textContent = list.length ? `${list.length} ${list.length === 1 ? "property" : "properties"}, newest first` : "No properties match. Try removing a filter.";
  $("#list").innerHTML = list.map((p) => `
    <button type="button" class="card" data-id="${p.prop_id}">
      <span class="price">${price(p)}</span>
      <span>${esc(p.address_line)}</span>
      <span class="meta">${p.property_type === "Studio" ? "" : beds(p.bedrooms_count) + " · "}${esc(p.property_type)} · ${p.property_size} m²</span>
      <span class="meta">${p.tenancy_type === "Let" ? "To let" : "For sale"}${p.is_active ? "" : ' · <span class="off">Off the market</span>'}</span>
    </button>`).join("");
}

async function detail(id) {
  const [p] = await rows(`SELECT p.*, b.Branch_Name FROM Properties p JOIN Branches b ON b.Branch_ID = p.Branch_ID WHERE Prop_ID = $1`, [id]);
  const prices = await rows(`SELECT * FROM Price_Log WHERE Prop_ID = $1 ORDER BY Change_Date`, [id]);
  const views = await rows(`
    SELECT v.Viewing_Date, v.Viewing_Time, v.Viewing_Status, a.Agent_Name || ' ' || a.Agent_Surname AS agent,
           string_agg(c.Client_Name || ' ' || c.Client_Surname, ', ' ORDER BY c.Client_ID) AS clients
    FROM Viewings v JOIN Agents a ON a.Agent_ID = v.Agent_ID
    LEFT JOIN Clients_Viewings cv ON cv.Booking_ID = v.Booking_ID LEFT JOIN Clients c ON c.Client_ID = cv.Client_ID
    WHERE v.Prop_ID = $1 GROUP BY v.Booking_ID, a.Agent_ID ORDER BY v.Viewing_Date, v.Viewing_Time`, [id]);
  const offers = await rows(`
    SELECT o.*, c.Client_Name || ' ' || c.Client_Surname AS client,
           (SELECT string_agg('£' || to_char(co.Counter_Offer_Amount, 'FM999,999,990') || ' (' || lower(co.Counter_Offer_Status) || ')', ', ' ORDER BY co.Counter_Offer_ID)
              FROM Counter_Offers co WHERE co.Offer_ID = o.Offer_ID) AS counters
    FROM Offers o JOIN Clients c ON c.Client_ID = o.Client_ID WHERE o.Prop_ID = $1 ORDER BY o.Offer_Date`, [id]);
  const repairs = await rows(`SELECT * FROM Maintenance WHERE Prop_ID = $1 ORDER BY Req_Date`, [id]);

  const block = (title, data, cols) => data.length ? `<h3>${title}</h3><div class="scroll">${table(data, cols)}</div>` : "";
  $("#detail-body").innerHTML = `
    <div class="dhead"><h2 id="detail-title">${esc(p.address_line)}</h2><button type="button" class="close">Close</button></div>
    <p><strong>${price(p)}</strong> · ${esc(p.postcode)} · ${beds(p.bedrooms_count)} · ${p.property_size} m² · EPC ${esc(p.epc_rating ?? "not rated")}<br>
    ${esc(p.property_info ?? "")}<br><span class="muted">Listed ${day(p.listing_date)} with ${esc(p.branch_name)}</span></p>
    ${block("Price changes", prices, [["Date", (r) => day(r.change_date)], ["From", (r) => gbp(r.old_price), 1], ["To", (r) => gbp(r.new_price), 1]])}
    ${block("Viewings", views, [["When", (r) => `${day(r.viewing_date)}, ${r.viewing_time.slice(0, 5)}`], ["Client", (r) => r.clients], ["Agent", (r) => r.agent], ["Status", (r) => r.viewing_status]])}
    ${block("Offers", offers, [["Date", (r) => day(r.offer_date)], ["Client", (r) => r.client], ["Offer", (r) => gbp(r.offer_amount), 1], ["Status", (r) => r.offer_status], ["Counter offers", (r) => r.counters]])}
    ${block("Maintenance", repairs, [["Date", (r) => day(r.req_date)], ["Request", (r) => r.req_info], ["Status", (r) => r.req_status], ["Cost", (r) => r.req_cost && gbp(r.req_cost), 1]])}`;
  $("#detail").showModal();
}

async function run() {
  const info = $("#result-info"), out = $("#result");
  out.innerHTML = ""; info.className = ""; info.textContent = "Running…";
  try {
    const sets = await db.exec($("#sql").value);
    const r = sets.at(-1);
    if (!r) { info.textContent = "Nothing to run. Write a query first."; return; }
    if (!r.fields.length) { info.textContent = `Done. ${r.affectedRows ?? 0} rows changed.`; return; }
    info.textContent = `${r.rows.length} ${r.rows.length === 1 ? "row" : "rows"}`;
    const numeric = new Set([20, 21, 23, 700, 701, 1700]);
    out.innerHTML = table(r.rows, r.fields.map((f) => [f.name, (x) => x[f.name], numeric.has(f.dataTypeID)]));
  } catch (e) {
    info.className = "error"; info.textContent = e.message;
    await db.exec("ROLLBACK").catch(() => {});
  }
}

async function preset(i) {
  $("#sql").value = await load(`db/queries/${PRESETS[i][0]}.sql`);
  document.querySelectorAll("#presets button").forEach((b, n) => b.setAttribute("aria-pressed", n === i));
  await run();
}

function route() {
  const id = ["overview", "properties", "queries"].find((x) => "#" + x === location.hash) ?? "overview";
  document.querySelectorAll("main > section").forEach((s) => (s.hidden = s.id !== id));
  document.querySelectorAll("nav a").forEach((a) => a.hash === "#" + id ? a.setAttribute("aria-current", "page") : a.removeAttribute("aria-current"));
  scrollTo(0, 0);
}

try {
  const asText = (v) => v;
  db = await PGlite.create({ parsers: { 1082: asText, 1083: asText, 16: (v) => v === "t" } });
  await db.exec(await load("db/schema.sql"));
  await db.exec(await load("db/seed.sql"));
  await overview();
  await properties();
  $("#presets").innerHTML = PRESETS.map((p) => `<button type="button">${p[1]}</button>`).join("");
  await preset(0);

  $("#filters").addEventListener("input", properties);
  $("#filters").addEventListener("submit", (e) => e.preventDefault());
  $("#list").addEventListener("click", (e) => { const c = e.target.closest(".card"); if (c) detail(Number(c.dataset.id)); });
  $("#detail").addEventListener("click", (e) => { if (e.target.closest(".close") || e.target === e.currentTarget) e.currentTarget.close(); });
  $("#presets").addEventListener("click", (e) => { const i = [...e.currentTarget.children].indexOf(e.target); if (i >= 0) preset(i); });
  $("#run").addEventListener("click", run);
  $("#sql").addEventListener("keydown", (e) => { if (e.key === "Enter" && (e.ctrlKey || e.metaKey)) { e.preventDefault(); run(); } });
  addEventListener("hashchange", route);
  $("#status").hidden = true;
  route();
} catch (e) {
  console.error(e);
  $("#status").className = "error";
  $("#status").textContent = `The database could not start: ${e.message}. Check your connection and reload.`;
}
