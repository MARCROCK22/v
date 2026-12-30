import shapes


fn main() {
	s := shapes.Has{}.sum
	if s is shapes.Rich {
		println(s.tags)
		println(s.names)
		println(s.item.shape.name())
		println(s.fixed)
	}
	println(shapes.Has{k: 1}.sum is shapes.Square)
	println([]shapes.Has{len: 2}[1].sum)
}
