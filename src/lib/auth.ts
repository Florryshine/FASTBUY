import {redirect} from "next/navigation";import {createServerSupabaseClient} from "@/lib/supabase/server";
export async function getCurrentUser(){const s=await createServerSupabaseClient();const {data:{user},error}=await s.auth.getUser();return error?null:user;}
export async function requireAdmin(){const user=await getCurrentUser();if(!user)redirect("/account?next=/admin");const s=await createServerSupabaseClient();const {data:profile}=await s.from("profiles").select("role,full_name").eq("id",user.id).maybeSingle();if(profile?.role!=="admin")redirect("/");return {user,profile};}
