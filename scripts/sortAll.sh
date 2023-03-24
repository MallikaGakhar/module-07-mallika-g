#!/usr/bin/env bash
# sortAll.sh
# Usage: bash scripts/sortAll.sh 1>results/logs/sortAll.log 2>results/logs/sortAll.err &

# Initialize variable to contain the directory of sam files
samPath="results/sam/"

# Initialize variable to contain the suffix for the reads
sortSuffix=".sam"

# Initialize variable to contain output directory and output file extension
sortOutPath="results/bam/"
sortOutSuffix=".sorted.bam"

# Create needed folders
mkdir -p $sortOutPath

# alignAll will loop through all files and align them
function sortAll {
    # Loop through all the left-read fastq files in fastqPath
    for samFile in $samPath*$sortSuffix
    do
        # Remove the path from the filename and assign to pathRemoved
        pathRemoved="${samFile/$samPath/}"
        # Remove the left-read suffix from $pathRemoved and assign to suffixRemoved
        sampleName="${pathRemoved/$sortSuffix/}"
        # Print $sampleName to see what it contains after removing the path
        echo "Sorting $sampleName"
        # Sort the same file and output to a sorted bam file
        samtools sort \
        $samPath$sampleName$sortSuffix \
        -o $sortOutPath$sampleName$sortOutSuffix
    done
}
sortAll


