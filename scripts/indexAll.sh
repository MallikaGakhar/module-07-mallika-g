#!/usr/bin/env bash
# indexAll.sh
# Usage: bash scripts/indexAll.sh 1>results/logs/indexAll.log 2>results/logs/indexAll.err &

# Initialize variable to contain the directory of bam files
bamPath="results/bam/"

# Initialize variable to contain the suffix for the reads
indexSuffix=".sorted.bam"

# Initialize variable to contain output directory and output file extension
indexOutPath="results/bam/"
indexOutSuffix=".sorted.bam.bai"

# Create needed folders
mkdir -p $indexOutPath

# indexAll will loop through all files and index them
function indexAll {
    # Loop through all the left-read fastq files in fastqPath
    for bamFile in $bamPath*$indexSuffix
    do
        # Remove the path from the filename and assign to pathRemoved
        pathRemoved="${bamFile/$bamPath/}"
        # Remove the left-read suffix from $pathRemoved and assign to suffixRemoved
        sampleName="${pathRemoved/$indexSuffix/}"
        # Print $sampleName to see what it contains after removing the path
        echo "Indexing $sampleName"
        # Sort the bam file and output to an indexed file
        samtools index \
        $bamPath$sampleName$indexSuffix \
        1> $indexOutPath$sampleName$indexOutSuffix
    done
}
indexAll


