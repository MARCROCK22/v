import ids

type Num = int

fn (n Num) str() string {
	return 'Num(${int(n)})'
}

fn run[T](x T) []T {
	return [x]
}

fn main() {
	println(run(ids.Id(1)))
	println(ids.wrap(ids.Id(2)))
	println(ids.wrap(Num(3)))
	x := ids.wrap(Num(4))
	println(x)
}
