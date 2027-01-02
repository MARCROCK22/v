struct Span {
	offset u32
	len    u32
}

struct Named {
	name  string
	items []int
	span  Span
}

fn main() {
	mut ids := []u32{len: 8}
	p := ids.data
	for i in 0 .. 3 {
		span := Span{u32(i + 1), u32(i * 10)}
		unsafe {
			*&Span(&(&u32(p))[i * 2 + 1]) = span
		}
	}
	println(ids)
	mut n := [Named{'a', [1], Span{1, 2}}, Named{'b', [2], Span{3, 4}}]
	m := Named{'c', [3, 4], Span{5, 6}}
	unsafe {
		*&Named(&n[1]) = m
		*(&Span(&n[0].span)) = Span{7, 8}
	}
	println(n)
	println(m.items)
}
