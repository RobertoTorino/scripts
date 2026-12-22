const fs = require("fs");
const csv = require("csvtojson");

const csvFilePath = "costs.csv";
const jsonFilePath = "costs-new.json";

csv()
  .fromFile(csvFilePath)
  .then((jsonObj) => {
    // Save the JSON object to a file
    fs.writeFileSync(jsonFilePath, JSON.stringify(jsonObj, null, 2));
    console.log(`Conversion successful. JSON file saved at: ${jsonFilePath}`);
  })
  .catch((err) => console.error(err));
