fn main() {
	mut a := [1, 2]
	f := fn [mut a] () string {
		a << 3
		return a.str()
	}
	println(f())
	g := fn [a] () string {
		return a.str()
	}
	println(g())
	mut x := [1, 2]!
	h := fn [mut x] () string {
		x[0] = 5
		return x.str()
	}
	println(h())
}
