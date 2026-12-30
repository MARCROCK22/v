type Num = int

fn f(mut a ?Num) int {
	h := fn [a] () int {
		return int(a or { return -1 })
	}
	return h()
}

fn main() {
	mut p := ?Num(Num(3))
	println(f(mut p))
	p = none
	println(f(mut p))
}
