const pdfParse = require('pdf-parse').default || require('pdf-parse');
const fs = require('fs');

async function extractPdf() {
  const dataBuffer = fs.readFileSync('/workspace/projects/hobo-catalog.pdf');
  
  try {
    const data = await pdfParse(dataBuffer, { max: 50 }); // 只读取前50页
    
    console.log('=== PDF Info ===');
    console.log('Pages:', data.numpages);
    console.log('\n=== Content Preview ===\n');
    console.log(data.text.substring(0, 10000));
    
  } catch (error) {
    console.error('Error:', error.message);
  }
}

extractPdf();
