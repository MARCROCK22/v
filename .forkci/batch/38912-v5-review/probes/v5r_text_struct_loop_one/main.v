struct Doc {
	name string
	tags []string
}

fn show(v Doc) string {
	return v.name + v.tags[0]
}

fn main() {
	a := 'a'.repeat(2)
	b := 'b'.repeat(2)
	mut xs := [Doc{a.clone(), [a.clone()]}]
	for mut x in xs {
		old := x
		n := 1
		x = Doc{b.clone(), [b.clone()]}
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
