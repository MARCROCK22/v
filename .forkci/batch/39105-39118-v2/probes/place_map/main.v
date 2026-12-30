const n = u8(200)
const sum = n + n

fn main() {
	mut m := map[string][sum]u8{}
	m['a'] = [sum]u8{}
	println(m['a'].len)
}
