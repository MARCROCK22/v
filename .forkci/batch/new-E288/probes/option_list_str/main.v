type Ids = []Id

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Ids) str() string {
	return '${i.len} ids'
}

fn show(x ?[]Id) {
	if x != none {
		println(x.str())
		println(x)
	}
}

fn main() {
	show([Id(1), Id(2)])
	x := [Id(3)]
	println(x.str())
}
