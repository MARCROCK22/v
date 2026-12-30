import mid

fn main() {
	list := [mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}, mid.G{
		b: mid.Box[int]{
			v: 4
		}
	}]
	println(list[1].b.v)
}
