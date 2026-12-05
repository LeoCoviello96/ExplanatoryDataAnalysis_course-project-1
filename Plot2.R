'script for Explanatory Data Analysis course
Week 1 project assignment 
plot2.png'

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

# Plot 2
png(file="plot2.png",bg="white")
plot(df$Time,df$Global_active_power,type="l",
     xlab="",ylab="Global Active Power (kilowatts)")
dev.off()
