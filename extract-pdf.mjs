import('pdf-parse').then(async (module) => {
  const fs = await import('fs');
  const pdfParse = module.default;
  
  const dataBuffer = fs.readFileSync('/workspace/projects/hobo-catalog.pdf');
  
  try {
    const data = await pdfParse(dataBuffer, { max: 30 });
    
    console.log('=== PDF Info ===');
    console.log('Pages:', data.numpages);
    console.log('\n=== Content Preview ===\n');
    console.log(data.text.substring(0, 15000));
    
  } catch (error) {
    console.error('Error:', error.message);
  }
}).catch(err => console.error('Import error:', err));
