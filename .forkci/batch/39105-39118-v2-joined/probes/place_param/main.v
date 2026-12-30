const n = u8(200)
const sum = n + n

fn size(data [sum]int) int {
	return data.len
}

fn make() [sum]int {
	mut r := [sum]int{}
	r[143] = 7
	return r
}

fn main() {
	r := make()
	println(size(r))
	println(r[143])
	println(size([sum]int{}))
}
