import unknowns

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

fn local(x unknowns.Named) string {
	return x.name()
}

fn main() {
	println(unknowns.show(Cat{}))
	println(local(Cat{}))
	println(unknowns.show_all([Cat{}, Cat{}]))
	named := unknowns.Named(Cat{})
	println(named.name())
}
