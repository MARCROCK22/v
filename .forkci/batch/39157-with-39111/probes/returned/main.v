import mid

fn make() mid.G[int] {
	return mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
}

fn main() {
	println(make().b.v)
}
