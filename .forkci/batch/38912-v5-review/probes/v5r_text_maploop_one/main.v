fn show(v string) string {
	return v
}

fn main() {
	a := 'a'.repeat(2)
	b := 'b'.repeat(2)
	mut xs := {
		'k': a.clone()
	}
	for _, mut x in xs {
		old := x
		n := 1
		x = b.clone()
		println('${show(old)} ${show(x)} ${n}')
	}
}
