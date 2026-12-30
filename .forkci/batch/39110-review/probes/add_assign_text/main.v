struct Own {
	name string = 'a'
}

fn main() {
	mut x := 'x'
	x += Own{}.name
	println(x + Own{}.name)
}
