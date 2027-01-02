import os,sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from trace_lib import *
from sympy import *
x,y,t,s=symbols('x y t s',real=True); R=Rational; z=lambda e: simplify(e)==0; f=symbols('f',positive=True)
c('8.1', 4-0==4, '= «(1/4)» ∫ from 0 to 4','requires «(1/4)» times')
c('8.2', z(diff(t**3,t)-3*t**2) and z(diff(2*t**3,t)-6*t**2) and not z(6*t**2-3*t**2), 's(t) = «t³» + s₀, where','3t² is «t³»','d/dt(t³) = «3t²»','d/dt(2t³) = «6t² ≠ 3t²»','is «t^3» + s0','correct coefficient «1»')
c('8.3', 20+12==32, '20 + 12 = «32»','since «32»')
g=2*x-x**2
c('8.4', solve(x**2-2*x,x)==[0,2], 'gives x = «0» and x = «2»: bounds «0» and «2»','meet at x = «2»','gives x=«0» and x=«2»')
c('8.4', 2*1>1**2, '2x = «2» > x² = «1»')
c('8.4', integrate(g,(x,0,2))==R(4,3) and 4-R(8,3)==R(4,3), '∫ from «0» to «2» («2x − x²») dx = «4 − 8/3 = 4/3»')
c('8.5', solve(y**2-4,y)==[-2,2], 'gives y = «−2» and y = «2»')
c('8.5', integrate(4-y**2,(y,-2,2))==R(32,3) and R(16,3)+R(16,3)==R(32,3) and 4*2-R(8,3)==R(16,3), '∫ from «−2» to «2» («4 − y²») dy = «16/3 − (−16/3) = 32/3»')
c('8.5', 4>0**2, '4 > «0²»')
c('8.6', HAND, '«[0, 2], [2, 4], [4, 6]»','«[0,2], [2,4], and [4,6]»','∫ from «0» to «2» + ∫ from «2» to «4» + ∫ from «4» to «6»','x = «1, 3, 5»')
A=(4-x**2)**2
c('8.7', solve(x**2-4,x)==[-2,2], 'x = «±2»','s = «4 − x²»')
c('8.7', z(expand(A)-(16-8*x**2+x**4)) and integrate(A,(x,-2,2))==R(512,15) and 2*(32-R(64,3)+R(32,5))==R(512,15), 'A(x) = «(4 − x²)²»','∫ from «−2» to «2» («16 − 8x² + x⁴») dx = «2(32 − 64/3 + 32/5) = 512/15»','is «(4 - x^2)^2»')
semi=lambda d: pi*(d/2)**2/2
c('8.8', z(semi(s)-pi*s**2/8), '(1/2)π(s/2)² = «πs²/8»')
c('8.8', z(R(1,2)*s*s*sqrt(3)/2-sqrt(3)/4*s**2) and z(R(1,2)*s*(s/2)-s**2/4), 'A = «(√3/4)s²»','A = «s²/2»; with hypotenuse s: A = «s²/4»')
c('8.8', simplify((pi*s**2/2)/semi(s))==4 and simplify((s**2/2)/(s**2/4))==2, '«4» times too big','«2» times too big')
c('8.8', simplify(pi*(6-x)**2/semi(6-x))==8, '«8» times too big')
c('8.8', z(semi(6-x)-pi*(6-x)**2/8), '(1/2)π((6 − x)/2)² = «π(6 − x)²/8»','∫ from a to b «π(6 − x)²/8» dx','radius is «(6 − x)/2»','radius is «(6-x)/2»','is «(1/2)*pi*((6-x)/2)^2»','radius «(6 − x)/2». (2) A(x) = «(1/2)π((6 − x)/2)²»')
c('8.10', z((f-(-3))-(f+3)) and 0-(-3)==3, 'f(x) − (−3) = «f(x) + 3»','«3» above the line, so each slice has a hole of radius «3»','((«f(x) + 3)² − 3²»)','f(x) - (-3) = «f(x) + 3»','radius is «f(x) + 3»','which is «3» units','inner radius «3»','((«f(x) + 3)^2 - 3^2»)')
c('8.11', z((x+1)**2-x**2-(2*x+1)), '= π(«2x + 1»)','(«2x + 1») dx')
c('8.11', z(-(x**2-(x+1)**2)-(2*x+1)) and expand(x**2-(x+1)**2).subs(x,1)<0, '−π ∫ from a to b (x² − (x + 1)²) dx')
c('8.12', z((f-(-2))-(f+2)), 'f(x) − (−2) = «f(x) + 2», r = «g(x) + 2»','((«f(x) + 2)² − (g(x) + 2)²»)','«(f(x)+2)^2 - (g(x)+2)^2»','that «+2» shift')
L=Integral(sqrt(1+4*x**2),(x,0,2)); exact=sqrt(17)+asinh(4)/4
c('8.13', z(diff(x**2,x)-2*x) and abs(N(L)-4.647)<5e-4 and abs(N(L)-N(exact))<1e-10, 'dy/dx = «2x»','√(1 + «(2x)²») dx','√(1 + «4x²») dx','L ≈ «4.647»','sqrt(1 + «(2x)^2») dx')
c('8.13', HAND, '√(1 + «(x²)²») dx','sqrt(1 + «(x^2)^2»)')
done('u8')
