import {describe,it,expect} from "vitest";
import {summarizeInventoryMovements} from "./inventory";
describe("summarizeInventoryMovements",()=>{
 it("separates stock received from paid sales and computes gross profit",()=>{
  expect(summarizeInventoryMovements([
   {movement_type:"stock_in",quantity:50,unit_cost_kobo:6000000,unit_price_kobo:0},
   {movement_type:"sale",quantity:1,unit_cost_kobo:6000000,unit_price_kobo:7000000}
  ])).toEqual({received:50,sold:1,revenueKobo:7000000,costKobo:6000000,grossProfitKobo:1000000});
 });
 it("does not count pending checkouts because they have no sale movement",()=>{
  expect(summarizeInventoryMovements([{movement_type:"stock_in",quantity:12,unit_cost_kobo:20000,unit_price_kobo:0}])).toEqual({received:12,sold:0,revenueKobo:0,costKobo:0,grossProfitKobo:0});
 });
});
