const n = u8(200)
const sum = n + n
const size = int(sum)

fn main() {
	x := 144
	println(match x {
		size { 'same' }
		else { 'other' }
	})
	println(match x {
		0...size { 'in' }
		else { 'out' }
	})
	println(x in [size])
}
