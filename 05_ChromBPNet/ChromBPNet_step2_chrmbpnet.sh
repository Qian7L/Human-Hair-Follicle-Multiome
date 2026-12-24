ct=$1

CUDA_VISIBLE_DEVICES=1 chrombpnet pipeline \
        -ifrag ArchR_out/filtered_output/GroupFragments/label.${ct}.tsv.gz \
        -d "ATAC" \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -p peaks_no_blacklist.bed \
        -n split/nonpeaks_fold0_negatives.bed \
        -fl split/fold_0.json \
        -b bias_model/scATAC_dermal_fibroblast.h5 \
        -o chrombpnet_model/${ct}_biasfrompublic/fold0

CUDA_VISIBLE_DEVICES=1 chrombpnet pipeline \
        -ifrag ArchR_out/filtered_output/GroupFragments/label.${ct}.tsv.gz \
        -d "ATAC" \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -p peaks_no_blacklist.bed \
        -n split/nonpeaks_fold1_negatives.bed \
        -fl split/fold_1.json \
        -b bias_model/scATAC_dermal_fibroblast.h5 \
        -o chrombpnet_model/${ct}_biasfrompublic/fold1

CUDA_VISIBLE_DEVICES=1 chrombpnet pipeline \
        -ifrag ArchR_out/filtered_output/GroupFragments/label.${ct}.tsv.gz \
        -d "ATAC" \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -p peaks_no_blacklist.bed \
        -n split/nonpeaks_fold2_negatives.bed \
        -fl split/fold_2.json \
        -b bias_model/scATAC_dermal_fibroblast.h5 \
        -o chrombpnet_model/${ct}_biasfrompublic/fold2

CUDA_VISIBLE_DEVICES=1 chrombpnet pipeline \
        -ifrag ArchR_out/filtered_output/GroupFragments/label.${ct}.tsv.gz \
        -d "ATAC" \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -p peaks_no_blacklist.bed \
        -n split/nonpeaks_fold3_negatives.bed \
        -fl split/fold_3.json \
        -b bias_model/scATAC_dermal_fibroblast.h5 \
        -o chrombpnet_model/${ct}_biasfrompublic/fold3

CUDA_VISIBLE_DEVICES=1 chrombpnet pipeline \
        -ifrag ArchR_out/filtered_output/GroupFragments/label.${ct}.tsv.gz \
        -d "ATAC" \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -p peaks_no_blacklist.bed \
        -n split/nonpeaks_fold4_negatives.bed \
        -fl split/fold_4.json \
        -b bias_model/scATAC_dermal_fibroblast.h5 \
        -o chrombpnet_model/${ct}_biasfrompublic/fold4
