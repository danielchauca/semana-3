% --- SOLUCIÓN DE ECUACIONES NO LINEALES (VERSIÓN FINAL) ---
clc; clear;

% 1. Entrada de datos general
fprintf('--- Analizador de Raíces ---\n');
func_str = input('Ingrese la función f(x) (ejemplo: x*cos(x) - 1): ', 's');
f = inline(func_str); 

% AQUÍ PEDIMOS LA TOLERANCIA (Ejemplo: 1e-6)
tol = input('Ingrese la tolerancia o error (ejemplo: 1e-6): ');

fprintf('\nSeleccione el método:\n');
fprintf('1. Bisección\n2. Newton-Raphson\n3. Secante\n4. Comparativo\n');
opcion = input('Opción: ');

% --- LÓGICA DE MÉTODOS ---

% --- MÉTODO DE BISECCIÓN AJUSTADO ---
if opcion == 1 || opcion == 4
    fprintf('\n--- MÉTODO DE BISECCIÓN ---\n');
    a = input('Ingrese a: ');
    b = input('Ingrese b: ');
    
    if f(a) * f(b) >= 0
        fprintf('Error: No hay cambio de signo en el intervalo [%.2f, %.2f]\n', a, b);
    else
        it = 0; 
        c = (a + b) / 2; % Calculamos el primer punto medio
        
        % CAMBIO AQUÍ: La condición ahora es el valor de la función |f(c)|
        while abs(f(c)) > tol 
            it = it + 1;
            if f(a) * f(c) < 0
                b = c;
            else
                a = c;
            end
            c = (a + b) / 2; % Actualizamos el punto medio
        end
        
        fprintf('Raíz obtenida: %.8f\nIteraciones: %d\n|f(c)|: %.1e\n', c, it, abs(f(c)));
    end
end

% B) NEWTON-RAPHSON
if opcion == 2 || opcion == 4
    fprintf('\n--- MÉTODO DE NEWTON-RAPHSON ---\n');
    x0 = input('Ingrese x0 (semilla): ');
    
    syms x; % Variable simbólica para derivar
    f_sym = eval(func_str);
    df_sym = diff(f_sym, x);
    df = inline(char(df_sym));
    
    it = 0; error_calc = 100; xn = x0;
    while error_calc > tol
        it = it + 1;
        xn_prev = xn;
        xn = xn_prev - f(xn_prev)/df(xn_prev);
        error_calc = abs(xn - xn_prev);
        if it > 1000, break; end % Límite de seguridad
    end
    fprintf('Raíz obtenida: %.8f\nIteraciones: %d\nError: %.1e\n', xn, it, error_calc);
end

% C) SECANTE
if opcion == 3 || opcion == 4
    fprintf('\n--- MÉTODO DE LA SECANTE ---\n');
    x0 = input('Ingrese x0: ');
    x1 = input('Ingrese x1: ');
    
    it = 0; error_calc = 100;
    while error_calc > tol
        it = it + 1;
        if (f(x1) - f(x0)) == 0, break; end
        x2 = x1 - f(x1) * (x1 - x0) / (f(x1) - f(x0));
        error_calc = abs(x2 - x1);
        x0 = x1;
        x1 = x2;
        if it > 1000, break; end
    end
    fprintf('Raíz obtenida: %.8f\nIteraciones: %d\nError: %.1e\n', x1, it, error_calc);
end