fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

type Num = int | string

fn show(x Num) {
	match x {
		int { println(wrap(x).str()) }
		string { println(same(x).str()) }
	}
}

fn main() {
	show(1)
	show('a')
}
