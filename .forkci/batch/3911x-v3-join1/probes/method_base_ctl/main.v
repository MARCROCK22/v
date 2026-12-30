struct Own {
	name int = 5
}

fn (o Own) same() Own {
	return o
}

fn main() {
	println(Own{}.same().name + 1)
}
