module calc

pub const act = work

pub fn work(mut m map[string]int, k string) {
	size := m.len
	m[k] = size
}

pub fn run() {
	act2 := act
	mut m := map[string]int{}
	act2(mut m, 'a')
	act2(mut m, 'b')
	println(m)
}
