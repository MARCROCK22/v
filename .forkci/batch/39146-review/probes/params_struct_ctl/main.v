const add = add_to

@[params]
struct Opt {
	by int = 3
}

fn add_to(name string, mut l []int, o Opt) int {
	l << name.len * o.by
	return l.len
}

fn main() {
	mut l := []int{}
	add_to('a', mut l)
	n := add_to('bb', mut l, by: 5)
	println('${l} ${n}')
}
