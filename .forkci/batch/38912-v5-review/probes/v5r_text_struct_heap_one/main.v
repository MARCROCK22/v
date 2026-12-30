struct Doc {
	name string
	tags []string
}

fn show(v Doc) string {
	return v.name + v.tags[0]
}

struct Keep {
mut:
	p &Doc = unsafe { nil }
}

fn run(mut keep Keep) {
	a := 'a'.repeat(2)
	b := 'b'.repeat(2)
	mut x := Doc{a.clone(), [a.clone()]}
	keep.p = &x
	old := x
	n := 1
	x = Doc{b.clone(), [b.clone()]}
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
