const size = 2

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn total(a [size]Thing, b [size]Box[int]) int {
	return a[1].n + b[1].v
}

fn main() {
	println(total([Thing{1}, Thing{2}]!, [Box[int]{3}, Box[int]{4}]!))
	mut m := [size][size]int{}
	m[1][1] = 5
	println(m)
	b := Box[[size]Thing]{
		v: [Thing{6}, Thing{7}]!
	}
	println(b.v[1].n)
}
