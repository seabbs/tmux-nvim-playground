# Test file for REPL practice
# Use <leader>sc to send lines to REPL
# Use <leader>sf to send entire file
# Use <leader>su to send from start to cursor

# Basic calculations
1 + 1
2 * 3
sqrt(16)

# Create a vector
x <- c(1, 2, 3, 4, 5)
mean(x)
sd(x)

# Simple plot (if httpgd is running)
# Use <leader>so to start httpgd first
plot(x, x^2, type = "b", main = "Practice Plot")

# Data frame
df <- data.frame(
  name = c("Alice", "Bob", "Charlie"),
  age = c(25, 30, 35),
  score = c(85, 90, 78)
)
print(df)
summary(df)
