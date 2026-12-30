import m

fn other() !string {
	return error('mine')
}

fn nine() ?int {
	return 9
}

fn no() bool {
	return false
}

fn main() {
	list := []m.Box{len: 2, init: m.Box{ k: index }}
	println(list.map(it.k))
	println(list[1].fixed)
	println(list[1].v)
}
