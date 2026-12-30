const b200 = u8(200)
const sum = b200 + b200
const back = u64(sum) + 1

enum Level {
	e_sum = sum
	e_back = back
}

fn main() {
	println("${int(Level.e_sum)} ${int(Level.e_sum) == int(sum)}")
	println("${int(Level.e_back)} ${int(Level.e_back) == int(back)}")
}
