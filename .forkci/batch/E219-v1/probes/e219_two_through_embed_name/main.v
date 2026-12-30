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

fn main() {
	b := Both{}
	println(b.PlainAlias.describe())
	println(b.Other.describe())
}
