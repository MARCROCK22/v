fn word(n int) ?string {
	if n % 2 == 0 {
		return 'w${n}'
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut list := ['a', 'b']
	list[1] += word(1) or { '-' }
	list[1] += word(2) or { '-' }
	list[1]
} else {
	''
}

fn main() {
	println(x)
}
