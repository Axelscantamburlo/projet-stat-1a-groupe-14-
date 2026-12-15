
bucket_name <- "axelscantamburlo"
file_path <- "diffusion/projet/input/loto_201911 2.csv"
# 1. Charger le fichier S3 dans loto_raw
loto_raw <- aws.s3::s3read_using(
  FUN = read.csv2,
  object = file_path,
  bucket = bucket_name,
  opts = list("region" = "")
)