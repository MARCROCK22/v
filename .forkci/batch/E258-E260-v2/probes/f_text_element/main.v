fn word(n int) ?string {
	if n % 2 == 0 {
		return 'w${n}'
	}
	return none
}

fn value() string {
	mut list := ['a', 'b']
	list[1] += word(1) or { '-' }
	list[1] += word(2) or { '-' }
	return list[1]
}

fn main() {
	println(value())
}
