clc;
clear all;
open('fault.slx');
sim('fault.slx');
currentA = current1;
currentB = current2;
currentC = current3;
currentG = current4;
[cA, LA] = wavedec(currentA, 1, 'db4');
[cB, LB] = wavedec(currentB, 1, 'db4');
[cC, LC] = wavedec(currentC, 1, 'db4');
[cG, LG] = wavedec(currentG, 1, 'db4');
coefA = detcoef(cA, LA, 1);
coefB = detcoef(cB, LB, 1);
coefC = detcoef(cC, LC, 1);
coefG = detcoef(cG, LG, 1);
m = max(coefA)
n = max(coefB)
p = max(coefC)
q = max(coefG)
if m > 200 
    if n > 200
        if p > 200
             if q > 200
disp("Three Phase to ground Fault is Detected")
        end
    end
    end
end
if m > 200 
    if n > 200
        if p > 200
             if q < 200
disp("Three Phase Fault is Detected")
        end
    end
    end
end
if m > 200 
    if n > 200
        if p < 200
             if q > 200
disp("Double Line to Gournd Fault (AB-G) is Detected")
        end
    end
    end
end
if m > 200 
    if n < 200
        if p > 200
             if q > 200
disp("Double Line to Gournd Fault (AC-G) is Detected")
        end
    end
    end
end
if m < 200 
    if n > 200
        if p > 200
             if q > 200
disp("Double Line to Gournd Fault (BC-G) is Detected")
        end
    end
    end
end
if m > 200 
    if n > 200
        if p < 200
            if q < 200
disp("Line to Line Fault Between Phase A and B is Detected")
        end
    end
    end
end
if m > 200 
    if n < 200
        if p > 200
            if q < 200
disp("Line to Line Fault Between Phase A and C is Detected")
        end
    end
    end
end
if m < 200 
    if n > 200
        if p > 200
            if q < 200
disp("Line to Line Fault Between Phase B and C is Detected")
        end
    end
    end
end
if m > 200 
    if n < 200
        if p < 200
            if q > 200
disp("Single Line to Ground Fault in Phase A is Detected")
        end
    end
    end
end
if m < 200 
    if n > 200
        if p < 200
            if q > 200
disp("Single Line to Ground Fault in Phase B is Detected")
        end
    end
    end
end
if m < 200 
    if n < 200
        if p > 200
            if q > 200
disp("Single Line to Ground Fault in Phase C is Detected")
        end
    end
    end
end
if m < 200 
    if n < 200
        if p < 200
            if q < 200
disp("No Fault is Detected. System is Normal")
        end
    end
    end
end