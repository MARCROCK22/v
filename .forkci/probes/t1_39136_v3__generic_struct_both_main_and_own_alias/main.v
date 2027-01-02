import ids

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	h := ids.Holder[Id]{
		val: Id('hi')
		id:  ids.Id(7)
	}
	println(h)
}
