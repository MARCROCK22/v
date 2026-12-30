import units

type MyThing = int | string

fn main() {
	println(units.same(MyThing('a'), MyThing('a')))
	println(units.same(MyThing('a'), MyThing('b')))
}
