fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

struct Table {
	cells map[[2]int]string
}

fn main() {
	mut m := map[[2]int]int{}
	m[[2]int{}] = 4
	println(m[[2]int])
	s := Table{
		cells: {
			[2]int{}: 'zero'
		}
	}
	println(s.cells[[2]int])
}
