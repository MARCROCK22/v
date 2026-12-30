interface Named {
	name string
}

struct User {
	name string
}

fn last[T](list ...T) T {
	return list[list.len - 1]
}

fn describe[T Named](x T) string {
	y := last(x, x)
	return y.name
}

fn main() {
	println(describe(User{'ana'}))
}
