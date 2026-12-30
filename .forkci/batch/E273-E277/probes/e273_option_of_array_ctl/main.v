type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn first_of[U](x ?[]U, other U) U {
	y := x or { return other }
	return y[0]
}

fn main() {
	println(first_of(maybe([Id(1)]), Id(2)))
}
