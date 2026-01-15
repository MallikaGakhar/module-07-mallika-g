> module-07-mallika-g

## Overview
The repository contains scripts for module 7 wherein RNAseq reads were aligned to a reference genome using various bioinformatics tools.

## Usage
The repository contains following shell scripts in the `/scripts` folder that run each step of the pipeline individually:
| Script | Time to run |
| ------ | -----------|
|AipBuild.sh	|5 minutes|
|trimAll.sh|	2 minutes|
|alignAll.sh|	30 minutes|
| sortAll.sh|	1 minute|
|indexAll.sh|	30 seconds|

Additionally, it also contains script called `sbatch_alignRNAseq.sh` that runs the whole pipeline automatically to perform the alignment.

To run:
Warning: Please ensure to use the compute node and not the login node to use this script. The following command will submit a slurm job in the discovery environment and takes about 2 hours to run. 

`$ sbatch scripts/sbatch_alignRNAseq.sh`

## Setting up Work Environment
For the pipeline to run, it is necessary that it is run from the main module folder, where a folder for data and a subfolder called rawreads already exists which contains the raw input fastq files. 

### Required Modules:
1. anaconda3/2021.11
2. gsnap/2021-12-17
3. samtools/1.10

The pipeline loads all the above modules by itself. It also actiavtes a virtual environment called BINF-12-2021 that is preloaded in anaconda module of discovery. It contains other required modules that are required to run the script.

### Input Data
The input data for this assignment is a subset of an RNA-Seq experiment I used to study immune response and symbiosis in sea anemones (*Aiptasia pallida*). There were four treatment groups and six replicates per treatment group for a total of 24 anemones.
As full data set would take too long to align as a course assignment, so instead, we're using what's known as a QC sequencing run. A QC sequencing run produces a relatively small number of reads from a library to ensure everything is OK as far as the length and quality of the reads. The QC run is also used to ensure that all the samples within a multiplexed library are in an equimolar ratio. A multiplexed library should have about the same number of fragments from each sample.


## Methods

### Quality Trim of *Aiptasia* reads

The first step is to perform quality trimming of the raw fastq input data. 

`trimmomatic/0.39`[1] is used to trim the raw fastq data. It determines where the Quality score have dropped below a certain level and removes adapter sequences that can cause errors during alignment. It can be used either on paired reads or single reads data. `trimAll.sh` trims all the input files and gives trimmed output files which are either paired or unpaired.
 The unpaired output files contain reads where the mate was deleted due to overall low quality. Since you always have to have the same number of reads in the left file and right file for paired-end reads, if one read is deleted entirely due to low quality, its mate has to be deleted as well. The reads whose mates have been deleted end up in the unpaired files.


### Building an index of GMAP Database (reference genome) using gmap_build command

After trimming, the output files in the paired subfolder in trimmed are used for alignemnt. However, before alignment, a database is prepared using GMAP[2] which is a set of genomic index file that represent genome in a tabular format. 

`AipBuild.sh` builds a GMAP database from the Aiptasia genome. GSNAP will use this database to perform the alignment of the RNA-Seq reads. In reference guided assembly, it helps to accurately direct the aligner to the subsection of the genome which matches the read being aligned.


### ALigning the reads
`alignAll.sh` script uses `GSNAP` [3] is to perform alignment of the RNAseq reads against the database produced by `GMAP`. `GSNAP` is highly efficient, free and open-source aligner. It uses paired trimmed reads as input and produces aligned reads in `.sam` fromat. SAM stands for 'Sequence Alignment Map'. It is a text-based file that contains information regarding the aligned sequences. 

 
### Sorting the SAM files
Most assemblers require `SAM` files to be sorted and in `BAM` format - the binary version of SAM. To convert a SAM file to a sorted BAM file, `samtools` module [4] is used which can view, sort, merge and index SAM files. Sorting is done so that the sequences are more accessible for the post-processing steps.

The shell script `sortAll.sh` converts the aligned sequence files to a sorted `.bam` version. The BAM files usually merged after alignment which can be further studied and used as reference for other alignment procedure. The sorting is done to make the merging process more efficient.

### Indexing the BAM files
The BAM files are indexed using index feature of `samtools` module. It takes a sorted bam file as input and produces a `.bai` file which contains an index for that particular file. Indexing allows faster extraction of alignments that are overlapping a particular genomic region. Index files are also required by Genomic Views such as IGV to display alignment over a particular region.

## References
1. Bolger, A. M., Lohse, M., & Usadel, B. (2014). Trimmomatic: a flexible trimmer for Illumina sequence data. Bioinformatics (Oxford, England), 30(15), 2114–2120. https://doi.org/10.1093/bioinformatics/btu170

2. Wu, T. D., & Watanabe, C. K. (2005). GMAP: a genomic mapping and alignment program for mRNA and EST sequences. Bioinformatics, 21(9), 1859–1875. https://doi.org/10.1093/bioinformatics/bti310

3. Wu, T. D., Reeder, J., Lawrence, M., Becker, G., & Brauer, M. J. (n.d.). GMAP and GSNAP for Genomic Sequence Alignment: Enhancements to Speed, Accuracy, and Functionality. Statistical Genomics, 283–334. https://doi.org/10.1007/978-1-4939-3578-9_15

4. Danecek, P., Bonfield, J. K., Liddle, J., Marshall, J., Ohan, V., Pollard, M. O., Whitwham, A., Keane, T., McCarthy, S. A., Davies, R. M., & Li, H. (2021). Twelve years of SAMtools and BCFtools. Gigascience, 10(2). https://doi.org/10.1093/gigascience/giab008


## Author
Mallika Gakhar

## Date Created
24 March 2023
