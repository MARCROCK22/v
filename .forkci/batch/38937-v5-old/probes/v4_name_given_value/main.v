import m



fn main() {
	size := 500
	println(m.Box{
		k: size
		p: m.Point{
			x: size + 1
		}
	}.s())
	println(m.Box{
		v: m.twice(size)
	}.s())
}
