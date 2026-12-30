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

type Third = PlainAlias

struct Outer {
	Third
}

fn main() {
	mut o := Outer{}
	o.set(3)
	println(o.describe())
}
