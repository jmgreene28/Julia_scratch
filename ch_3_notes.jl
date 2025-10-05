#3.1 - Norm

#Norm
x = [2, -1, 2]
norm(x)

sqrt(x'*x)

#Triangle inequality
x= randn(10); y = randn(10)
lhs = norm(x+y)
rhs = norm(x) + norm(y)

#RMS
rms(x) = norm(x)/sqrt(length(x));
t = 0:0.01:1; #list of times
x = cos.(8*t) - 2*sin.(11*t);
avg(x)
rms(x)
using Plots
plot(t,x)
plot!(t, avg(x)*ones(length(x))) 
plot!(t, (avg(x)+rms(x))*ones(length(x)), color = :green)
plot!(t, (avg(x)-rms(x))*ones(length(x)), color = :green)
plot!(legend = false)

#Chebyshev inequality - define Chebyshev bound function
cheb_bound(x,a) = floor(norm(x)^2/a);
a = 1.5;
cheb_bound(x,a)
#number of entries of x with |x_i| >= a 
sum(abs.(x).>=a)

#3.2 - Distance
#Distance
u = [1.8, 2.0, -3.7, 4.7]
v = [0.6, 2.1, 1.9, -1.4]
w = [2.0, 1.9, -4.0, 4.6]
norm(u-v), norm(u-w), norm(v-w)

#nearest neighbor - define a function that calculates the nearest nearest neighbor of a vector in a list of vectors
nearest_neighbor(x,z) = z[argmin([norm(x-y) for y in z]) ]; 
z = ([2,1], [7,2], [5.5,4], [4,8], [1,5], [9,6]);
nearest_neighbor([5,6], z)
nearest_neighbor([3,3], z)

#de-meaning a vector
de_mean(x) = x.-avg(x); #define de-mean function
x = [1, -2.2, 3]
avg(x)
x_tilde = de_mean(x)
avg(x_tilde) #mean of x_tilde very very close to 0 

#3.3 - Standard deviation - define a function that corresponds to VMLS definition of the standard deviation of a vector
x = rand(100); 
# VMLS defintion of std
stdev(x) = norm(x.-avg(x)) / sqrt(length(x));
stdev(x)

#return and risk - Evaluate return and risk, measured by standard deviation
a = ones(10);
avg(a), stdev(a)
b = [5, 1, -2, 3, 6, 3, -1, 3, 4, 1];
avg(b), stdev(b)
c = [5,7,-2,2,-3,1,-1,2,7,8]
avg(c),stdev(c)
d = [-1,-3,-4,-3,7,-1,0,3,9,5];
avg(d), stdev(d)

#standardizing a vector
function standardize(x)
        x_tilde = x.-avg(x) #de-meaned Vector
        return x_tilde/rms(x_tilde)    
end
x = rand(100)
avg(x), rms(x)
z = standardize(x)
avg(z), rms(z)

#3.4 - Angle - define a function that computes the angle between two vectors
#define angle function, which returns radians
ang(x,y) = acos(x'*y/(norm(x)*norm(y)))
a = [1,2,-1]; b = [2,0,-3]
ang(a,b)
ang(a,b)*(360/(2*pi)) # get angle in degrees

#Corellation coefficient - the correlation coefficient between two vectors a and b (with nonzero standard deviation)
#p = a_tilde dot b_tilde / norm of a_tilde * norm of b_tilde
#a_tilde and b_tilde are the de-meaned versions of vectors a and b.
#use following function to calculate correlation coefficients

function correl_coef(a,b)
    a_tilde = a .- avg(a)
    b_tilde = b .- avg(b)
    return (a_tilde'*b_tilde)/(norm(a_tilde)*norm(b_tilde))    
end
a = [4.4,9.4,15.4,12.4,10.4,1.4,-4.6,-5.6,-0.6,7.4]
b = [6.2,11.2,14.2,14.2,8.2,2.2,-3.8,-4.8,-1.8,4.2]
correl_coef(a,b)
 a = [4.1, 10.1, 15.1, 13.1, 7.1, 2.1, -2.9, -5.9, 0.1, 7.1];
b = [5.5, -0.5, -4.5, -3.5, 1.5, 7.5, 13.5, 14.5, 11.5, 4.5];
correl_coef(a,b)
a = [-5.0, 0.0, 5.0, 8.0, 13.0, 11.0, 1.0, 6.0, 4.0, 7.0];
b = [5.8, 0.8, 7.8, 9.8, 0.8, 11.8, 10.8, 5.8, -0.2, -3.2];
correl_coef(a,b)

#3.5 - Complexity  - check time to compute correlation coefficients
x = randn(10^6); y = randn(10^6)
@time correl_coef(x,y)
@time correl_coef(x,y)