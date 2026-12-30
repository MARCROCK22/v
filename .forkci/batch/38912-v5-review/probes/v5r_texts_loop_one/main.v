fn show(v []string) string {
	return v.join('')
}

fn main() {
	a := 'a'.repeat(2)
	b := 'b'.repeat(2)
	mut xs := [[a.clone()]]
	for mut x in xs {
		old := x
		n := 1
		x = [b.clone()]
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
