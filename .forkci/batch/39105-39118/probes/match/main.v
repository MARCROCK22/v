const n = u8(200)
const sum = n + n

fn main() {
	println(match u8(144) {
		sum { 'same' }
		else { 'other' }
	})
	println(match 144 {
		int(sum) { 'same' }
		else { 'other' }
	})
}
