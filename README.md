# metabricSurvival

An R package for predicting breast cancer survival status (Living/Deceased)
using a Random Forest model trained on the METABRIC dataset.

The package encapsulates a pre-trained machine learning model and provides
a simple, user-friendly interface for generating survival predictions from
patient-level clinical and genomic features.

## Installation

```r
# install.packages("remotes")
remotes::install_github("MuxiZhang-xjtlu/metabricSurvival")

library(metabricSurvival)

# newdata should be a data.frame of patient features
pred_class <- predict_survival(newdata, type = "class")
pred_prob  <- predict_survival(newdata, type = "prob")
