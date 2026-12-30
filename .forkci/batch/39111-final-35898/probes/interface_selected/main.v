import mid
import value
import labels


fn main() {
	g := mid.G[int]{
		g: value.Five{}
	}
	println(g.g.get())
	println(labels.Getter[int]{ x: 2 }.x)
}
