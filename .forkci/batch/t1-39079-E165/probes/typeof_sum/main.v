type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Val = string | Id

fn main() {
	v := Val(Id(1))
	if v is Id {
		println(typeof(v).name)
	}
}
