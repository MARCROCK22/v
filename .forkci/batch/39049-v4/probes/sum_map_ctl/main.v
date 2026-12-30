import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.same({ 'k': MyValue('a') }, { 'k': MyValue('a') }))
	println(units.same({ 'k': MyValue('a') }, { 'k': MyValue('b') }))
}
