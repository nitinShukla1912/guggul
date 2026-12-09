vsearch --threads 150 --log LOGFile --cluster_fast Clean.Trinity.fasta.transdecoder.cds --id 0.90 --centroids centroids.fasta  --uc clusters.uc

CENTROIDS=centroids.fasta
grep -oP "(?<=>).*" $CENTROIDS >names.txt
PEPTIDES=Clean.Trinity.fasta.transdecoder.pep
seqtk subseq $PEPTIDES names.txt >centroids.pep
grep -c ">" centroids.pep
grep -c ">" Clean.Trinity.fasta.transdecoder.pep