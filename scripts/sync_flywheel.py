#!/usr/bin/env python3
"""
Idempotent publisher syncing MathMem's Pareto-filtered, standalone Lean 4.28
theorem archive (`lean/catalog.json`) onto a dedicated public Paradigma Flywheel
research graph (https://flywheel.paradigma.inc).

Security:
  - Reads `FLYWHEEL_API_KEY` strictly from the environment. Never stores keys in files.
  - Persists only public node UUIDs & uploaded filenames in `flywheel_map.json`.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import sys
import uuid
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

DEFAULT_BASE = "https://flywheel.paradigma.inc/api"
GITHUB_ARCHIVE_URL = "https://github.com/gnostrich/mathmem-math"
LIVE_SITE_URL = "https://rohanb1995--mathmem-live-feed-web.us-east.modal.run"

SECTION_META = {
    "OpenProblems": (
        "1. Open Problems — Subfactors & Finite-Depth Commuting Squares",
        "Standalone Lean 4.28 (0 sorry) theorems around Nicoară's finite-depth commuting-square intersection problem (incremental algebraic building blocks, not a solution claim).",
    ),
    "ExternalMath": (
        "2. External Math — Paradigma Flywheel, openai/math & Mathlib4",
        "Standalone Lean 4.28 (0 sorry) theorems derived on algebraic structures deterministically parsed from Paradigma Flywheel math graphs, github.com/openai/math, and Mathlib4.",
    ),
    "SelfAlgebra": (
        "3. Self-Algebra — Organism Wiring Calculus",
        "Exact equational rewrite theorems proved by MathMem about its own wiring-diagram algebra (`id`, `seq`, `par`, `loop`).",
    ),
    "GeneralAlgebra": (
        "4. General Algebra & Higher Categories",
        "Top Pareto-nondominated standalone Lean 4.28 (0 sorry) theorems across named algebraic, categorical, and homotopical theories.",
    ),
}


class FlywheelClient:
    def __init__(self, api_key: str, base_url: str = DEFAULT_BASE):
        self.api_key = api_key
        self.base = base_url.rstrip("/")

    def _req(
        self,
        method: str,
        path: str,
        body: Optional[Dict[str, Any]] = None,
        idempotency_key: Optional[str] = None,
    ) -> Tuple[int, Any]:
        url = path if path.startswith("http") else f"{self.base}{path}"
        headers = {
            "Authorization": f"Bearer {self.api_key}",
            "Accept": "application/json",
            "User-Agent": "MathMem-Flywheel-Sync/1.0",
        }
        data = None
        if body is not None:
            data = json.dumps(body).encode("utf-8")
            headers["Content-Type"] = "application/json"
        if idempotency_key:
            headers["Idempotency-Key"] = idempotency_key
        req = urllib.request.Request(url, data=data, headers=headers, method=method)
        try:
            with urllib.request.urlopen(req, timeout=25) as resp:
                raw = resp.read().decode("utf-8", errors="ignore")
                return resp.status, (json.loads(raw) if raw.strip() else {})
        except urllib.error.HTTPError as e:
            raw = e.read().decode("utf-8", errors="ignore")
            try:
                return e.code, json.loads(raw)
            except Exception:
                return e.code, {"error": raw[:400]}

    def create_node(
        self,
        title: str,
        summary: str,
        content: str,
        parent_ids: Optional[List[str]] = None,
        tag_ids: Optional[List[str]] = None,
        repository_id: Optional[str] = None,
    ) -> Dict[str, Any]:
        payload: Dict[str, Any] = {
            "local_temp_node_id": f"mm-{uuid.uuid4().hex[:12]}",
            "staged_payload": {
                "title": title,
                "summary": summary,
                "content": content,
            },
        }
        if parent_ids:
            payload["parent_ids"] = parent_ids
        if tag_ids:
            payload["tag_ids"] = tag_ids
        if repository_id and not parent_ids:
            payload["target"] = {"repository_id": repository_id}
        st, resp = self._req("POST", "/v1/nodes/commit-new", payload, idempotency_key=str(uuid.uuid4()))
        if st not in (200, 201):
            raise RuntimeError(f"commit-new failed ({st}): {resp}")
        return resp

    def get_node(self, node_id: str) -> Dict[str, Any]:
        st, resp = self._req("GET", f"/v1/nodes/{node_id}")
        if st != 200:
            raise RuntimeError(f"get_node({node_id}) failed ({st}): {resp}")
        return resp

    def set_graph_public(self, root_node_id: str) -> Dict[str, Any]:
        st, resp = self._req(
            "POST",
            f"/v1/nodes/{root_node_id}/graph/access-policy",
            {"public": {"view": True}, "link": {"view": True}},
            idempotency_key=str(uuid.uuid4()),
        )
        if st not in (200, 202):
            raise RuntimeError(f"set_graph_public failed ({st}): {resp}")
        return resp

    def upload_text_artifacts(self, node_id: str, files: List[Tuple[str, str, str]]) -> int:
        """Upload [(filename, title, text_content), ...] onto a node via prepare -> PUT -> finalize."""
        if not files:
            return 0
        node = self.get_node(node_id)
        rev = int(node.get("revision", 1))
        items_req = []
        raw_map: Dict[str, bytes] = {}
        for fn, title, txt in files:
            raw = txt.encode("utf-8")
            raw_map[fn] = raw
            items_req.append({
                "filename": fn,
                "title": title,
                "artifact_type": "text",
                "media_type": "text/plain",
                "size_bytes": len(raw),
                "content_hash": f"sha256:{hashlib.sha256(raw).hexdigest()}",
            })
        st, prep = self._req(
            "POST",
            f"/v1/nodes/{node_id}/artifacts/uploads/prepare",
            {"expected_revision": rev, "items": items_req},
            idempotency_key=str(uuid.uuid4()),
        )
        if st != 200:
            raise RuntimeError(f"prepare upload failed ({st}): {prep}")

        batch_token = prep.get("batch_token")
        upload_items = prep.get("items") or prep.get("uploads") or []
        for idx, uitem in enumerate(upload_items):
            fn = uitem.get("filename") or files[idx][0]
            raw = raw_map.get(fn, files[idx][2].encode("utf-8"))
            put_url = uitem.get("upload_url") or uitem.get("url")
            put_headers = dict(uitem.get("headers") or {})
            if not put_url:
                continue
            if "Content-Type" not in put_headers and "content-type" not in {k.lower() for k in put_headers}:
                put_headers["Content-Type"] = "text/plain"
            req = urllib.request.Request(put_url, data=raw, headers=put_headers, method=uitem.get("method", "PUT"))
            with urllib.request.urlopen(req, timeout=25) as r:
                if r.status not in (200, 201, 204):
                    raise RuntimeError(f"PUT artifact {fn} failed: HTTP {r.status}")

        if batch_token:
            st_f, fin = self._req(
                "POST",
                f"/v1/nodes/{node_id}/artifacts/uploads/finalize",
                {"batch_token": batch_token},
                idempotency_key=str(uuid.uuid4()),
            )
            if st_f not in (200, 201):
                raise RuntimeError(f"finalize upload failed ({st_f}): {fin}")
        return len(files)


def _build_theory_markdown(section: str, theory: str, thms: List[Dict[str, Any]], fw_source: Optional[Dict[str, Any]]) -> Tuple[str, str]:
    n = len(thms)
    max_steps = max(int(t.get("inlined_steps", 1)) for t in thms)
    imp_n = sum(1 for t in thms if t.get("is_implicational"))
    dep_n = sum(1 for t in thms if t.get("has_dependent_transport"))
    summary = f"{n} standalone Lean 4.28 (0 sorry) proofs ({imp_n} implicational, {dep_n} dependent-type, max {max_steps} inlined steps)."
    lines = [
        f"# {theory} (`{section}`)",
        "",
        f"Pareto-filtered standalone Lean 4.28 proofs (`0 sorry`, `0 admit`, no Mathlib required) discovered by [MathMem]({LIVE_SITE_URL}) and mirrored to [`gnostrich/mathmem-math`]({GITHUB_ARCHIVE_URL}/tree/main/lean/MathMem/{section}/{theory}).",
        "",
    ]
    if fw_source and fw_source.get("flywheel_node_id"):
        fnid = fw_source["flywheel_node_id"]
        lines.append(f"**Flywheel lineage:** deterministically extracted from Flywheel node [`{fnid}`](https://flywheel.paradigma.inc/node/{fnid}) (`{fw_source.get('source', '')}`).")
        lines.append("")
    lines.extend([
        "## Exported Theorems",
        "",
        "| File | Kind | Distinct Ops | Hops | Inlined Steps |",
        "| --- | --- | ---: | ---: | ---: |",
    ])
    for t in thms:
        fname = Path(t["path"]).name
        kinds = []
        if t.get("is_implicational"):
            kinds.append("∀/→")
        if t.get("has_dependent_transport"):
            kinds.append("Dep")
        kind_s = "+".join(kinds) or "Eq"
        gh_url = f"{GITHUB_ARCHIVE_URL}/blob/main/{t['path']}"
        lines.append(f"| [`{fname}`]({gh_url}) | {kind_s} | {t.get('distinct_ops', 0)} | {t.get('hop_depth', 0)} | {t.get('inlined_steps', 1)} |")
    lines.extend([
        "",
        "## Verification",
        "",
        "Every `.lean` file attached to this node compiles standalone with Lean 4.28.0 (`lean <file>.lean` exits 0 with zero `sorry`/`admit`).",
    ])
    return summary, "\n".join(lines)


def main() -> int:
    ap = argparse.ArgumentParser(description="Sync curated MathMem Lean 4 archive onto Paradigma Flywheel.")
    ap.add_argument("--repo-dir", default="/home/antigravity/gnostrich/mathmem-math")
    ap.add_argument("--intake-json", default="/tmp/mm_blast/daily_intake.json", help="Optional intake lineage JSON")
    ap.add_argument("--max-general-theories", type=int, default=12, help="Cap GeneralAlgebra theory nodes on Flywheel to keep graph crisp")
    ap.add_argument("--skip-artifacts", action="store_true", help="Create nodes without uploading .lean artifacts")
    args = ap.parse_args()

    api_key = os.environ.get("FLYWHEEL_API_KEY", "").strip()
    if not api_key:
        print("ERROR: FLYWHEEL_API_KEY environment variable is not set.", file=sys.stderr)
        return 1

    repo_dir = Path(args.repo_dir)
    catalog = json.loads((repo_dir / "lean" / "catalog.json").read_text(encoding="utf-8"))
    state_path = repo_dir / "flywheel_map.json"
    state: Dict[str, Any] = json.loads(state_path.read_text(encoding="utf-8")) if state_path.exists() else {
        "root_node_id": "",
        "sections": {},
        "theories": {},
        "uploaded_files": {},
    }

    # Optional lineage map from daily_intake_theories.json
    fw_lineage: Dict[str, Dict[str, Any]] = {}
    intake_p = Path(args.intake_json)
    if intake_p.exists():
        try:
            raw_in = json.loads(intake_p.read_text(encoding="utf-8"))
            for rec in (raw_in.get("theories") or {}).values():
                if isinstance(rec, dict) and rec.get("name"):
                    fw_lineage[str(rec["name"])] = rec
        except Exception:
            pass

    fw = FlywheelClient(api_key)

    # 1. Create or reuse Root Node (brand-new dedicated graph, never touching private graphs)
    total_exp = int(catalog.get("total_exported_theorems", 0))
    total_lib = int(catalog.get("total_library_lemmas", 17629))
    sec_counts = catalog.get("section_counts", {})
    if not state.get("root_node_id"):
        root_title = "MathMem Formal Archive — Standalone Lean 4.28 Proofs (0 sorry)"
        root_summary = f"{total_exp} Pareto-filtered standalone Lean 4.28 (0 sorry) proofs from MathMem's {total_lib:,}-lemma library across OpenProblems, ExternalMath, SelfAlgebra, and GeneralAlgebra."
        root_content = "\n".join([
            "# MathMem Formal Archive",
            "",
            f"Curated, priority-ordered standalone **Lean 4.28.0 (`0 sorry`)** theorems discovered by [MathMem]({LIVE_SITE_URL}) and mirrored to GitHub at [`gnostrich/mathmem-math`]({GITHUB_ARCHIVE_URL}).",
            "",
            "## Priority Branches",
            f"- **OpenProblems:** {sec_counts.get('OpenProblems', 0)} proofs (Subfactors & Finite-Depth Commuting Squares — incremental formal building blocks, not a solution claim).",
            f"- **ExternalMath:** {sec_counts.get('ExternalMath', 0)} proofs on structures deterministically parsed from Paradigma Flywheel, `github.com/openai/math`, and Mathlib4.",
            f"- **SelfAlgebra:** {sec_counts.get('SelfAlgebra', 0)} proofs on `OrganismWiringAlgebra`.",
            f"- **GeneralAlgebra:** {sec_counts.get('GeneralAlgebra', 0)} top Pareto-nondominated proofs across named algebraic & categorical theories.",
            "",
            "## Selection & Verification",
            "Every proof passed a parameter-free structural filter (rejecting single-operator unary nesting and 1-step axiom echoes, then taking the per-theory Pareto frontier) and compiles standalone under Lean 4.28.0 with zero `sorry` and zero Mathlib dependency. Anyone may branch off any theory node to reproduce (`✓`), challenge (`✗`), or extend these theorems.",
        ])
        res = fw.create_node(root_title, root_summary, root_content)
        root_id = str(res["node"]["node_id"])
        state["root_node_id"] = root_id
        state["repository_id"] = res.get("repository_id")
        print(f"[flywheel] Created root node: {root_id} (https://flywheel.paradigma.inc/node/{root_id})")
        state_path.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")
    else:
        root_id = state["root_node_id"]
        print(f"[flywheel] Using existing root node: {root_id}")

    # 2. Ensure 4 priority section nodes
    for sec in ("OpenProblems", "ExternalMath", "SelfAlgebra", "GeneralAlgebra"):
        if sec not in state["sections"]:
            title, desc = SECTION_META[sec]
            content = f"# {title}\n\n{desc}\n\nGitHub mirror: [`lean/MathMem/{sec}/`]({GITHUB_ARCHIVE_URL}/tree/main/lean/MathMem/{sec})"
            res = fw.create_node(title, desc, content, parent_ids=[root_id])
            sid = str(res["node"]["node_id"])
            state["sections"][sec] = sid
            print(f"[flywheel] Created section {sec}: {sid}")
            state_path.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")

    # 3. Group theorems by (section, theory)
    grouped: Dict[Tuple[str, str], List[Dict[str, Any]]] = {}
    for t in catalog.get("theorems", []):
        grouped.setdefault((t["section"], t["theory"]), []).append(t)

    gen_published = 0
    nodes_created = 0
    artifacts_uploaded = 0

    for (sec, theory), thms in grouped.items():
        if sec == "GeneralAlgebra":
            if f"{sec}/{theory}" not in state["theories"] and gen_published >= args.max_general_theories:
                continue
            gen_published += 1

        tkey = f"{sec}/{theory}"
        sec_node_id = state["sections"][sec]
        if tkey not in state["theories"]:
            summ, body = _build_theory_markdown(sec, theory, thms, fw_lineage.get(theory))
            res = fw.create_node(f"{theory} ({len(thms)} Lean 4 proofs)", summ, body, parent_ids=[sec_node_id])
            tnid = str(res["node"]["node_id"])
            state["theories"][tkey] = tnid
            nodes_created += 1
            print(f"  [+node] {tkey:48s} -> {tnid}")
            state_path.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")
        else:
            tnid = state["theories"][tkey]

        if not args.skip_artifacts:
            already = set(state.get("uploaded_files", {}).get(tkey, []))
            to_upload: List[Tuple[str, str, str]] = []
            for t in thms:
                rel = t["path"]
                fname = Path(rel).name
                if fname in already:
                    continue
                fp = repo_dir / rel
                if fp.exists():
                    to_upload.append((fname, fname, fp.read_text(encoding="utf-8")))
            if to_upload:
                try:
                    n_up = fw.upload_text_artifacts(tnid, to_upload)
                    artifacts_uploaded += n_up
                    state.setdefault("uploaded_files", {}).setdefault(tkey, []).extend(x[0] for x in to_upload)
                    state_path.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")
                except Exception as exc:
                    print(f"  [warn] artifact upload on {tkey} ({tnid}): {exc}")

    # 4. Make graph public (idempotent)
    try:
        fw.set_graph_public(root_id)
        print(f"[flywheel] Graph sharing set to PUBLIC: https://flywheel.paradigma.inc/node/{root_id}")
    except Exception as exc:
        print(f"[flywheel] WARNING: set_graph_public failed: {exc}")

    print(f"[flywheel] Sync complete: root={root_id}, new_theory_nodes={nodes_created}, new_lean_artifacts={artifacts_uploaded}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
