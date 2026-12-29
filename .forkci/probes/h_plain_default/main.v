fn helper() string {
	return 'helper'
}

struct Hold {
	cb fn () string = fn () string {
		return helper()
	}
}

fn main() {
	println(Hold{}.cb())
}
