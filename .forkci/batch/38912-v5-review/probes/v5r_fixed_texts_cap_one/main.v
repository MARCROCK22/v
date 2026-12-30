fn show(v [2]string) string {
	return v[0] + v[1]
}

fn main() {
	a := 'a'.repeat(2)
	b := 'b'.repeat(2)
	mut x := [a.clone(), a.clone()]!
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = [b.clone(), b.clone()]!
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
}
