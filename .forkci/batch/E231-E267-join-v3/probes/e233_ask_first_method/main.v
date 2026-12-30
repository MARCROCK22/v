fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

const words = ['x', 'y']

struct Part {
	text string = words.first()
}

struct First {
	part Part
}

struct Second {
	part Part
}

type Either = First | Second

fn main() {
	e := Either(First{
		part: Part{
			text: 'given'
		}
	})
	println(e.part.text)
}
