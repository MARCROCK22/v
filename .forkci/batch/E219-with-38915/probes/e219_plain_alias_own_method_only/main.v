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

fn (p PlainAlias) extra() string {
	return 'extra ${p.id}'
}

struct Outer {
	PlainAlias
}

fn main() {
	mut o := Outer{}
	o.set(3)
	println(o.extra())
	println(o.describe())
}
