-- Add an optional per-column WIP limit to task_statuses.
--
-- null means unlimited (the default for every existing row). The board reads
-- wip_limit to render "count/limit" on the column header and to block a drag
-- into a full column, so it lives only here — unlike name/color/isTerminal it
-- is not denormalized onto tasks.

ALTER TABLE "task_statuses" ADD COLUMN "wip_limit" integer;
