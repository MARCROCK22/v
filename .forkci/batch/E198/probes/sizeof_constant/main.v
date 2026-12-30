const row = [sizeof(u32)]int{init: 7}

const counted = [sizeof(u32)]int{init: index + 1}

fn main() {
	println(row[3])
	println(counted[3])
}
