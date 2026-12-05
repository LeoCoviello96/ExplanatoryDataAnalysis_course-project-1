'script for Explanatory Data Analysis course
Week 1 project assignment 
plot4.png'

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

# Plot 4
png(file="plot4.png",bg="white")
par(mfrow=c(2,2), mar=c(4,4,2,1), oma=c(0,0,2,0))
  plot(df$Global_active_power~df$Datetime, type="l", 
       ylab="Global Active Power (kilowatts)", xlab="")
  plot(df$Voltage~df$Datetime, type="l", 
       ylab="Voltage (volt)", xlab="datetime")
  plot(df$Sub_metering_1~df$Datetime, type="l", 
       ylab="Global Active Power (kilowatts)", xlab="")
  lines(df$Sub_metering_2~df$Datetime,col='Red')
  lines(df$Sub_metering_3~df$Datetime,col='Blue')
  legend("topright", col=c("black", "red", "blue"), lty=1, lwd=2, bty="n",
         legend=c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))
  plot(df$Global_reactive_power~df$Datetime, type="l", 
       ylab="Global_Rective_Power (kilowatts)",xlab="datatime")
dev.off()
