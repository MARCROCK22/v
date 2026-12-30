struct Own {
	name string = 'a'
}

fn main() {
	mut s := 'x'
	s += Own{}.name
	println(s)
}
