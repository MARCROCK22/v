import knowns

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

fn local(x knowns.Named) string {
	return x.name()
}

fn main() {
	println(knowns.show(Cat{}))
	println(local(Cat{}))
	println(knowns.show_all([Cat{}, Cat{}]))
	named := knowns.Named(Cat{})
	println(named.name())
}
