#!/bin/bash

# Input folder containing R1 and R2 FASTQ files
INPUT_FOLDER="/tmp/Nitin/"

# Output folder for processed FASTQ files
OUTPUT_FOLDER="/tmp/Nitin/Trimmed"

# Loop through all R1 FASTQ files in the input folder
for r1_file in "$INPUT_FOLDER"/*_R1_001.fastq.gz; do
    # Extract file name without extension
    filename=$(basename "$r1_file" _R1_001.fastq.gz)
    
    # Define R2 file name based on R1 file name
    r2_file="$INPUT_FOLDER/$filename"_R2_001.fastq.gz

    # Define output R1 file name with path
    output_r1="$OUTPUT_FOLDER/$filename"_R1_001.fastq.gz

    # Define output R2 file name with path
    output_r2="$OUTPUT_FOLDER/$filename"_R2_001.fastq.gz

    # Run fastp to trim adapters and perform quality control for paired-end data
     fastp --in1 "$r1_file" \
        --in2 "$r2_file" \
        --out1 "$output_r1" \
        --out2 "$output_r2" \
        --detect_adapter_for_pe \
        --thread 100 \
        --html "$OUTPUT_FOLDER/$filename"_report.html \
        --json "$OUTPUT_FOLDER/$filename"_report.json \
	--length_required 100 \
	--trim_poly_g  \
	--trim_poly_x
	
done
