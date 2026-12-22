import Link from "next/link";import {requireAdmin} from "@/lib/auth";import {InventoryPanel} from "@/components/inventory-panel";
export const dynamic="force-dynamic";
export default async function AdminInventoryPage(){await requireAdmin();return <main className="wrap page"><small className="eyebrow">STORE OPERATIONS</small><h1>Stock & Sales</h1><p>Record stock received and track paid sales, remaining quantities and gross profit.</p><p><Link href="/admin">← Back to admin</Link></p><InventoryPanel/></main>}
