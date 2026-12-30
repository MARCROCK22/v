fn same[T](value T) T {
	return value
}
struct Hold {
	cb fn () string = fn () string {
		return same('closure')
	}
}

fn main() {
	holds := map[string]Hold{}
	hold := holds['a']
	println(hold.cb())
}
