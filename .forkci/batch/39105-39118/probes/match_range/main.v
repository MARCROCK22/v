const n = u8(200)
const sum = n + n

fn main() {
	x := 144
	println(match x {
		0...100 { 'low' }
		int(sum) { 'sum' }
		else { 'other' }
	})
}
