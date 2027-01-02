fn main() {
	println(opt(1) == opt(1))
	println(opt(1) == opt(0))
	println(opt(0) != opt(0))
	println(txt(0) == txt(0))
	println(txt(1) == txt(1))
	println(txt(1) == txt(2))
	a := txt(1)
	println(a == txt(1))
	println(rec(1) == rec(1))
	println(rec(1) != rec(2))
	println(arr(1) == arr(1))
	println(arr(1) == arr(0))
	if a != txt(2) && opt(0) == opt(0) {
		println('ok')
	}
}

struct R {
	n int
	s string
}

fn rec(n int) ?R {
	return R{n, 'x${n}'}
}

fn arr(n int) ?[]int {
	if n == 0 {
		return none
	}
	return [n]
}

fn opt(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn txt(n int) ?string {
	if n == 0 {
		return none
	}
	return 'a${n}'
}
