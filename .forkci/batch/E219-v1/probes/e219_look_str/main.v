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

fn (p Plain) str() string {
	return 'P${p.id}'
}

type PlainAlias = Plain

struct Outer {
	PlainAlias
}

fn main() {
	o := Outer{}
	println(o)
	println('${o}')
	println(o.str())
}
