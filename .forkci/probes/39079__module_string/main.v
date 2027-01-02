import ids

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

type Val = f64 | Id

fn main() {
	ids.show()
	println(ids.Val(ids.Id(7)))
	v := Val(Id('a'))
	println(v)
	if v is Id {
		println(v)
	}
	ids.generic(Id('a'))
	ids.generic(ids.Id(8))
}
