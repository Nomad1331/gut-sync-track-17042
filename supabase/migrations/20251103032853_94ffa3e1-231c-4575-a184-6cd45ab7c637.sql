-- Add restrictive RLS policies to user_roles table to prevent unauthorized role modifications
-- These policies ensure only database triggers/functions can modify roles, not regular users

CREATE POLICY "Block unauthorized inserts on user_roles"
ON public.user_roles
FOR INSERT
TO authenticated
WITH CHECK (false);

CREATE POLICY "Block unauthorized updates on user_roles"
ON public.user_roles
FOR UPDATE
TO authenticated
USING (false);

CREATE POLICY "Block unauthorized deletes on user_roles"
ON public.user_roles
FOR DELETE
TO authenticated
USING (false);