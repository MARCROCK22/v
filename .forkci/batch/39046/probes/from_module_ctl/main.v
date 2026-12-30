import user

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(user.get())
	println(own_inc(1))
}
