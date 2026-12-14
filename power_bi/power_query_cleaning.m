// Power Query (M) Script — Retail Transaction Cleaning & Standardization
let
    Source = Csv.Document(
        File.Contents("data/raw_retail_transactions.csv"),
        [Delimiter=",", Columns=11, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),

    // 1. Standardize Region & Category text (trim whitespace + Proper Case)
    TrimmedText = Table.TransformColumns(PromotedHeaders, {
        {"region", each Text.Proper(Text.Trim(_)), type text},
        {"category", each Text.Proper(Text.Trim(_)), type text},
        {"transaction_id", Text.Trim, type text}
    }),

    // 2. Remove exact duplicate transactions
    Deduplicated = Table.Distinct(TrimmedText, {"transaction_id"}),

    // 3. Parse mixed date formats (ISO, MM/DD/YYYY, DD-MMM-YYYY)
    ParsedDates = Table.TransformColumns(Deduplicated, {
        {"order_date", each Date.FromText(_, [Culture="en-US"]), type date}
    }),

    // 4. Handle missing discount_pct values (replace null/blank with 0)
    ReplacedNulls = Table.ReplaceValue(ParsedDates, "", "0", Replacer.ReplaceValue, {"discount_pct"}),

    // 5. Enforce data types
    TypedTable = Table.TransformColumnTypes(ReplacedNulls, {
        {"quantity", Int64.Type},
        {"unit_price", type number},
        {"discount_pct", type number},
        {"net_revenue", type number},
        {"profit", type number}
    })
in
    TypedTable
