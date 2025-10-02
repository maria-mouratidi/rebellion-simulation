#Required R studio packages
library(psych) #For describe() and describeBy()
library(lm.beta) # For lm.beta()
library(ggplot2) # For ggplot()
library(gvlma) #For gvlma()
library(performance) #For check_model()
library(car) #For scatterplot()

#Descriptive statistics of our dataset
describe(rebellion_data)
describeBy(rebellion_data ~ censorship)
describeBy(rebellion_data ~ gov.legitimacy)

#Setting low censorship as the reference level
rebellion_data$censorship <- relevel(rebellion_data$censorship, ref="low")

#Getting the toal of the agents
rebellion_data$total <- rebellion_data$active + rebellion_data$quiet + rebellion_data$jailed
mean(rebellion_data$total)
View(rebellion_data)


# Ratio
rebellion_ratio = rebellion_data$active / 
  (rebellion_data$active + rebellion_data$quiet + rebellion_data$jailed)

#Linear Model
model03 <- lm(rebellion_ratio ~ censorship * gov.legitimacy, data=rebellion_data)
summary(model03)

confint(model03)
lm.beta(model03)

#Plots
plot(model03)

ggplot(data=rebellion_data, aes(x=gov.legitimacy, y=rebellion_ratio, group=censorship, color=censorship))+ 
  geom_line(stat='summary', fun.y='mean') + geom_point() +
  geom_point(stat='summary', fun.y='mean') + xlab("government legitimacy") + ylab("active ratio")+
  geom_smooth(method = "lm", se = F, linetype="dashed",
              color="darkred")

boxplot(rebellion_ratio ~ censorship * gov.legitimacy, data=rebellion_data, 
        xlab = "Censorship : Legitimacy",
        ylab = "Active Ratio", main = "Rebellion",
        col=c("darkseagreen3", "darksalmon", "darksalmon", "brown"), theme(aspect.ratio=2))


#Linear Regression Formula (standardized) #Not sure why it doesn't work on this .R file (it works on .Rmd)
$$\begin{aligned} \operatorname{\widehat{rebellion}} &= 0.19 + 0.11(\operatorname{censorship}) 
+ 0.38(\operatorname{legitimacy}) + 0.67(\operatorname{censorship * legitimacy}) + 0.01 \end{aligned} $$

#Checking Linear Regression Assumptions
check_model(model03)
gvlma(model03)
