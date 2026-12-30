module calc

pub const act = work

pub fn work(mut m map[string]int, k string) {
	size := m.len
	m[k] = size
}

pub fn run() {
	mut m := map[string]int{}
	act(mut m, 'a')
	act(mut m, 'b')
	println(m)
}
