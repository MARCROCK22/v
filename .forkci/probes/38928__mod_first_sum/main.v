import shapes


fn main() {
	s := shapes.Has{}.sum
	if s is shapes.Shape {
		println(s.name())
	}
	println(shapes.Has{k: 1}.sum is shapes.Square)
	println([]shapes.Has{len: 2}[1].sum)
}
