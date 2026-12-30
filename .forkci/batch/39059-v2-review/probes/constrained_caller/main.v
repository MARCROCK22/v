struct Receiver {
	n int = 7
}

interface Named {
	name string
}

struct User {
	name string
}

fn (r Receiver) last[T](list ...T) T {
	return list[list.len - 1]
}

fn describe[T Named](x T) string {
	r := Receiver{}
	y := r.last(x, x)
	return y.name
}

fn main() {
	println(describe(User{'ana'}))
}
