#### input phenotypic data 
PYT=read.csv(file.choose(),header=T, na.string="NA")
str(PYT)
PYT$Subtrial <- as.factor(PYT$Subtrial)
PYT$Entry <- as.factor(PYT$Entry)
PYT$Rep <- as.factor(PYT$Rep)
str(PYT)


## analysis of PYT as augmented design with linear mixed model
library(lme4)
PYT.Augmented=lmer(GY~1+(1|Subtrial)+Entry, PYT)
summary(PYT.Augmented)

fixef(PYT.Augmented)
str(PYT.Augmented)
PYT.Augmented@beta
write.csv(fixef(PYT.Augmented), file="BV_PYT.csv")

################################################################################
## analysis of AYT, augmented design with replications using linear mixed model
AYT=read.csv(file.choose(),header=T, na.string="NA")
str(AYT)
AYT$subtrial <- as.factor(AYT$subtrial)
AYT$entry <- as.factor(AYT$entry)
AYT$rep <- as.factor(AYT$rep)
str(AYT)


AYT.Augmented=lmer(GY~1+(1|subtrial)+entry, AYT)
summary(AYT.Augmented)

AYT.Aug.Rep=lmer(GY~1+(1|subtrial/rep)+entry, AYT)
summary(AYT.Aug.Rep)

write.csv(fixef(AYT.Aug.Rep), file="BV_AYT.csv")

##Lettering##
####RCBD 2F ANOVA and DMRT
library(doebioresearch)
frbd2fact(AYT[7],AYT$rep,AYT$entry,AYT$subtrial,2)

# check and remove outliers
library(LMERConvenienceFunctions)
mcp.fnc(fm.AYTyield12L)
rm.outliers.AYTyield12L=romr.fnc(fm.AYTyield12L, AYTyield12L, trim=3.5)
str(rm.outliers.AYTyield12L)
AYTyield12L.noOutliers=rm.outliers.AYTyield12L$data

fm.AYTyield12L=lmer(GY~1+(1|subtrial/rep)+entry, AYTyield12L.noOutliers)
summary(fm.AYTyield12L)
mcp.fnc(fm.AYTyield12L)

# repeat "romr.fnc", "lmer", and "mcp.fnc" untill there is no outliers 
rm.outliers.AYTyield12L=romr.fnc(fm.AYTyield12L, AYTyield12L.noOutliers, trim=3.5)
AYTyield12L.noOutliers=rm.outliers.AYTyield12L$data

fm.AYTyield12L=lmer(GY~1+(1|subtrial/rep)+entry, AYTyield12L.noOutliers)
summary(fm.AYTyield12L)
mcp.fnc(fm.AYTyield12L)

# repeat "romr.fnc", "lmer", and "mcp.fnc" untill there is no outliers
fixef(fm.AYTyield12L)
blue.AYTyield12L=fixef(fm.AYTyield12L)
write.table(blue.AYTyield12L, file="blue.yield Langdon AYT 2012 removing outliers.txt", sep=',')



## analysis of AYT, augmented design with replications using linear mixed model, entry is random
fm.AYTyield12L=lmer(GY~1+(1|subtrial/rep)+(1|entry), AYT)
summary(fm.AYTyield12L)
str(fm.AYTyield12L)
sigma(fm.AYTyield12L)

# estimate BLUPs
ranef(fm.AYTyield12L)
write.csv(ranef(fm.AYTyield12L)$entry, file="BLUPs_AYT.csv")

# estimate heritability
VarCorr(fm.AYTyield12L)
h2=4.556/(4.556+6.371)
h2
#########################################################
## analysis of URDN as CRD with generalized linear model
fm.URDNyield12L.CRD=glm(GY~entry, data=URDNyield12L)
summary(fm.URDNyield12L.CRD)
str(fm.URDNyield12L.CRD)
fm.URDNyield12L.CRD$coefficients
length(fm.URDNyield12L.CRD$coefficients)
length(fm.URDNyield12L.CRD$linear.predictors)
length(fm.URDNyield12L.CRD$residuals)
write.table(fm.URDNyield12L.CRD$coefficients, file="blue.yield Langdon URDN 2012 CRD.txt", sep=',')

## analysis of URDN as RCBD with linear mixed model
library(lme4)
fm.URDNyield12L.RCBD=lmer(GY~1+(1|rep)+entry, AYT)
summary(fm.URDNyield12L.RCBD)
fixef(fm.URDNyield12L.RCBD)
str(fm.URDNyield12L.RCBD)
fm.URDNyield12L.RCBD@beta
write.table(fixef(fm.URDNyield12L.RCBD), file="blue.yield Langdon URDN 2012 RCBD.txt", sep=',')








