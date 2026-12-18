import { mkdir, readFile, writeFile } from "node:fs/promises";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const projectRoot = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const sourcePath = resolve(projectRoot, "database/product-image-sources.json");
const outputDirectory = resolve(projectRoot, "frontend-next/public/images/products");
const qrOutputPath = resolve(projectRoot, "frontend-next/public/images/qr-code.png");

const { products, qrCodeUrl } = JSON.parse(await readFile(sourcePath, "utf8"));
await mkdir(outputDirectory, { recursive: true });
await mkdir(dirname(qrOutputPath), { recursive: true });

let downloaded = 0;
const failed = [];

async function downloadProduct(product) {
    const outputPath = resolve(outputDirectory, `${product.id}.webp`);

    try {
        const response = await fetch(product.sourceUrl);
        if (!response.ok) throw new Error(`HTTP ${response.status}`);

        const image = new Uint8Array(await response.arrayBuffer());
        if (image.length === 0) throw new Error("Empty image response");

        await writeFile(outputPath, image);
        downloaded += 1;
    } catch (error) {
        failed.push({ id: product.id, title: product.title, error: error.message });
    }
}

for (let index = 0; index < products.length; index += 8) {
    const batch = products.slice(index, index + 8);
    await Promise.all(batch.map(downloadProduct));
    console.log(`Processed ${Math.min(index + batch.length, products.length)} of ${products.length}`);
}

try {
    const response = await fetch(qrCodeUrl);
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    await writeFile(qrOutputPath, new Uint8Array(await response.arrayBuffer()));
} catch (error) {
    console.warn("QR image was not downloaded:", error.message);
}

console.log(`Downloaded ${downloaded} of ${products.length} product images.`);
if (failed.length) {
    console.error("Failed downloads:", failed);
    process.exitCode = 1;
}
