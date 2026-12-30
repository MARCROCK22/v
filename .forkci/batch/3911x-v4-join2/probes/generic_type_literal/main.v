struct Own {
	name int = 5
}

fn inc[T]() int {
	return T{}.name + 1
}

fn main() {
	println(inc[Own]())
}
