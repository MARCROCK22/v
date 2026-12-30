import mid
import value


fn main() {
	g := mid.G[int]{ b: value.Box[int]{} }
	println(g.b.str() == value.Box[int]{}.str())
	println(typeof(g.b).name == typeof(value.Box[int]{}).name)
}
