import ids

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	h := ids.Holder[Id]{
		val: Id(1)
		id:  ids.Id(7)
	}
	println(h)
}
