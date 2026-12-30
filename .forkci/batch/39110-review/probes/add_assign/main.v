struct Own {
	name int = 5
}

fn main() {
	mut x := 1
	x += Own{}.name
	x -= Own{}.name - 1
	println(x)
}
