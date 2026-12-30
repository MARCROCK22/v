fn yes() bool {
	return true
}

fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no')
}

fn opt_s(s string) ?string {
	if s == '' {
		return none
	}
	return s
}

struct Pair {
	a int
	b string
}

fn opt_p(ok bool) ?Pair {
	if ok {
		return Pair{1, 'one'}
	}
	return none
}

fn opt_l(ok bool) ?[]int {
	if ok {
		return [1, 2]
	}
	return none
}

type Value = int | string

fn opt_v(ok bool) ?Value {
	if ok {
		return Value('t')
	}
	return none
}



const x = if yes() { opt_v(false) or { Value(5) } } else { Value('') }

fn main() {
	println(x is int)
}
