const list = [1, 2]

fn yes() bool {
	return true
}

fn main() {
	x := if yes() {
		mut n := 0
		for i in 0 .. 4 {
			n += list[i] or { 5 }
		}
		n
	} else {
		0
	}
	println(x)
}
