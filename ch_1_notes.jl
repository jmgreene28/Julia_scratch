x = [-1.1, 0.0, 3.6, -7.2]

y = [-1.1; 0.0; 3.6; -7.2]

length(y)

x[3]

x[3]=4.0;

x

x[end]

x[3]

x = [-1.1, 0.0, 3.6, -7.2]
y = x
x[3] = 4.0
y
x
y[1]
x

x = [-1.1, 0.0, 3.6, -7.2]
y = copy(x)
x[3]
y
y[1]
y[1] = 2.0
y

x = [-1.1, 0.0, 3.6, -7.2]
y = copy(x)
y[3] = 4.0
y ==  x
z = x
z[3] = 4.0
z == x

x = [1.3]
y = 1.3
x == y
x[1] == y

x = [1,-2]; y = [1,1,0];
z = [x;y]
z = vcat(x,y)
z = vcat(y,x)

u = [1,2,3,z]

u = vcat(1,2,3,z)

u

x = [9,4,3,0,5]
y = x[2:4]

y

x[4:5]

x[4:5] = [-2, -3];
x

x = [1,0,0,-2,2]
d = x[2:end] - x[1:end-1]

x = [1.0, 0]; y = [1.0, -1.0]; z = [0, 1.0]; 
list=[x, y, z]

list[2]

list = (x, y, z)
list[3]

zeros(3)

zeros(length(x))

i = 2; n = 4;
ei = zeros(n)

ei[i] = 1; 
ei

unit_vector(i,n) = [zeros(i-1); 1; zeros(n-i)]
unit_vector(2,4)
one(2)
ones(1)
ones(2)

rand(2)
randn(2)

using Plots
temps = [71, 71, 68, 69, 68, 69, 68, 74, 77, 82, 85, 86, 88, 86, 85, 86, 84, 79, 77, 75, 73, 71, 70, 70, 69, 69, 69, 69, 67, 68, 68, 73, 76, 77, 82, 84, 84, 81, 80, 78, 79, 78, 73, 72, 70, 70, 68, 67];
plot(temps, marker = :circle, legend = false, grid = false)
savefig("temperature.pdf")

[0,7,3] + [1,2,0]

[1,9]-[1,1]

x=[0,2,-1]
2.2*x

x/3

3/x

3\x

[1.1, -3.7, 0.3] .- 1.4

0.7 .+ [1,-1]

p_initial = [22.15, 89.32, 57.13];
p_final = [23.05, 87.32, 57.13]; 
r = (p_final - p_initial) ./ p_initial

w=[1,2,2]; z=[1,2,3]
w==z
w .==z

x=[1.1, .5, -1.5,-0.3]
x[abs.(x) .>1]# gives the subvector of x consisting of the entries larger than one in magnitude

#Dot notation works with assignment, allowing you to assign multiple entries of a vector to a scalar value

x=rand(4)
x[1:2] =[-1,1];
x
x[2:3] .=1.3;
x

##Linear Combination##

#you can form a linear combination using scalar-vector multiplication and addtion

a=[1,2]; b=[3,4];
alpha=-0.5; beta=1.5;
c=alpha*a + beta*b;
c

a=[65,78]; b=[34,99];
alpha=-0.5; beta=1.5;
c=alpha*a + beta*b;
c

#function that takes a list of coefficients and a list of vectors as its agruments, and returns linear combinatio. List can be tuples or arrays.
function lincomb(coeff, vectors)
    n = length(vectors[1]) #length of vectors
    a = zeros(n)
    for i = 1:length(vectors)
        a = a + coeff[i] * vectors[i];
    end
    return a
    end

lincomb((-0.5,1.5),([1,2],[3,4]))

lincomb((-0.5,1.5),([65,78],[34,99]))

#checking properties

#check distributive property, [scalar] (vector a+b) = [scalar]a + [scalar]b 
#n=3
#vector a, b and scalar beta randomly generated
#use just defined lincomb function

a = rand(3)
b = rand(3)
beta = randn() #generate random scalar

lhs = beta*(a+b)

rhs = beta*a + beta*b

##1.4_Inner Product
#Inner Product  
x=[-1,2,2];
y=[1,0,-3];
x'*y

#net present value

c = [0.1,0.1,0.1,1.1]
n = length(c)
r = 0.05; #5% per-period interest rate
d = (1+r) .^-(0:n-1)
NPV = c'*d

#total school-age population
s = [zeros(5); ones(14); zeros(81) ];
x = rand(100) * 1000
school_age_pop = s'*x
println("The school-age population is: ", school_age_pop)

##1.5 - Complexit of Vector Operations
#Floating point Operations
a = rand(); b = rand();
lhs = (a+b) * (a-b)
rhs = a^2 - b^2
lhs - rhs

#Complexity
a = randn(10^5); b = randn(10^5); 
@time a'*b
c = randn(10^6); d = (10^6);
@time c'*d

#sparse vectors
a = sparsevec( [ 123456, 123457 ], [ 1.0, -1.0 ], 10^6 )