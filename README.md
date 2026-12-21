# dna-sequence-visualization-r

R scripts to visualize the output of [dna-sequence-toolkit](https://github.com/BuketOkyay/dna-sequence-toolkit).

The toolkit analyzes FASTA files (length, GC content, open reading frames) and can export the results as a CSV table. This project reads that table and draws plots with ggplot2.

## Example results

Four human transcripts were analyzed: INS (insulin), HBB (hemoglobin beta), TP53 (p53) and GAPDH.

![Transcript length vs GC content](results/length_vs_gc.png)

![Longest ORF as a share of the transcript](results/orf_share.png)

## Usage

1. Generate the CSV with the toolkit:

   ```bash
   python src/fasta_analysis.py data/genes.fasta --csv genes.csv
   ```

2. Copy `genes.csv` into this project's `data/` folder.

3. Run the plotting script from the project folder:

   ```bash
   Rscript scripts/plot_genes.R
   ```

The plots are saved in `results/`.

## Requirements

- R (developed with 4.5.2)
- The `ggplot2` package

On Ubuntu: `sudo apt install r-base r-cran-ggplot2`

## Customizing the plots

Colors, font family and font size are set at the top of `scripts/plot_genes.R`.
