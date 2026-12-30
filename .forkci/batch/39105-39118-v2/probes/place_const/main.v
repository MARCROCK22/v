const n = u8(200)
const sum = n + n

const data = [sum]u8{init: 3}

fn main() {
	println(data.len)
	println(data[143])
}
