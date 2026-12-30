fn name(b u8) string {
	return match b {
		u8(255) { 'full' }
		~u8(0) { 'complement' }
		else { 'other' }
	}
}

fn main() {
	println(name(255))
}
