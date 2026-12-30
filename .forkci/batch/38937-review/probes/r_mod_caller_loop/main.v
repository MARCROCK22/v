import m

fn other() !string {
	return error('mine')
}

fn nine() ?int {
	return 9
}

fn no() bool {
	return false
}

fn main() {
	mut i := 0
	for i < m.Box{}.g + 2 {
		i++
	}
	println(i)
}
