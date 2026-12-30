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

interface Describes {
	describe() string
}

fn show(d Describes) string {
	return d.describe()
}

fn main() {
	println(show(Outer{}))
	list := [Describes(Outer{}), Plain{}]
	for d in list {
		println(d.describe())
	}
}
