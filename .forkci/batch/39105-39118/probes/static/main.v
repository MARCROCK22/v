const n = u8(200)
const sum = n + n

fn main() {
	unsafe {
		mut static x := u64(sum) + 1
		println(x)
	}
}
