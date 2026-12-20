ct=$1

CUDA_VISIBLE_DEVICES=0 modisco motifs -i contribution_bw/${ct}/average_counts_scores.h5 -n 1000000 -o modisco/${ct}/counts
CUDA_VISIBLE_DEVICES=0 modisco report -i  modisco/${ct}/counts -o  modisco/${ct}/counts_report/ -s  modisco/${ct}/counts_report/ -m modisco/motifs.meme.txt