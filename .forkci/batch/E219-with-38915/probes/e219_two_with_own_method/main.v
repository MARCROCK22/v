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

struct Other {}

fn (o Other) describe() string {
	return 'other'
}

struct Both {
	PlainAlias
	Other
}

fn (b Both) describe() string {
	return 'both'
}

fn main() {
	println(Both{}.describe())
}
