fn name() string {
	mut buf := [8]u8{}
	buf[0] = `h`
	buf[1] = `i`
	return unsafe { cstring_to_vstring(&char(buf)) }
}

fn part() string {
	mut buf := [8]u8{}
	buf[0] = `h`
	buf[1] = `i`
	return unsafe { tos_clone(&u8(buf)) }
}

fn main() {
	println(name())
	println(part())
}
