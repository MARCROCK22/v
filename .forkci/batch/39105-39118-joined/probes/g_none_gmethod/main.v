module main

struct Box[T] {
	x T
}

fn (b Box[T]) show() {
	println({
		'a'
	})
}

fn main() {
	Box[int]{}.show()
}
