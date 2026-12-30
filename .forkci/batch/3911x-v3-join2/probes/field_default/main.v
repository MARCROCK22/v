struct Own {
	name int = 5
}

struct Two {
	n int = Own{}.name + 1
}

fn main() {
	println(Two{}.n)
}
