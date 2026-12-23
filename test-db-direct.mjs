import { createClient } from "@supabase/supabase-js";

const supabase = createClient(
  "https://vaygtgkqoxkcdjhczaqt.supabase.co",
  process.env.VITE_SUPABASE_ANON_KEY
);

async function testDatabase() {
  console.log("🔍 Testing database connection...");

  // Test basic connection with fee fields
  const { data: basicData, error: basicError } = await supabase
    .from("deployed_objects")
    .select(
      "id, name, interaction_fee_amount, interaction_fee, fee_usdt, fee_usdc"
    )
    .limit(5);

  if (basicError) {
    console.error("❌ Error:", basicError);
    return;
  }

  console.log("✅ Raw data from database:");
  console.log(JSON.stringify(basicData, null, 2));

  // Check column names
  console.log("\n🔍 Checking column existence...");
  const { data: columnData, error: columnError } = await supabase
    .rpc("get_table_columns", { table_name: "deployed_objects" })
    .single();

  if (columnError) {
    console.log("ℹ️ Could not check columns:", columnError.message);
  } else {
    console.log("Columns:", columnData);
  }
}

testDatabase().catch(console.error);
