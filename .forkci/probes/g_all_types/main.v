fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

struct Pt {
	x int
}

fn show[T](x T) {
	println(need(same(x).str()))
	println(same(x))
	println('<${same(x)}>')
}

fn main() {
	show('s')
	show(i8(-1))
	show(u64(18446744073709551615))
	show(f32(0.1))
	show(`r`)
	show([1, 2])
	show([1, 2]!)
	show({
		'a': 1
	})
	show(?int(3))
	show(['a'])
}
