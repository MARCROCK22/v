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

struct Outer {
	Plain
}

fn show(p Plain) string {
	return p.describe()
}

fn main() {
	println(show(Outer{}))
}
