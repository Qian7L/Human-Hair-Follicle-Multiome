bedtools slop -i ref_genome/chrombpnet/blacklist.bed.gz -g ref_genome/chrombpnet/hg38.chrom.sizes -b 1057 > temp.bed
awk 'BEGIN{OFS="\t"} {summit=int(($3 - $2)/2); print $1, $2, $3, ".", ".", ".", ".", ".", ".", summit}' regions.bed > region.narrowPeak
bedtools intersect -v -a region.narrowPeak  -b temp.bed  >  peaks_no_blacklist.bed
rm region.narrowPeak temp.bed

chrombpnet prep nonpeaks -g ref_genome/chrombpnet/hg38.fa -p peaks_no_blacklist.bed -c  ref_genome/chrombpnet/hg38.chrom.sizes -fl split/fold_0.json -br ref_genome/chrombpnet/blacklist.bed.gz -o split/nonpeaks_fold0
chrombpnet prep nonpeaks -g ref_genome/chrombpnet/hg38.fa -p peaks_no_blacklist.bed -c  ref_genome/chrombpnet/hg38.chrom.sizes -fl split/fold_1.json -br ref_genome/chrombpnet/blacklist.bed.gz -o split/nonpeaks_fold1
chrombpnet prep nonpeaks -g ref_genome/chrombpnet/hg38.fa -p peaks_no_blacklist.bed -c  ref_genome/chrombpnet/hg38.chrom.sizes -fl split/fold_2.json -br ref_genome/chrombpnet/blacklist.bed.gz -o split/nonpeaks_fold2
chrombpnet prep nonpeaks -g ref_genome/chrombpnet/hg38.fa -p peaks_no_blacklist.bed -c  ref_genome/chrombpnet/hg38.chrom.sizes -fl split/fold_3.json -br ref_genome/chrombpnet/blacklist.bed.gz -o split/nonpeaks_fold3
chrombpnet prep nonpeaks -g ref_genome/chrombpnet/hg38.fa -p peaks_no_blacklist.bed -c  ref_genome/chrombpnet/hg38.chrom.sizes -fl split/fold_4.json -br ref_genome/chrombpnet/blacklist.bed.gz -o split/nonpeaks_fold4
