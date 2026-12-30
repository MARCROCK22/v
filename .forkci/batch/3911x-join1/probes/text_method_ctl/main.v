struct Own {
	name string = 'a'
}

fn main() {
	println(Own{}.name.to_upper())
}
