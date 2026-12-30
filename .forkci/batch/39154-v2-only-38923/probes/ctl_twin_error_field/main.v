fn same[T](value T) T {
	return value
}

struct Problem {
	Error
	n int
}

fn (p Problem) msg() string {
	return same('problem ${p.n}')
}

struct Item {
	err IError
}

fn (a Item) == (b Item) bool {
	return a.err.msg() == b.err.msg()
}

fn main() {
	println(same(7))
	items := [Item{IError(Problem{ n: 1 })}]
	println(Item{IError(Problem{ n: 1 })} in items)
	println(Item{IError(Problem{ n: 2 })} in items)
}
