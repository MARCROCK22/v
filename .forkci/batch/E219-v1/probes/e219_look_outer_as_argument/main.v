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

fn show(p Plain) string {
	return p.describe()
}

fn main() {
	println(show(Outer{}))
}
