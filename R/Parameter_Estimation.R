# Parameter estimation assignment

# Problem 1: Proportion of population taking Lipitor that will have headaches as a side effect
sample.size <- 863
headaches <- 47

# 1a
(headache.prop <- headaches/sample.size)

# 1c
p1 <- 0.95
p2 <- 0.05
(z1 <- qnorm(p1))
(z2 <- qnorm(p2))
(sample.sd <- sqrt(headache.prop * (1-headache.prop)/sample.size))
(margin.error <- sample.sd * z1)
(conf.int.lower <- headache.prop - margin.error)
(conf.int.upper <- headache.prop + margin.error)

# Problem 2: Calculate Confidence Interval for population with known standard deviation

pop.sd <- 13
sample.mean <- 108

# 2a
n <- 25
sample.sd <- pop.sd/sqrt(n)
p1 <- 0.98
p2 <- 0.02
(z1 <- qnorm(p1))
(z2 <- qnorm(p2))
(ME <- sample.sd * z1)
(conf.int.lower <- sample.mean - ME)
(conf.int.upper <- sample.mean + ME)

# 2b
n <- 10
sample.sd <- pop.sd/sqrt(n)
p1 <- 0.98
p2 <- 0.02
(z1 <- qnorm(p1))
(z2 <- qnorm(p2))
(ME <- sample.sd * z1)
(conf.int.lower <- sample.mean - ME)
(conf.int.upper <- sample.mean + ME)

# 2c
n <- 25
sample.sd <- pop.sd/sqrt(n)
p.left <- (1-0.88)/2
(p1 <- 1-p.left)
(p2 <- p.left)
(z1 <- qnorm(p1))
(z2 <- qnorm(p2))
(ME <- sample.sd * z1)
(conf.int.lower <- sample.mean - ME)
(conf.int.upper <- sample.mean + ME)

# Problem 3: construct confidence interval for number of days adults exercise with unknown standard deviation
ex.days <- c(2,5,3,1,7,1,0,5,2,0,2,3,4,1,7,1,1,6,2,7,5,4,4,0,4,2,2,4,3,1,0,7)
(sample.size <- length(ex.days))
(sample.mean <- mean(ex.days))
(sample.sd <- sd(ex.days))
p1 <- 0.975
p2 <- 0.025
degree.freedom <- sample.size -1
(t1 <- qt(p1, degree.freedom))
(t2 <- qt(p2, degree.freedom))
(margin.error <-sample.sd * t1 / sqrt(sample.size))
(conf.int.lower <- sample.mean - margin.error)
(conf.int.upper <- sample.mean + margin.error)

# Problem 4: Calculate required sample size to determine mean HDL within 2 points and 99% confidence and known standard deviation
margin.error <- 2
pop.sd <- 13.4

# 4a
p1 <- 0.995
p2 <- 0.005
(z1 <- qnorm(p1))
(z2 <- qnorm(p2))
(sample.size <- (z1 * pop.sd / margin.error)^2)

# 4b
p1 <- 0.975
p2 <- 0.025
z1 <- qnorm(p1)
z2 <- qnorm(p2)
(sample.size <- (z1 * pop.sd / margin.error)^2)

# Problem 5: Calculate sample size to determine proportion of adults with high-speed internet within 0.3 and 99% confidence
margin.error <- 0.03
p1 <- 0.995
p2 <- 0.005
z1 <- qnorm(p1)
z2 <- qnorm(p2)

# 5a
Nielsen.prop <- 0.69
(sample.size <- (z1^2 * Nielsen.prop * (1-Nielsen.prop))/margin.error^2)
# 5b
sample.prop <- 0.5
(sample.size <- (z1^2 * sample.prop * (1-sample.prop))/margin.error^2)

