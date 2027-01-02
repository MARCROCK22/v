import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

type Val = f64 | Id

fn main() {
	ids.show()
	println(ids.Val(ids.Id(7)))
	v := Val(Id(9))
	println(v)
	if v is Id {
		println(v)
	}
	ids.generic(Id(9))
	ids.generic(ids.Id(8))
}
