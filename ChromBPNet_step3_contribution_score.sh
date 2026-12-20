ct=$1

CUDA_VISIBLE_DEVICES=1 chrombpnet contribs_bw \
        -m chrombpnet_model/${ct}_biasfrompublic/fold0/models/chrombpnet_nobias.h5 \
        -r peaks_no_blacklist.bed \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -op contribution_bw/${ct}/fold0

CUDA_VISIBLE_DEVICES=1 chrombpnet contribs_bw \
        -m chrombpnet_model/${ct}_biasfrompublic/fold1/models/chrombpnet_nobias.h5 \
        -r peaks_no_blacklist.bed \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -op contribution_bw/${ct}/fold1

CUDA_VISIBLE_DEVICES=1 chrombpnet contribs_bw \
        -m chrombpnet_model/${ct}_biasfrompublic/fold2/models/chrombpnet_nobias.h5 \
        -r peaks_no_blacklist.bed \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -op contribution_bw/${ct}/fold2

CUDA_VISIBLE_DEVICES=1 chrombpnet contribs_bw \
        -m chrombpnet_model/${ct}_biasfrompublic/fold3/models/chrombpnet_nobias.h5 \
        -r peaks_no_blacklist.bed \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -op contribution_bw/${ct}/fold3

CUDA_VISIBLE_DEVICES=1 chrombpnet contribs_bw \
        -m chrombpnet_model/${ct}_biasfrompublic/fold4/models/chrombpnet_nobias.h5 \
        -r peaks_no_blacklist.bed \
        -g ref_genome/chrombpnet/hg38.fa \
        -c ref_genome/chrombpnet/hg38.chrom.sizes \
        -op contribution_bw/${ct}/fold4

