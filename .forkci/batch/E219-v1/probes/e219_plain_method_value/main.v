struct Plain {
mut:
	id int
}

fn (p Plain) describe() string {
	return 'plain ${p.id}'
}

fn (mut p Plain) set(id int) {
	p.id = id
}

type PlainAlias = Plain

struct Outer {
	PlainAlias
}

fn main() {
	mut o := Outer{}
	o.set(3)
	f := o.describe
	println(f())
}
