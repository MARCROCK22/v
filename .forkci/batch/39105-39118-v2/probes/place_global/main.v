const n = u8(200)
const sum = n + n

__global data [sum]u8

fn main() {
	data[143] = 5
	println(data.len)
	println(data[143])
}
