struct Own {
	name int = 5
}

fn main() {
	if Own{}.name + 1 == 6 {
		println('yes')
	}
}
