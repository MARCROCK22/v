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
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = Doc{b.clone(), [b.clone()]}
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
