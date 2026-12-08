####Analysis of variance (ANOVA) for CRD, RCBD 1F, RCBD 2F and Split plot design using “doebioresearch”

##### CRD ANOVA and Mean Multiple Comparison Test (Mean performance and lettering)

## Install “doebioresearch” package 
#Description
#The function gives ANOVA, R-square of the model, normality testing of residuals, SEm (standard error of mean), SEd (standard error of difference), interpretation of ANOVA results and multiple comparison test for means 
#Multiple Comparison Test
# 0 for no test, 1 for LSD test, 2 for Duncan test and 3 for HSD test

Fahim <-read.csv(file.choose())	#Data Input
head(Fahim)	#Data view
str(Fahim)
Fahim$Gen <- as.factor(Fahim$Gen)
Fahim$Rep <- as.factor(Fahim$Rep)
str(Fahim)

#### Descriptive statistics calculation
library(pastecs)
stat.desc(Fahim)
dat <- stat.desc(Fahim)
dat
write.csv(dat,file = "Result.csv")
####RCBD 1F ANOVA and DMRT
rcbd(data[3:8],data$Gen,data$Rep,2)

###### RCBD 1F and Mean comparison
data<-read.csv(file.choose())	# Data Input
head(data)	# Data view
####RCBD 1F ANOVA and LSD
library (doebioresearch)
rcbd(Fahim[3:8],Fahim$Gen,Fahim$Rep,2)
rcbd(Fahim[3:8],data$Gen,data$Rep,1)
rcbd(data[9:13],data$Gen,data$Rep,1)

####End RCBD 1F ANOVA



