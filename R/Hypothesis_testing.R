#Hypothesis testing

# Problem 1: Has the proportion of families eating dinner together decreased?
pop.prop = 0.38
sig.left = 0.05
(z.critical = qnorm(sig.left))

sample.size = 1122
fam.dinner = 403
(sample.prop = fam.dinner/sample.size)
sample.sd = sqrt(pop.prop*(1-pop.prop)/sample.size)
(sample.z = (sample.prop - pop.prop)/sample.sd)
(Reject.H0 = sample.z < z.critical)

# Problem 2: Do parents feel differently today about the amount of math and science taught?
significance = 0.05
sig.left = sig.right = significance/2
(z.left = qnorm(sig.left))
(z.right = qnorm(1-sig.right))

pop.prop = 0.52
sample.size = 800
mathsci = 256
(sample.prop = mathsci/sample.size)
sample.sd = sqrt(pop.prop*(1-pop.prop)/sample.size)
(sample.z = (sample.prop - pop.prop)/sample.sd)
(Reject.H0 = (sample.z < z.left) | (sample.z > z.right))

# Problem 4: Do students score better on the ACT after taking core math courses? (Known sigma)
ACT.mean = 21.2
ACT.sd = 4.9
sample.size = 200
sample.mean = 21.9
sample.sd = ACT.sd/sqrt(sample.size)

# 4b 
# Right-tailed classical and p-value approaches
significance = 0.05
(z.sample = (sample.mean-ACT.mean)/sample.sd)
(z.critical = qnorm(1-significance))
(H0.reject.z = z.sample > z.critical)
p.critical = significance
(p.sample = 1-pnorm(z.sample))
(H0.reject.p = p.sample < p.critical)

# Problem 5: Do high-income individuals have higer FICO scores? (unknown sigma)
# Left-tailed t-test
fico.mean = 703.5
sample.size = 40
sample.mean = 714.2
sample.sd = 83.2
significance = 0.05
df = sample.size - 1
(t.critical = qt(1-significance, df))
(t.sample = (sample.mean - fico.mean)/(sample.sd/sqrt(sample.size)))
(Reject.H0 = t.sample > t.critical)


# Problem 6: Determine 95% confidence interval to determine is mean age of death-row inmates has changed (unknown sigma)
age.mean = 40.7
sample.size = 32
sample.mean = 38.9
sample.sd = 9.6
significance = 0.05
df = sample.size - 1
sig.left = sig.right = significance / 2

(t.critical = qt(sig.left, df))
(t.right = qt(1-sig.right, df))
(t.sample = (sample.mean - age.mean)/(sample.sd/sqrt(sample.size)))
(margin.error = t.right * sample.sd/sqrt(sample.size))
(ci.upper = sample.mean + margin.error)
(ci.lower = sample.mean - margin.error)

