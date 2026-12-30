import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.same({ 'k': Value('a') }, { 'k': Value('a') }))
	println(units.same({ 'k': Value('a') }, { 'k': Value('b') }))
}
