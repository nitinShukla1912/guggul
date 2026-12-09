wget https://ftp.ebi.ac.uk/pub/databases/Pfam/current_release/Pfam-A.hmm.gz
gunzip Pfam-A.hmm.gz

hmmpress Pfam-A.hmm
hmmscan --cpu 150  --domtblout pfam.domtblout Pfam-A.hmm Transdecoder/Clean.Trinity.fasta.transdecoder_dir/longest_orfs.pep

