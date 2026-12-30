const n = u8(200)
const sum = n + n

fn main() {
	a := [sum]u8{} // the array
	_ = a[143] // allowed: 143
	_ = a[144] // literal 144
	_ = a[n] // constant 200
	_ = a[0..144] // allowed: range to 144
	_ = a[0..200] // range to 200
}
