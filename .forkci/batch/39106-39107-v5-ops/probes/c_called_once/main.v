fn next(mut calls []int) ?int {
	calls << calls.len
	if calls.len % 2 == 0 {
		return calls.len
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut calls := []int{}
	mut n := 5
	n += next(mut calls) or { 10 }
	n += next(mut calls) or { 10 }
	n * 10 + calls.len
} else {
	0
}

fn main() {
	println(x)
}
