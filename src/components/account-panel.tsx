"use client";
import { useEffect, useState } from "react";
import type { AuthChangeEvent, Session, User } from "@supabase/supabase-js";
import { createBrowserSupabaseClient } from "@/lib/supabase/browser";

export function AccountPanel() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [name, setName] = useState("");
  const [mode, setMode] = useState<"signin" | "signup">("signin");
  const [user, setUser] = useState<User | null>(null);
  const [orders, setOrders] = useState<any[]>([]);
  const [message, setMessage] = useState("");

  useEffect(() => {
    try {
      const supabase = createBrowserSupabaseClient();
      supabase.auth.getUser().then(({ data }) => setUser(data.user));
      const { data } = supabase.auth.onAuthStateChange(
        (_event: AuthChangeEvent, session: Session | null) => setUser(session?.user ?? null),
      );
      return () => data.subscription.unsubscribe();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Supabase is not configured.");
    }
  }, []);

  useEffect(() => {
    if (user) fetch("/api/account/orders").then((response) => response.json()).then((json) => setOrders(json.orders ?? []));
  }, [user]);

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setMessage("");
    try {
      const supabase = createBrowserSupabaseClient();
      const result = mode === "signin"
        ? await supabase.auth.signInWithPassword({ email, password })
        : await supabase.auth.signUp({ email, password, options: { data: { full_name: name } } });
      if (result.error) throw result.error;
      setMessage(mode === "signup" ? "Check your email to confirm your account." : "Signed in successfully.");
      if (result.data.session) { setUser(result.data.user); const next = new URLSearchParams(window.location.search).get("next"); if (next === "/checkout") window.location.assign("/checkout"); }
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Authentication failed.");
    }
  }

  async function logout() {
    const supabase = createBrowserSupabaseClient();
    await supabase.auth.signOut();
    setUser(null);
    setOrders([]);
  }

  if (user) {
    return (
      <div className="account-panel">
        <p>Signed in as <b>{user.email}</b></p>
        <button onClick={logout}>Sign out</button>
        <h2>Your orders</h2>
        {orders.length ? orders.map((order) => (
          <article className="admin-order" key={order.id}>
            <b>{order.order_number}</b>
            <span>₦{(order.total_kobo / 100).toLocaleString()} · {order.order_status} · {order.payment_status}</span>
            <small>{(order.order_items ?? []).map((item: any) => item.product_name + " × " + item.quantity).join(", ")}</small>
          </article>
        )) : <p>Your orders will appear here.</p>}
      </div>
    );
  }

  return (
    <form className="checkout account-form" onSubmit={submit}>
      <h2>{mode === "signin" ? "Welcome back" : "Create your account"}</h2>
      {mode === "signup" && <label>Full name<input value={name} onChange={(event) => setName(event.target.value)} required /></label>}
      <label>Email<input type="email" value={email} onChange={(event) => setEmail(event.target.value)} required /></label>
      <label>Password<input type="password" minLength={8} value={password} onChange={(event) => setPassword(event.target.value)} required /></label>
      <button className="btn">{mode === "signin" ? "Sign in" : "Create account"}</button>
      <button type="button" onClick={() => setMode(mode === "signin" ? "signup" : "signin")}>
        {mode === "signin" ? "New here? Create an account" : "Already registered? Sign in"}
      </button>
      {message && <p role="status">{message}</p>}
    </form>
  );
}
