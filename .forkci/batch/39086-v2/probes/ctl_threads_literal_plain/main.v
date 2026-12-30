fn main() {
	x := 's'
	f := fn (x string) []string {
		return [x, x]
	}
	more := [spawn f(x), spawn f(x)]
	println(more.wait())
}
