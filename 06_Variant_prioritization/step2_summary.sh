ct=$1

CUDA_VISIBLE_DEVICES=3 python Variant_Score/variant-scorer-main/src/variant_summary_across_folds.py -sc chrombpnet -sl fold0.variant_scores.tsv fold1.variant_scores.tsv fold2.variant_scores.tsv fold3.variant_scores.tsv fold4.variant_scores.tsv -sd All_pheno/${ct}/ -o All_pheno/${ct}/Summary