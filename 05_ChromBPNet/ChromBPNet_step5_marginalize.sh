motif=$1
ct=$2

chrombpnet footprints  -m chrombpnet_model/${ct}_biasfrompublic/fold0/models/chrombpnet_nobias.h5 -r split/nonpeaks_fold0_negatives.bed -g ref_genome/chrombpnet/hg38.fa -fl split/fold_0.json -op ${ct} -pwm_f $motif