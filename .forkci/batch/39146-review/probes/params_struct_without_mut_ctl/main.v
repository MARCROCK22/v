const add = add_to

@[params]
struct Opt {
	by int = 3
}

fn add_to(name string, o Opt) int {
	return name.len * o.by
}

fn main() {
	println(add_to('a'))
	println(add_to('bb', by: 5))
}
