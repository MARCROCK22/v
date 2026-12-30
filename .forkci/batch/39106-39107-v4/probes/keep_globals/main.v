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

fn yes() bool {
	return true
}

__global (
	a = if v := opt(4) { v } else { 0 }
	b = unsafe { if v := opt(0) { v } else { 6 } }
	c = if yes() { 1 } else { 2 }
	d = [3, 1].sorted()
)

fn main() {
	println('${a} ${b} ${c} ${d}')
}
