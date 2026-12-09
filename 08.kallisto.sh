kallisto index -i centroids.fasta.index centroids.fasta 
kallisto quant
kallisto quant -i centroids.fasta.index -o kallisto-G0-1  /tmp/Nitin/Trimmed/G0-1_S1_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/G0-1_S1_L002_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-G0-3 /tmp/Nitin/Trimmed/G0-3_S54_L001_R1_001.fastq.gz /tmp/Nitin/Trimmed/G0-3_S54_L001_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-G24-1 /tmp/Nitin/Trimmed/G24-1_S3_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/G24-1_S3_L002_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-G24-2 /tmp/Nitin/Trimmed/G24-2_S3_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/G24-2_S3_L002_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-G24-3 /tmp/Nitin/Trimmed/G24-3_S4_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/G24-3_S4_L002_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-G48-1 /tmp/Nitin/Trimmed/G48-1_S5_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/G48-1_S5_L002_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-G48-3 /tmp/Nitin/Trimmed/G48-3_S55_L001_R1_001.fastq.gz /tmp/Nitin/Trimmed/G48-3_S55_L001_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-GC-1 /tmp/Nitin/Trimmed/GC-1_S7_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/GC-1_S7_L002_R2_001.fastq.gz -t 150 
kallisto quant -i centroids.fasta.index -o kallisto-GC-2 /tmp/Nitin/Trimmed/GC-2_S8_L002_R1_001.fastq.gz /tmp/Nitin/Trimmed/GC-2_S8_L002_R2_001.fastq.gz -t 150 