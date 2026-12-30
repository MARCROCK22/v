fn ratio() ?f32 {
	return none
}

const x = ratio() or { 1.5 }

fn main() {
	println(x)
}
