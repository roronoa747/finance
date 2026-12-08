-- Migration: 000010_push_forte.sql
-- Forte (ForteApp) as a bank of bank pushes: the push_stats bank list gets 'forte'. Adds only.
-- Rollback (with the code only): restore the 000009 CHECK after DELETE FROM app.push_stats WHERE bank = 'forte';

ALTER TABLE app.push_stats DROP CONSTRAINT IF EXISTS push_stats_bank_check;
ALTER TABLE app.push_stats ADD CONSTRAINT push_stats_bank_check
    CHECK (bank IN ('kaspi', 'freedom', 'halyk', 'forte', 'unknown'));
