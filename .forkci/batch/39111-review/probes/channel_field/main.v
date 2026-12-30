import mid
import value


fn main() {
	g := mid.G[int]{
		c: chan value.Box[int]{cap: 1}
	}
	g.c <- value.Box[int]{ v: 5 }
	b := <-g.c
	println(b.v)
}
