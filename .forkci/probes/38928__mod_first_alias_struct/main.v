import shapes


fn main() {
	s := shapes.Has{}.sum
	if s is shapes.Round {
		println(s.radius)
	}
	println(shapes.Has{k: 1}.sum is shapes.Square)
	println([]shapes.Has{len: 2}[1].sum)
}
