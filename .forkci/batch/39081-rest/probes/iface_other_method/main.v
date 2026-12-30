type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

interface Twice {
	twice() int
}

fn run(t Twice) int {
	return t.twice()
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(run(same(Id(2))))
}
