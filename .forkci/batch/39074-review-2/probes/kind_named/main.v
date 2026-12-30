enum Color {
	red
	blue
}

fn f(mut a ?Color) int {
	h := fn [a] () int {
		v := a or { return -1 }
		return int(v)
	}
	return h()
}

fn main() {
	mut p := ?Color(Color.blue)
	println(f(mut p))
	p = none
	println(f(mut p))
}
