

const fs = require('fs');
const path = require('path');

function cleanValue(v) {
  if (v === null || v === undefined) return '';
  if (typeof v === 'boolean') return v ? 'Y' : 'N';
  if (typeof v === 'string') {
    v = v.replace(/\r\n/g, ' ').replace(/\r/g, ' ').replace(/\n/g, ' ');
    v = v.replace(/\s+/g, ' ').trim();
    return v;
  }
  return String(v);
}

function cleanPipe(v) {
  v = cleanValue(v);
  if (typeof v === 'string') return v.replace(/\|/g, '/');
  return v;
}

function cleanKV(v) {
  v = cleanValue(v);
  if (typeof v === 'string') return v.replace(/\|/g, '/').replace(/:/g, ';');
  return v;
}

function csvEscape(field) {
  field = String(field);
  if (/["\n,]/.test(field)) {
    return '"' + field.replace(/"/g, '""') + '"';
  }
  return field;
}

const SCALAR_FIELDS = [
  'PartNumber', 'SKU', 'ProductName', 'ProductDescription', 'Manufacturer',
  'BrandName', 'PrimaryCategory', 'PrimarySubCategory', 'UPC', 'UnitPrice',
  'StandardPrice', 'LastStandardPrice', 'MSRP', 'MAP', 'PriceChangeDate',
  'ShipmentRecievedDate', 'Quantity', 'DisplayStatus', 'AvailableForSale',
  'SpecialOrder', 'OpportunityBuy', 'EnergyStartCompliant',
  'RequireCertification', 'Leasable', 'Virtual', 'CanExport', 'CanProvision',
  'IsOversized', 'Height', 'Length', 'Width', 'Weight',
  'DimensionalAirWeigth', 'DimensionalGroundWeight', 'ManufacturerLogo',
  'BrandLogo', 'PrimaryImage', 'ResrouceURL',
];

const HEADER = [
  'ProductID', 'PartNumber', 'SKU', 'ProductName', 'ProductDescription',
  'Manufacturer', 'BrandName', 'PrimaryCategory', 'PrimarySubCategory', 'UPC',
  'UnitPrice', 'StandardPrice', 'LastStandardPrice', 'MSRP', 'MAP',
  'PriceChangeDate', 'ShipmentRecievedDate', 'Quantity', 'DisplayStatus',
  'AvailableForSale', 'SpecialOrder', 'OpportunityBuy', 'EnergyStartCompliant',
  'RequireCertification', 'Leasable', 'Virtual', 'CanExport', 'CanProvision',
  'IsOversized', 'Height', 'Length', 'Width', 'Weight', 'DimensionalAirWeigth',
  'DimensionalGroundWeight', 'ManufacturerLogo', 'BrandLogo', 'PrimaryImage',
  'ResrouceURL', 'ImageURLs', 'DocumentURLs', 'Features',
  'EnvironmentalFeatures', 'OtherFeatures', 'Categories', 'RelatedProducts',
  'Accessories',
];

function convert(inputPath, outputPath) {
  const raw = fs.readFileSync(inputPath, 'utf8');
  const data = JSON.parse(raw);

  const lines = [];
  lines.push(HEADER.map(csvEscape).join(','));

  data.forEach((d, idx) => {
    const row = [];
    row.push(String(idx + 1));

    for (const f of SCALAR_FIELDS) {
      row.push(csvEscape(cleanValue(d[f])));
    }

    const images = (d.Images || []).map(im => cleanPipe(im.ResourceUrl));
    row.push(csvEscape(images.join('|')));

    const docs = (d.Documents || []).map(doc => cleanPipe(doc.ResourceUrl));
    row.push(csvEscape(docs.join('|')));

    const feats = (d.Features || []).map(f => `${cleanKV(f.Name)}:${cleanKV(f.Value)}`);
    row.push(csvEscape(feats.join('|')));

    const envfeats = (d.EnvironmentalFeatures || []).map(f => `${cleanKV(f.Name)}:${cleanKV(f.Value)}`);
    row.push(csvEscape(envfeats.join('|')));

    const otherfeats = (d.OtherFeatures || []).map(f => `${cleanKV(f.Name)}:${cleanKV(f.Value)}`);
    row.push(csvEscape(otherfeats.join('|')));

    const cats = [];
    (d.Categories || []).forEach(cat => {
      const cname = cleanPipe(cat.Name);
      const subs = cat.SubCategories || [];
      if (subs.length > 0) {
        subs.forEach(sub => cats.push(`${cname}>${cleanPipe(sub.Name)}`));
      } else {
        cats.push(cname);
      }
    });
    row.push(csvEscape(cats.join('|')));

    const related = (d.Relatedproducts || []).map(rp => cleanPipe(rp));
    row.push(csvEscape(related.join('|')));

    const accs = (d.Accessories || []).map(acc => {
      if (acc && typeof acc === 'object') {
        return cleanPipe(acc.PartNumber || acc.Name || JSON.stringify(acc));
      }
      return cleanPipe(acc);
    });
    row.push(csvEscape(accs.join('|')));

    lines.push(row.join(','));
  });

  fs.writeFileSync(outputPath, lines.join('\n') + '\n', 'utf8');
  console.log(`Done. ${data.length} records written to: ${outputPath}`);
}

const args = process.argv.slice(2);
if (args.length < 1) {
  console.log('Usage: node convert_products.js <input_json_file> [output_csv_file]');
  process.exit(1);
}

const inputPath = args[0];
const outputPath = args[1] || path.join(path.dirname(path.resolve(inputPath)), 'products_flat.csv');

convert(inputPath, outputPath);
