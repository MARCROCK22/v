fn word(n int) ?string {
	if n % 2 == 0 {
		return 'w${n}'
	}
	return none
}

struct Box {
mut:
	n    int
	text string
	list []int
}

fn value() string {
	mut box := Box{
		text: 'a'
	}
	box.text += word(1) or { '-' }
	box.text += word(2) or { '-' }
	return box.text
}

fn main() {
	println(value())
}
