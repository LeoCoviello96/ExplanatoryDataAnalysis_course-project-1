'script for Explanatory Data Analysis course
Week 1 project assignment 
plot3.png'

download.file("https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip",
              destfile = "dataset.zip")
unzip("dataset.zip")

df <- read_delim(
  "household_power_consumption.txt",
  delim = ";",
  na = "?",
  col_types = cols(
    Date = col_date(format = "%d/%m/%Y"),
    Time = col_time(format = "%H:%M:%S"),
    .default = col_double()
  )
) |>
  filter(Date >= ymd("2007-02-01") & Date <= ymd("2007-02-02")) |>
  mutate(Datetime = as.POSIXct(paste(Date, Time)))

# Plot 3
png(file="plot3.png",bg="white")
plot(df$Sub_metering_1~df$Datetime, type="l",
     ylab="Energy Sub metering", xlab="")
lines(df$Sub_metering_2~df$Datetime,col='Red')
lines(df$Sub_metering_3~df$Datetime,col='Blue')
legend("topright", col=c("black", "red", "blue"), lty=1, lwd=2, 
       legend=c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))
dev.off()
