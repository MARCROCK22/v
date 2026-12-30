const inc = add_mut

struct Acc {
mut:
	n int
}

fn add_mut(mut l []int) {
	l << 7
}

fn (mut a Acc) inc(l []int) {
	a.n += l.len
}

struct Maker {}

fn Maker.inc(n int) int {
	return n + 1
}

fn main() {
	mut l := []int{}
	mut a := Acc{}
	add_mut(mut l)
	a.inc(l)
	a.inc(l)
	println('${l} ${a.n} ${Maker.inc(4)}')
}
