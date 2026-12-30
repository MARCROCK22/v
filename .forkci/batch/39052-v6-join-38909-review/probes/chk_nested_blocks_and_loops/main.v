fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn run[T](x T) {
	for i in 0 .. 2 {
		a, b := i, [x]
		for j in 0 .. 1 {
			c, d := b[0], a + j
			y := id(c)
			z := id(d)
			println('${y} ${z}')
		}
		if i == 1 {
			c, d := [a], b
			y := id(c)
			z := id(d)
			println('${y} ${z}')
		}
	}
	for a, b := 0, [x]; a < 1; a++ {
		y := id(b)
		println(y)
	}
	i, j := x, 1.5
	y := id(i)
	z := id(j)
	println('${y} ${z}')
}

fn main() {
	run('s')
}
