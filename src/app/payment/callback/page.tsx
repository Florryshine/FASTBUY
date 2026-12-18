import {PaymentVerifier} from "@/components/payment-verifier";
export default async function PaymentCallback({searchParams}:{searchParams:Promise<{reference?:string;trxref?:string}>}){const p=await searchParams;return <PaymentVerifier reference={p.reference||p.trxref||""}/>}
