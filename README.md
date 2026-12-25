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
