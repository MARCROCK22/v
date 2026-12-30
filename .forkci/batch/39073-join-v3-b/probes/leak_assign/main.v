fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	o := ?int(none)
	f := fn () int {
		mut o := ?int(none)
		o = 5
		return num(o)
	}
	println(f())
	println(o or { 8 })
	println(num(o))
}
