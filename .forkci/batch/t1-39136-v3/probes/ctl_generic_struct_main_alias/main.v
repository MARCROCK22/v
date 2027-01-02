import ids

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	b := ids.Box[Id]{
		val: Id('hi')
	}
	println(b)
}
