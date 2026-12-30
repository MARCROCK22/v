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
	return Card{
		who: x
	}.line()
}

fn main() {
	println(card(User{'ann'}))
}
