## Download the Required Data

From the root of the project, run:

```bash
mkdir -p data/reference data/raw

cd data/reference

wget https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/chr22.fa.gz
gunzip chr22.fa.gz

cd ../raw

wget https://swift.rc.nectar.org.au:8888/v1/AUTH_a3929895f9e94089ad042c9900e1ee82/VariantDet_BASIC/NA12878.GAIIx.exome_chr22.1E6reads.76bp.fastq
```

## Expected Directory Structure

```
data/
├── raw/
│   └── NA12878.GAIIx.exome_chr22.1E6reads.76bp.fastq
└── reference/
    └── chr22.fa
```
