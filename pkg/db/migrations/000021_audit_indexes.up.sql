-- SPDX-FileCopyrightText: 2026 FOSSology contributors
-- SPDX-License-Identifier: GPL-2.0-only

-- GET /audits/{audit_id}/changes filters change_logs by audit_id. PostgreSQL
-- does not index the referencing column of a foreign key by itself.
CREATE INDEX IF NOT EXISTS idx_change_logs_audit_id
ON change_logs (audit_id);

-- GET /audits returns the newest audits first, one page at a time.
CREATE INDEX IF NOT EXISTS idx_audits_timestamp
ON audits ("timestamp" DESC);
