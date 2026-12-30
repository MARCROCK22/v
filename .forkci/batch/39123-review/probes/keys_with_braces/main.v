fn one[A]() string {
	return A.name
}

fn two[A, B]() string {
	return '${A.name} ${B.name}'
}

fn last[A](a A) A {
	return a
}

fn call(f fn () string) string {
	return f()
}

struct Table {
	cells map[[2]int]string
	calls map[[2]int]fn () string
}

const table = {
	[2]int{}: 'zero'
}

fn zero() string {
	return 'called'
}

fn of_parameter(cells map[[2]int]string, mut other map[[2]int]string) {
	println(cells[[2]int{}])
	println(cells[[2]int])
	other[[2]int{}] = 'set'
	println(other[[2]int])
}

fn main() {
	s := Table{
		cells: {
			[2]int{}: 'cell'
		}
		calls: {
			[2]int{}: zero
		}
	}
	println(s.cells[[2]int{}])
	f := s.calls[[2]int{}] or { return }
	println(f())
	println(table[[2]int{}])
	one := {
		[2]int{}: zero
	}
	g := one[[2]int{}] or { return }
	println(g())
	mut other := map[[2]int]string{}
	of_parameter(s.cells, mut other)
}
