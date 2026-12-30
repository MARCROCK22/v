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
	mut x := Doc{a.clone(), [a.clone()]}
	run := fn (mut x Doc, other Doc) {
		old := x
		n := 1
		x = other
		println('${show(old)} ${show(x)} ${n}')
	}
	run(mut x, Doc{b.clone(), [b.clone()]})
	println(show(x))
}
