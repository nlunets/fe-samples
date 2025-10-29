# fe-samples
Some FE Samples

## ValueListRelevantQualifiers

This sample demonstrates the usage of the `ValueListRelevantQualifiers` annotation in SAP Fiori Elements applications. The example showcases how to dynamically control which value help (value list) is used based on the current state of other properties in the entity.

### Key Features

- **Dynamic Value Help Selection**: Uses `ValueListRelevantQualifiers` annotation to conditionally select different value lists based on the `IsActive` property, this can be any property
- **Multiple Value Lists**: Defines three different value lists for the same property:
  - Default: "Only Inactive Values" (filters for inactive entries)
  - `OnlyActive`: "Only Active Values" (filters for active entries only)
  - `AllOfThem`: "All Values" (shows all entries without filtering)

### How it Works

The `PropertyWithValueHelp` field uses the `ValueListRelevantQualifiers` annotation with a conditional expression:
- When `ShowOnlyActive` is `true`, it uses the `OnlyActive` qualifier
- When `ShowOnlyActive` is `false`, it uses the `AllOfThem` qualifier
- The default value list is used as fallback and by default on the ListReport

This allows the value help to dynamically adapt its content based on the current state of the form, providing a better user experience by showing only relevant options.

### Running the Sample

```bash
cd ValueListRelevantQualifiers
npm install
npm start
```

The application will open in your browser with a mock server providing sample data to demonstrate the dynamic value help behavior.
