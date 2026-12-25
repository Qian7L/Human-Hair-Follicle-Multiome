# Human Hair Follicle Multiome

This repository contains code for analyzing paired gene expression and chromatin accessibility in single nuclei from human hair follicles. The analyses link regulatory elements to genes, trace stem cell differentiation and predict how genetic variants affect chromatin accessibility in seven cell populations.

[Analysis guide](#analysis-guide) · [GWAS variant scores](#gwas-variant-scores) · [Running the notebooks](#running-the-notebooks) · [ChromBPNet and variant scoring](#chrombpnet-and-variant-scoring)

## Analysis guide

| Analysis | Notebooks and scripts |
| --- | --- |
| 01 · Data processing | Perform [ATAC](01_Data_processing/Process_ATAC.ipynb) and [RNA](01_Data_processing/Process_RNA.ipynb) quality control, detect doublets and integrate both modalities using weighted nearest neighbors. |
| 02 · Cis-regulatory landscape | [Link peaks to genes](02_Cis_regulatory_landscape/P2G_linking.ipynb) and [compare RNA and ATAC signals](02_Cis_regulatory_landscape/RNA-ATAC%20compartment%20analysis.ipynb) between matrix and non-matrix compartments. The [GO biological process gene sets](02_Cis_regulatory_landscape/c5.go.bp.v2025.1.Hs.symbols.gmt) are included. |
| 03 · Differentiation trajectories | [Infer trajectories with PHLOWER](03_Differentiation_trajectory/Trajectory_phlower.ipynb) and [track gene expression and motif activity](03_Differentiation_trajectory/HFSC_matrix_differentiation.ipynb) during differentiation from hair follicle stem cells to matrix progenitors. |
| 04 · Regulatory networks | [Analyze chromatin accessibility topics and cell-type-specific regulatory networks](04_Regulatory_network/Scenicplus.ipynb) with pycisTopic and SCENIC+. |
| 05 · Sequence models | [Train and interpret ChromBPNet models](05_ChromBPNet/) for individual cell populations. |
| 06 · Variant prioritization | [Score GWAS variants and summarize predictions](06_Variant_prioritization/) across five model folds. |

## GWAS variant scores

Download a ZIP archive below to explore ChromBPNet predictions for **16 hair and skin traits**. Each archive contains a single TSV with 143,978 records matching the [GWAS input table](06_Variant_prioritization/phenos.combined.hg38.based1.GWAS) on GRCh38 (hg38).

| Cell population | Score archive |
| --- | --- |
| Hair follicle stem cells | [HFSC](06_Variant_prioritization/GWAS_variant_scores/HFSC_variant_scores.zip) |
| Inner-bulge-like cells | [IBL](06_Variant_prioritization/GWAS_variant_scores/IBL_variant_scores.zip) |
| Proliferative matrix progenitors | [PR](06_Variant_prioritization/GWAS_variant_scores/PR_variant_scores.zip) |
| Cortex cells | [CO](06_Variant_prioritization/GWAS_variant_scores/CO_variant_scores.zip) |
| Inner root sheath cells | [IRS](06_Variant_prioritization/GWAS_variant_scores/IRS_variant_scores.zip) |
| Dermal papilla cells | [DP](06_Variant_prioritization/GWAS_variant_scores/DP_variant_scores.zip) |
| Melanocytes | [Mela](06_Variant_prioritization/GWAS_variant_scores/Mela_variant_scores.zip) |

**Reading the tables**

- The first five columns are `chr`, `pos` (1-based), `allele1`, `allele2` and `variant_id`. `variant_id` includes the trait label, as in `chr1_972895_Basal_cell_carcinoma`.
- A position can occur under multiple traits or with different alleles. When comparing cell populations, use all five columns and account for repeated records. There are 143,974 distinct combinations of these five fields.
- `logfc.mean` summarizes the predicted log fold change in accessibility across folds. `jsd.mean` gives the mean Jensen–Shannon divergence between the two predicted accessibility profiles. The `.pval` columns refer to the model scores.

## Running the notebooks

The notebooks use study-specific sample names and paths. Update them for your working directory and supply the sequencing data and intermediate objects separately.

**Start with the 10x Multiome files** `filtered_feature_bc_matrix.h5` and `atac_fragments.tsv.gz` for each sample. The two R notebooks exchange files during processing.

1. Run the ATAC notebook through the export of `ATAC_keep_cells.csv`.
2. Run the RNA notebook with that cell list to generate `rdata/step1_rna_sct.rdata`.
3. Resume the ATAC notebook where it loads the RNA object to integrate the two modalities with Seurat and Signac.

**Downstream inputs**

- **Peak-to-gene and compartment analyses (R)** use an annotated Seurat object (`sample7.rdata`). The compartment notebook also reads follicle-specific peak-to-gene links from `sample7_p2g_onlyHF.rdata` and uses edgeR, limma and Mfuzz.
- **Trajectory and differentiation analyses (Python and R)** use a loom file, cell annotations and embeddings for PHLOWER. The differentiation notebook reads the PHLOWER tree and chromVAR motif deviations. Set `PHLOWER_TREE` and `PHLOWER_PYTHON` to override its default paths.
- **Regulatory network analysis (Python)** uses a pycisTopic object, an AnnData file (`.h5ad`) and a SCENIC+ MuData file (`.h5mu`).

## ChromBPNet and variant scoring

The repository includes the model scripts and precomputed scores. To train models, set the paths to the hg38 reference genome, chromosome sizes, blacklist, peak regions, cell-type-specific fragments, chromosome splits and bias model. Check the GPU assignments in the scripts. Arguments below are listed in command-line order. Use a population code such as `HFSC` for `cell`.

| Script | Arguments | Purpose |
| --- | --- | --- |
| [Prepare regions](05_ChromBPNet/ChromBPNet_step1_process.sh) | — | Filter peaks against the blacklist and prepare non-peak regions for five folds. |
| [Train models](05_ChromBPNet/ChromBPNet_step2_chrmbpnet.sh) | `cell` | Train one ChromBPNet model per fold. |
| [Calculate contributions](05_ChromBPNet/ChromBPNet_step3_contribution_score.sh) | `cell` | Generate per-fold contribution scores from the bias-corrected models. |
| [Discover motifs](05_ChromBPNet/ChromBPNet_step4_modisco.sh) | `cell` | Run TF-MoDISco on averaged contribution scores and generate a motif report. |
| [Predict footprints](05_ChromBPNet/ChromBPNet_step5_marginalize.sh) | `motif_file` `cell` | Predict motif footprints using the fold 0 model and non-peak regions. |
| [Score variants](06_Variant_prioritization/step1_score.sh) | `cell` `gpu` | Apply the five trained models to the GWAS input table. |
| [Summarize scores](06_Variant_prioritization/step2_summary.sh) | `cell` | Combine the five fold-specific score tables for one cell population. |

- **Motif discovery** requires `contribution_bw/<cell>/average_counts_scores.h5` and a motif database. Prepare the averaged file separately from the per-fold contributions.
- **Variant scoring** requires the trained models for all five folds. Set the paths to the variant-scorer Python scripts and point each `-l` argument in `step1_score.sh` to the included GWAS input table. The script assumes the file is under `GWAS/`, while the repository stores it directly under `06_Variant_prioritization/`.
