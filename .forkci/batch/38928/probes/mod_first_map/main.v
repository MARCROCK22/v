import shapes


fn main() {
	s := shapes.Has{}.sum
	if s is map[string]int {
		println(s.len)
		println(s['x'])
	}
	println(shapes.Has{k: 1}.sum is shapes.Square)
	println([]shapes.Has{len: 2}[1].sum)
}
