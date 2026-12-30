fn main() {
	x := 's'
	ff := fn (x string) []string {
		return [x, x]
	}
	tt := spawn ff(x)
	rr := tt.wait()
	println(rr)
}
