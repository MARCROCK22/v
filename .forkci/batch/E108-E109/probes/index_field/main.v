type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Ids = []Id

struct Box {
	x Ids
}

fn main() {
	b := Box{[Id(1)]}
	println(b.x[0])
}
