> module-07-mallika-g

## Overview
The repository contains scripts for module 7 wherein RNAdeq reads were aligned to a reference genome using various bioinformatics tools.

## Usage
The repository contains following shell scripts in the /scripts folder that run each step of the pipeline individually:
1. AipBuild.sh	5 minutes
2. trimAll.sh	2 minutes
3. alignAll.sh	30 minutes
4. sortAll.sh	1 minute
5. indexAll.sh	30 seconds
Additionally, it also contains script called sbatch_alignRNAseq.sh that runs the whole pipeline automatically to perform the alignment.

To run:
Warning: Please ensure to use the compute node and not the login node to use this script. The following command will submit a slurm job in the discovery environment and takes about 2 hours to run. 

$sbatch scripts/sbatch_alignRNAseq.sh

## Setting up Work Environment
For the pipeline to run, it is necessary that it is run from the main module folder, where a folder for data and a subfolder called rawreads already exists which contains the raw input fastq files. 

### Required Modules:
1. anaconda3/2021.11
2. gsnap/2021-12-17
3. samtools/1.10

The pipeline loads all the above modules by itself. It also actiavtes a virtual environment called BINF-12-2021 that is preloaded in anaconda module of discovery. It contains other required modules that are required to run the script.

### Input Data
The input data for this assignment is a subset of an RNA-Seq experiment I used to study immune response and symbiosis in sea anemones (Aiptasia pallida). There were four treatment groups and six replicates per treatment group for a total of 24 anemones.
As full data set would take too long to align as a course assignment, so instead, we're using what's known as a QC sequencing run. A QC sequencing run produces a relatively small number of reads from a library to ensure everything is OK as far as the length and quality of the reads. The QC run is also used to ensure that all the samples within a multiplexed library are in an equimolar ratio. A multiplexed library should have about the same number of fragments from each sample.


## Methods
Reads were quality trimmed using trimmomatic/0.39 [1] with ___parameters___, reads were aligned with ____ [2], alignments were sorted and indexed with ___ [3].


### Quality Trim of Aiptasia reads

The first step is to perform quality trimming of the raw fastq input data. 

trimmomatic/0.39 is used to trim the raw fastq data. It determines where the Quality score have dropped below a certain level and remoes adapter sequences. It can be used either on paired reads or single reads data. Since we have paired end sequences, it will take 2 input files and gives 4 output files, i.e. 2 paired and 2 unpaired files. The scripts produced are saved in trimmed folder in results.  

- PE indicates that we have paired-end reads.
-  -threads indicates how many server threads to use for this job.
-  -phred33 indicates the quality encoding method used for the reads. 
-  The spaces and backslashes (\) at the ends of lines are critical. The backslash allows commands to span multiple lines, so if you don't put a space before the backslash, it's like having no spaces between parameters. There has to be a space between the parameters. 
-  The next two parameters are the left (SRR522244_1.fastq) and right (SRR522244_2.fastq) read files. 
-  The next four parameters are the output files for paired and unpaired output. The unpaired output files contain reads where the mate was deleted due to overall low quality. The reads whose mates have been deleted end up in the unpaired files.
-  HEADCROP indicates the number of bases to remove from the beginning, regardless of quality. 
-  ILLUMINACLIP specifies a file of adapter sequences and the number of mismatches allowed in an adapter match. 
-  LEADING and TRAILING determine the minimum quality for trimming the start and end of reads. 
-  SLIDINGWINDOW indicates the sliding window size and the minimum average quality for the bases in that window. 
-  MINLEN specifies the minimum length for a read to be kept.

### Building an index of GMAP Database (reference genome) using gmap_build command

After trimming, the output files in the paired subfolder in trimmed are used for alignemnt. However, before alignment, a database is prepared using GMAP[2] which is a set of genomic index file that represent genome in a tabular format. 

AipBuild.sh builds a GMAP database from the Aiptasia genome. GSNAP will use this database to perform the alignment of the RNA-Seq reads. In reference guided assembly, it helps to accurately direct the aligner to the subsection of the genome which matches the read being aligned.

–D indicates the directory in which to build the database. –d indicates the name of the database. /work/courses/BINF6308/AiptasiaMiSeq/GCA_001417965.1_Aiptasia_genome_1.1_genomic.fnais the location of the Aiptasia genome in FASTA format.


### ALigning the reads
The reference genome built above is aligned with the paired RNASeq reads using GSNAP program. 

 
### Sorting the SAM files
### Indexing the BAM files.



## References
1. Bolger, A. M., Lohse, M., & Usadel, B. (2014). Trimmomatic: a flexible trimmer for Illumina sequence data. Bioinformatics (Oxford, England), 30(15), 2114–2120. https://doi.org/10.1093/bioinformatics/btu170

2. Wu, T. D., & Watanabe, C. K. (2005). GMAP: a genomic mapping and alignment program for mRNA and EST sequences. Bioinformatics, 21(9), 1859–1875. https://doi.org/10.1093/bioinformatics/bti310

3. Wu, T. D., Reeder, J., Lawrence, M., Becker, G., & Brauer, M. J. (n.d.). GMAP and GSNAP for Genomic Sequence Alignment: Enhancements to Speed, Accuracy, and Functionality. Statistical Genomics, 283–334. https://doi.org/10.1007/978-1-4939-3578-9_15

## Author
Mallika Gakhar

## Date Created
24 March 2023
