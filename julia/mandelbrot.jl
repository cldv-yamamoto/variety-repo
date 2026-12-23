function mandelbrot(c; maxiter = 50)
    z = 0.0im
    for i in 1:maxiter
        z = z^2 + c
        abs(z) > 2 && return i
    end
    return maxiter
end

for y in range(-1.2, 1.2; length = 24)
    println(join((mandelbrot(complex(x, y)) == 50 ? '█' : ' ' for x in range(-2.0, 0.6; length = 64))))
end
