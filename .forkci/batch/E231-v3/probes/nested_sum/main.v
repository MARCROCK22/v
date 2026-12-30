fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Thing = Item | int

struct Deep {
	thing Thing
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return if e.deep.thing is int { 'int' } else { 'other' }
}

fn main() {
	deep := Deep{
		thing: Thing(5)
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
