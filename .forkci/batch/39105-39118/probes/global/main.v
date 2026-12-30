const n = u8(200)

__global total = u64(n + n) + 1

fn main() {
	println(total)
}
