fn same(value string) string {
	return value
}

struct Box[T] {
	value T
	text  string = same('box')
}

struct Deep {
	box Box[int]
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.box.text
}

fn main() {
	deep := Deep{
		box: Box[int]{
			text: 'given'
		}
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
