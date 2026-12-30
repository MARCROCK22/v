fn show(v string) string {
	return v
}

fn main() {
	a := 'a'.repeat(2)
	b := 'b'.repeat(2)
	mut x := a.clone()
	f := fn [mut x, a, b] () {
		g := fn [mut x, a, b] () {
			old := x
			n := 1
			x = b.clone()
			println('${show(old)} ${show(x)} ${n}')
		}
		g()
	}
	f()
}
