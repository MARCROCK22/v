fn show(list []?int) {
	for o in list {
		println(o or { -1 })
	}
}

fn main() {
	mut opts := []?int{}
	opts << 1
	opts << none
	for mut o in opts {
		list := [o]
		show(list)
		show([o, o])
		pair := [o, o]!
		println(pair[1] or { -1 })
	}
	mut one := ?int(5)
	f := fn [mut one] () {
		one = 6
		list := [one]
		show(list)
	}
	f()
}
