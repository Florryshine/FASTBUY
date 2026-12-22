import {describe,it,expect} from "vitest";
import {slugifyProductName} from "./product-form";
describe("slugifyProductName",()=>{
 it("turns a product name into a URL-safe slug",()=>expect(slugifyProductName("Milo 400g")).toBe("milo-400g"));
 it("normalizes punctuation and repeated spaces",()=>expect(slugifyProductName("Indomie  Chicken Noodles!")).toBe("indomie-chicken-noodles"));
 it("returns an empty string for blank input",()=>expect(slugifyProductName("   ")).toBe(""));
});
