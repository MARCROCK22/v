fn ratio() ?f32 {
	return none
}

fn main() {
	x := ratio() or { 1.5 }
	println(x)
}
