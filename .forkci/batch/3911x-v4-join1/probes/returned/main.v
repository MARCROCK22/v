struct Own {
	name int = 5
}

fn get() int {
	return Own{}.name + 1
}

fn main() {
	println(get())
}
