docker run --rm -v $(pwd):/data -w /data trinityrnaseq/transdecoder TransDecoder.Predict -t Clean.Trinity.fasta --output_dir Transdecoder_test_for_hmmscan --retain_pfam_hits pfam.domtblout --cpu 160
#docker run --rm -v $(pwd):/data -w /data trinityrnaseq/transdecoder TransDecoder.Predict -t Clean.Trinity.fasta --output_dir Transdecoder
#grep -c ">" Clean.Trinity.fasta.transdecoder.cds