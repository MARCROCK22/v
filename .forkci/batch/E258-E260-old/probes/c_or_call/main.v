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

fn inc(n int) int {
	return n + 1
}



const x = if yes() { inc(opt(0) or { 7 }) } else { 0 }

fn main() {
	println(x)
}
