fn C.no_such_function() int
fn bad() int { return C.no_such_function() }
struct Hold {
	n int = bad()
}
fn (h Hold) get() int { return h.n }
fn main() {
	println(Hold{n: 2}.get())
}
