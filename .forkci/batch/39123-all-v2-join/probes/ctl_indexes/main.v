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

fn call_a() string {
	return 'a'
}

fn call_b() string {
	return 'b'
}

fn main() {
	mut m := map[[2]int]int{}
	m[[1, 2]!] = 3
	m[[2]int{}] = 4
	println(m[[1, 2]!])
	println(m[[2]int{}])
	s := Table{
		cells: {
			[2]int{}: 'zero'
		}
	}
	println(s.cells[[2]int{}])
	one_list := [7, 8]
	one := [1, 0]
	println(one_list[one[0]])
	fns := [call_a, call_b]
	g := fns[one[0]]
	println(g())
}
