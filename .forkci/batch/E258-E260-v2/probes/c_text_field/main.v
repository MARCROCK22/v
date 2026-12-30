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

fn yes() bool {
	return true
}

const x = if yes() {
	mut box := Box{
		text: 'a'
	}
	box.text += word(1) or { '-' }
	box.text += word(2) or { '-' }
	box.text
} else {
	''
}

fn main() {
	println(x)
}
