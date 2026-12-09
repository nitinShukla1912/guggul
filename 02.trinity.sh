docker run --rm -v`pwd`:`pwd` trinityrnaseq/trinityrnaseq Trinity  --seqType fq --max_memory 500G --samples_file `pwd`/samples_file --CPU 150 --output `pwd`/trinity_out_dir


'cond_A	cond_A_rep1	/tmp/Nitin/Trimmed/G0-1_S1_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G0-1_S1_L002_R2_001.fastq.gz
cond_A	cond_A_rep2	/tmp/Nitin/Trimmed/G0-3_S54_L001_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G0-3_S54_L001_R2_001.fastq.gz
cond_B	cond_B_rep1	/tmp/Nitin/Trimmed/G24-1_S3_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G24-1_S3_L002_R2_001.fastq.gz
cond_B	cond_B_rep2	/tmp/Nitin/Trimmed/G24-2_S3_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G24-2_S3_L002_R2_001.fastq.gz
cond_B	cond_B_rep3	/tmp/Nitin/Trimmed/G24-3_S4_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G24-3_S4_L002_R2_001.fastq.gz
cond_C	cond_C_rep1	/tmp/Nitin/Trimmed/G48-1_S5_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G48-1_S5_L002_R2_001.fastq.gz
cond_C	cond_C_rep2	/tmp/Nitin/Trimmed/G48-3_S55_L001_R1_001.fastq.gz	/tmp/Nitin/Trimmed/G48-3_S55_L001_R2_001.fastq.gz
cond_D	cond_D_rep1	/tmp/Nitin/Trimmed/GC-1_S7_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/GC-1_S7_L002_R2_001.fastq.gz
cond_D	cond_D_rep2	/tmp/Nitin/Trimmed/GC-2_S8_L002_R1_001.fastq.gz	/tmp/Nitin/Trimmed/GC-2_S8_L002_R2_001.fastq.gz
'


grep -c ">" trinity_out_dir.Trinity.fasta


quast.py trinity_out_dir.Trinity.fasta -o Quast-trinity_out_dir.Trinity.fasta

seqkit seq -m 1000 trinity_out_dir.Trinity.fasta -o trinity_out_dir.Trinity.1000.fasta
seqkit sort -lr trinity_out_dir.Trinity.1000.fasta -o trinity_out_dir.Trinity.1000.sorted.fasta