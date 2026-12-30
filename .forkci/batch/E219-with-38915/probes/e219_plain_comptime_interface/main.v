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

fn check[T](_ T) string {
	$if T is Describes {
		return 'yes'
	}
	return 'no'
}

fn main() {
	println(check(Outer{}))
	println(check(1))
}
