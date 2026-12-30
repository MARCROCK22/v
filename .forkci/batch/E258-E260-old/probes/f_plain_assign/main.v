fn yes() bool {
	return true
}

fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn word(n int) ?string {
	if n % 2 == 0 {
		return 'w${n}'
	}
	return none
}

fn main() {
	x := if yes() {
		mut n := 0
		for i in 0 .. 4 {
			n = n + (half(i) or { 10 })
		}
		n
	} else {
		0
	}
	println(x)
}
