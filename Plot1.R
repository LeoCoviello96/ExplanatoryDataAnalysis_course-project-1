'script for Explanatory Data Analysis course
Week 1 project assignment 
plot1.png'

download.file("https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip",
              destfile = "dataset.zip")
unzip("dataset.zip")

df<- read.csv("household_power_consumption.txt",sep=";",header=TRUE,stringsAsFactors = FALSE)

library(tidyverse)

glimpse(df)

df <- df |> 
  mutate(Date= as.Date(Date, format="%d/%m/%Y"),
    across(Global_active_power:Sub_metering_3, as.numeric)) |> 
  filter(Date >= "2007-02-01" & Date <= "2007-02-02")

# Plot 1
png(file="plot1.png")
hist(df$Global_active_power,xlab="Global Active Power (kilowatts)",ylab="Frequency",
     main="Global Active Power",col=rgb(255,51,0,maxColorValue=255))
axis(side=2,at=c(0,200,400,600,800,1000,1200))
dev.off()

