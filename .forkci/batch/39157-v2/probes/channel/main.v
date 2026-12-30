import mid

fn main() {
	b := chan mid.Box[int]{cap: 1}
	g := mid.G{
		b: b
	}
	g.b <- mid.Box[int]{
		v: 3
	}
	c := <-g.b
	println(c.v)
}
