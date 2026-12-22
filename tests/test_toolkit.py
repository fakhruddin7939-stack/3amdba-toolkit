"""Offline safety regression checks for the shipped scripts, not an Oracle parser."""
import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = json.loads((ROOT / "manifest.json").read_text())
DENY = re.compile(r"\b(?:INSERT|UPDATE|DELETE|MERGE|ALTER|DROP|CREATE|TRUNCATE|GRANT|REVOKE|COMMIT|ROLLBACK|EXEC(?:UTE)?|BEGIN|DECLARE|CALL|LOCK|SHUTDOWN|STARTUP|HOST|SPOOL|CONNECT|INTO|FOR\s+UPDATE|DBMS_[A-Z_]+|UTL_[A-Z_]+)\b", re.I)

def inspect(text, views, expected):
    # Deliberately strict subset for these simple shipped diagnostics.
    sql = "\n".join(line for line in text.splitlines() if not line.lstrip().startswith("--"))
    if "/*" in sql or "--" in sql or "@" in sql or "&" in sql or "\\" in sql:
        raise ValueError("unsupported SQL syntax")
    if not sql.strip().endswith(";"):
        raise ValueError("missing final semicolon")
    statements = [s.strip() for s in sql.split(";") if s.strip()]
    if len(statements) != expected:
        raise ValueError("unexpected statement count")
    used = []
    for stmt in statements:
        if not re.match(r"SELECT\s", stmt, re.I) or DENY.search(stmt):
            raise ValueError("not an approved diagnostic")
        if re.search(r"(?im)^\s*(?:!|#|EXIT|QUIT|WHENEVER|SET|START|PROMPT|ACCEPT)\b", stmt):
            raise ValueError("SQL*Plus directive")
        used += re.findall(r"\b(?:FROM|JOIN)\s+([A-Z_$#0-9]+)", stmt.upper())
    if sorted(used) != sorted(views):
        raise ValueError("unexpected views")

class TestToolkit(unittest.TestCase):
    def test_exact_file_inventory(self):
        self.assertEqual(set(MANIFEST), {str(p.relative_to(ROOT)) for p in ROOT.rglob("*.sql")})
        self.assertEqual(len(MANIFEST), 8)

    def test_offline_safety_and_sources(self):
        for path, info in MANIFEST.items():
            with self.subTest(path=path):
                text = (ROOT / path).read_text()
                self.assertIn("https://docs.oracle.com/", text)
                self.assertIn("19c", info["documented_versions"])
                inspect(text, info["views"], info["statements"])

    def test_unsafe_examples(self):
        cases = [
            "DELETE FROM V$SESSION;", "SELECT * FROM V$SESSION FOR UPDATE;",
            "SELECT * FROM V$SESSION; DROP TABLE t;", "SELECT * FROM V$SESSION@remote;",
            "SELECT DBMS_LOCK.SLEEP(2) FROM V$SESSION;", "SELECT * FROM DBA_USERS;",
            "HOST ls;", "SELECT * FROM V$SESSION", "SELECT * FROM V$SESSION; EXEC p;",
            "SELECT * FROM V$SESSION;\nSPOOL file;", "SELECT * FROM V$SESSION; /* sneaky */",
        ]
        for sql in cases:
            with self.subTest(sql=sql):
                with self.assertRaises(ValueError):
                    inspect(sql, ["V$SESSION"], 1)

    def test_positive_with_comments(self):
        inspect("-- comments may say DROP\nSELECT sid FROM v$session;", ["V$SESSION"], 1)

    def test_review_docs(self):
        for path in ("README.md","ARCHITECTURE.md","CONTRIBUTING.md","SECURITY.md","LICENSE","docs/COMPATIBILITY.md","docs/RELEASE_AND_ADOPTION.md",".github/workflows/offline.yml"):
            self.assertTrue((ROOT / path).is_file(), path)

if __name__ == "__main__":
    unittest.main()
