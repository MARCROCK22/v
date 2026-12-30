module main

import shape

$if shape.size == 5 {
	fn selected() string {
		return 'then'
	}
} $else {
	fn selected() string {
		return 'else'
	}
}

$if shape.size >= 6 {
	const limit = 60
} $else $if shape.size >= 3 {
	const limit = 30
} $else {
	const limit = 0
}

$if shape.on {
	struct Item {
		field int = 1
	}

	fn (i Item) show() string {
		return 'shown'
	}

	enum Color {
		blue
	}

	type Alias = int
} $else {
	struct Item {
		field int = 2
	}
}

$if shape.name == 'x' && shape.size == 5 {
	import os
	fn os_name() string {
		return if os.getwd().len > 0 { 'ok' } else { 'no' }
	}
} $else {
	fn os_name() string {
		return 'wrong'
	}
}

$if limit == 30 {
	const chained = 1
} $else {
	const chained = 2
}

fn main() {
	println(selected())
	println(limit)
	println(Item{}.field)
	println(Item{}.show())
	println(Color.blue)
	println(os_name())
	println(chained)
	println(Alias(3))
}
