import shapes


fn main() {
	s := shapes.Has{}.sum
	if s is shapes.Color {
		println(s)
		println(int(s))
	}
	println(shapes.Has{k: 1}.sum is shapes.Square)
	println([]shapes.Has{len: 2}[1].sum)
}
