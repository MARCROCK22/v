struct Own {
	name int = 5
}

fn main() {
	mut x := 0
	x = Own{}.name + 1
	println(x)
}
