import left
import right

type Both = left.Item | right.Item

struct Holder {
mut:
	one  Both = right.Item{ b: 11 }
	list []Both
	map  map[string]Both
}

fn show(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		right.Item { 'right ${b.b}' }
	}
}

fn maybe(n int) ?Both {
	if n == 0 {
		return none
	}
	return if n == 1 { Both(left.Item{12}) } else { Both(right.Item{ b: 13 }) }
}

fn main() {
	mut h := Holder{}
	println(show(h.one))
	h.one = left.Item{2}
	h.list << left.Item{3}
	h.list << right.Item{ b: 4 }
	h.map['r'] = right.Item{ b: 5 }
	println(show(h.one))
	for v in h.list {
		println(show(v))
	}
	println(show(h.map['r'] or { panic('none') }))
	println(show(maybe(1) or { panic('none') }))
	println(show(maybe(2) or { panic('none') }))
	arr := [Both(left.Item{7}), right.Item{ b: 8 }]
	println(arr.map(show(it)))
}
