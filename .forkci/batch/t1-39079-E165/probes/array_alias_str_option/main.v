type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

fn main() {
	x := ?[]Id([Id(1)])
	if x != none {
		println(x)
		println(x.str())
	}
}
