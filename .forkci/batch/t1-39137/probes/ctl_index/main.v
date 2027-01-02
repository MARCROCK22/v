const table = make_table()

fn make_table() [256]u8 {
	mut t := [256]u8{}
	for i in 0 .. 256 {
		t[i] = u8(255 - i)
	}
	return t
}

fn main() {
	mut sum := 0
	for c in 'hello'.bytes() {
		sum += table[c]
	}
	println(sum)
	println(unsafe { table[1] })
	println(table.len)
	println(sizeof(table))
	println(table[int(table[0])])
}
