fn same(value string) string {
	return value
}

struct Deep {
	text string = same('item')
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.text
}

fn main() {
	deep := Deep{
		text: 'given'
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
