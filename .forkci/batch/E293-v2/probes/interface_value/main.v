interface Named {
	name(s string) string
}

struct Dog {}

fn (d Dog) name(s string) string {
	return s + 'dog'
}

fn main() {
	n := Named(Dog{})
	p := &n
	f := p.name
	println(f('a '))
}
