-- A name field: filled in with the signer's name when they sign, the way a
-- date field is filled in with the day. The signer does not type it.
--
-- This fork's copy differs from upstream's: it also keeps 'job_title' and
-- 'company', which this fork's 20261118090000_signer_details.sql added. That
-- migration had already run on this fork's databases when this one arrived
-- from upstream, so this one runs after it there. Upstream's copy, without
-- those two types, would drop them from the check, and fail outright on a
-- database that has a Job title or Company box. A later migration that
-- re-adds fields_type_check must list them too.

alter table public.fields
  drop constraint if exists fields_type_check;

alter table public.fields
  add constraint fields_type_check check (
    type in (
      'signature',
      'initials',
      'date',
      'name',
      'text',
      'checkbox',
      'number',
      'dropdown',
      'radio',
      'job_title',
      'company'
    )
  );
