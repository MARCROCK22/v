const n = u8(200)
const sum = n + n

struct Box {
mut:
	data [sum]int
}

const size = int(sum)

fn main() {
	mut box := Box{}
	for i in 0 .. size {
		box.data[i] = 1
	}
	mut total := 0
	for v in box.data {
		total += v
	}
	println(total)
}
