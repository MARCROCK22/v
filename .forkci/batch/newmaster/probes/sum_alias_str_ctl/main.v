struct Id {
	n int
}

fn (i Id) str() string {
	return 'number ${i.n}'
}

type Val = string | Id

fn main() {
	v := Val(Id{1})
	println(v)
	println([v])
	if v is Id {
		println(v)
	}
}
