[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Replace"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[BindToDefaultDestination = true]
shared Calendar = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Calendar.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 1, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true])
in
  #"Promoted headers";
[BindToDefaultDestination = true]
shared Customers = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Customers.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 13, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"CustomerKey", Int64.Type}, {"Prefix", type text}, {"FirstName", type text}, {"LastName", type text}, {"BirthDate", type text}, {"MaritalStatus", type text}, {"Gender", type text}, {"EmailAddress", type text}, {"AnnualIncome", type text}, {"TotalChildren", Int64.Type}, {"EducationLevel", type text}, {"Occupation", type text}, {"HomeOwner", type text}})
in
  #"Changed column type";
[BindToDefaultDestination = true]
shared Product_Categories = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Product_Categories.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 2, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductCategoryKey", Int64.Type}, {"CategoryName", type text}}),
  #"Removed duplicates" = Table.Distinct(#"Changed column type", {"ProductCategoryKey"})
in
  #"Removed duplicates";
[BindToDefaultDestination = true]
shared Product_Subcategories = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Product_Subcategories.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 3, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductSubcategoryKey", Int64.Type}, {"SubcategoryName", type text}, {"ProductCategoryKey", Int64.Type}}),
  #"Removed blank rows" = Table.SelectRows(#"Changed column type", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
  #"Duplicated column" = Table.DuplicateColumn(#"Removed blank rows", "SubcategoryName", "SubcategoryName_New"),
  #"Split column by delimiter" = Table.SplitColumn(#"Duplicated column", "SubcategoryName_New", Splitter.SplitTextByDelimiter(" "), {"SubcategoryName_New.1", "SubcategoryName_New.2", "SubcategoryName_New.3"}),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Split column by delimiter", {{"SubcategoryName_New.1", type text}, {"SubcategoryName_New.2", type text}, {"SubcategoryName_New.3", type text}}),
  #"Reordered columns" = Table.ReorderColumns(#"Changed column type 1", {"ProductSubcategoryKey", "SubcategoryName", "SubcategoryName_New.1", "SubcategoryName_New.2", "SubcategoryName_New.3", "ProductCategoryKey"}),
  #"Renamed columns" = Table.RenameColumns(#"Reordered columns", {{"SubcategoryName_New.3", "SubcategoryName_New3"}, {"SubcategoryName_New.2", "SubcategoryName_New2"}, {"SubcategoryName_New.1", "SubcategoryName_New1"}}),
  #"Uppercased text" = Table.TransformColumns(#"Renamed columns", {{"SubcategoryName", each Text.Upper(_), type nullable text}}),
  #"Removed duplicates" = Table.Distinct(#"Uppercased text", {"ProductSubcategoryKey"}),
  #"Marked key columns" = Table.AddKey(#"Removed duplicates", {"ProductSubcategoryKey"}, false)
in
  #"Marked key columns";
[BindToDefaultDestination = true]
shared Products = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Products.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 11, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductKey", Int64.Type}, {"ProductSubcategoryKey", Int64.Type}, {"ProductSKU", type text}, {"ProductName", type text}, {"ModelName", type text}, {"ProductDescription", type text}, {"ProductColor", type text}, {"ProductSize", type text}, {"ProductStyle", type text}, {"ProductCost", type number}, {"ProductPrice", type number}}),
  #"Merged queries" = Table.NestedJoin(#"Changed column type", {"ProductSubcategoryKey"}, Merge, {"ProductSubcategoryKey"}, "Merge", JoinKind.LeftOuter),
  #"Expanded Merge" = Table.ExpandTableColumn(#"Merged queries", "Merge", {"ProductSubcategoryKey", "SubcategoryName", "SubcategoryName_New1", "SubcategoryName_New2", "SubcategoryName_New3", "ProductCategoryKey", "Product_Categories.ProductCategoryKey", "Product_Categories.CategoryName"}, {"ProductSubcategoryKey.1", "SubcategoryName", "SubcategoryName_New1", "SubcategoryName_New2", "SubcategoryName_New3", "ProductCategoryKey", "Product_Categories.ProductCategoryKey", "Product_Categories.CategoryName"})
in
  #"Expanded Merge";
[BindToDefaultDestination = true]
shared Returns = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Returns.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 4, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ReturnDate", type text}, {"TerritoryKey", Int64.Type}, {"ProductKey", Int64.Type}, {"ReturnQuantity", Int64.Type}})
in
  #"Changed column type";
[BindToDefaultDestination = true]
shared Sales_2016 = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Sales_2016.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 8, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"OrderDate", type text}, {"StockDate", type text}, {"OrderNumber", type text}, {"ProductKey", Int64.Type}, {"CustomerKey", Int64.Type}, {"TerritoryKey", Int64.Type}, {"OrderLineItem", Int64.Type}, {"OrderQuantity", Int64.Type}})
in
  #"Changed column type";
[BindToDefaultDestination = true]
shared Sales_2017 = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Sales_2017.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 8, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"OrderDate", type text}, {"StockDate", type text}, {"OrderNumber", type text}, {"ProductKey", Int64.Type}, {"CustomerKey", Int64.Type}, {"TerritoryKey", Int64.Type}, {"OrderLineItem", Int64.Type}, {"OrderQuantity", Int64.Type}})
in
  #"Changed column type";
[BindToDefaultDestination = true]
shared Territories = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "27c07f17-38ee-4e29-8620-cf723843d7b8"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "AdventureWorks"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "Git Parameterized"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Territories.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 5", [Delimiter = ",", Columns = 4, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"SalesTerritoryKey", Int64.Type}, {"Region", type text}, {"Country", type text}, {"Continent", type text}})
in
  #"Changed column type";
shared DefaultDestination = Lakehouse.Contents([EnableFolding = false]){[workspaceId = "8982f8dc-796c-4e25-b92d-10667228352d"]}[Data]{[lakehouseId = "af3eff72-e1be-465a-955e-da4a557d2b9e"]}[Data];
[BindToDefaultDestination = true]
shared Merge = let
  Source = Table.NestedJoin(Product_Subcategories, {"ProductCategoryKey"}, Product_Categories, {"ProductCategoryKey"}, "Product_Categories", JoinKind.LeftOuter),
  #"Expanded Product_Categories" = Table.ExpandTableColumn(Source, "Product_Categories", {"ProductCategoryKey", "CategoryName"}, {"Product_Categories.ProductCategoryKey", "Product_Categories.CategoryName"}),
  #"Inserted conditional column" = Table.AddColumn(#"Expanded Product_Categories", "Custom_FLG", each if [ProductCategoryKey] = 1 then "One" else if [ProductCategoryKey] = 2 then "Two" else if [ProductCategoryKey] = 3 then "Three" else if [ProductCategoryKey] = 4 then "Four" else "")
in
  #"Inserted conditional column";
