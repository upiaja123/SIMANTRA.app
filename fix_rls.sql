-- Enable RLS logic for profiles
-- 1. Allow users to insert their *own* profile during sign up
CREATE POLICY "Enable insert for authenticated users only" ON "public"."profiles"
AS PERMISSIVE FOR INSERT
TO authenticated
WITH CHECK ((auth.uid() = id));

-- 2. Allow users to view their *own* profile
CREATE POLICY "Enable select for users based on user_id" ON "public"."profiles"
AS PERMISSIVE FOR SELECT
TO authenticated
USING ((auth.uid() = id));

-- 3. Allow users to update their *own* profile
CREATE POLICY "Enable update for users based on user_id" ON "public"."profiles"
AS PERMISSIVE FOR UPDATE
TO authenticated
USING ((auth.uid() = id))
WITH CHECK ((auth.uid() = id));

-- 4. Allow public read of cemeteries (pemakaman) and plots (lahan_makam)
CREATE POLICY "Enable read access for all users" ON "public"."pemakaman"
AS PERMISSIVE FOR SELECT
TO public
USING (true);

CREATE POLICY "Enable read access for all users" ON "public"."lahan_makam"
AS PERMISSIVE FOR SELECT
TO public
USING (true);
