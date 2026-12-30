struct Own {
	name ?int = 5
}

fn main() {
	x := Own{}.name or { 3 }
	println(x + 1)
	y := Own{ name: none }.name or { 3 }
	println(y + 1)
}
