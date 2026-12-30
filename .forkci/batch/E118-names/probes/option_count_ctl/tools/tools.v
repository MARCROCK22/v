module tools

pub const zz_act = work

pub fn work(v ?int) int {
	return v or { 9 }
}

pub fn run() {
	println(zz_act(1))
	println(zz_act(none))
}
