type Num = int

fn main() {
	f := fn (mut a ?Num) int {
		h := fn [a] () int {
			return int(a or { return -1 })
		}
		return h()
	}
	mut p := ?Num(Num(3))
	println(f(mut p))
	p = none
	println(f(mut p))
}
