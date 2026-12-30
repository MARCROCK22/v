import datatypes.crdt

struct Dot {
	x int
	y int
}

fn register(d Dot) crdt.LWWRegister[Dot] {
	mut r := crdt.new_lwwregister_with_id[Dot]('a')
	r.set_with_timestamp(d, 5)
	return r
}

fn main() {
	println(register(Dot{1, 2}) == register(Dot{1, 2}))
	println(register(Dot{1, 2}) == register(Dot{1, 3}))
}
