module holders

import payloads { Payload }

// Item is a type argument in `Pair`.
pub struct Item {
pub:
	id int
}

// Pair has two type parameters.
pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub struct Holder[T] {
pub:
	one    Payload[T]
	many   []Payload[T]
	opt    ?Payload[T]
	nested Payload[Payload[T]]
	pair   Pair[T, Item]
}

// new_holder returns a holder of the payload `one`.
pub fn new_holder[T](one Payload[T]) Holder[T] {
	return Holder[T]{
		one:  one
		many: [one]
	}
}
