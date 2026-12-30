interface Named {
	name string
}

struct User {
	name string
}

struct Card[T] {
	who T
}

fn (c Card[T]) line() string {
	return '${T.name} ${c.who.name}'
}

fn card[T Named](x T) string {
	c := Card{
		who: x
	}
	return c.line()
}

fn main() {
	println(card(User{'ann'}))
}
