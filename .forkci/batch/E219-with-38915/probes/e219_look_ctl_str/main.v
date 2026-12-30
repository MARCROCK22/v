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

struct Outer {
	Plain
}

fn main() {
	o := Outer{}
	println(o)
	println('${o}')
	println(o.str())
}
