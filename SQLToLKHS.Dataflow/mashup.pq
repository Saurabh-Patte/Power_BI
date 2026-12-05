[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "EMEA_DRT_FW10_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared EMEA_DRT_FW10 = let
  Source = Sql.Database("saurabh", "My_Analytics"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "EMEA_DRT_FW10"]}[Data]
in
  #"Navigation 1";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Universal_TD_Data_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared Universal_TD_Data = let
  Source = Sql.Database("Saurabh", "My_Analytics"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Universal_TD_Data"]}[Data]
in
  #"Navigation 1";
shared Universal_TD_Data_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "f6f37e29-3a0a-4113-b788-41558f43c488"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "841c8d82-2183-4b16-813a-e97630c914bf"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "Universal_TD_Data051226", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared EMEA_DRT_FW10_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "f6f37e29-3a0a-4113-b788-41558f43c488"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "841c8d82-2183-4b16-813a-e97630c914bf"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "EMEA_DRT_FW10051226", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
