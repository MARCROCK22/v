@[has_globals]
module main
__global value = 7
struct S { value int }
fn (s S) get() int { return s.value + value }
fn pick[T](x T) T { return x }
fn main() {
	$for m in S.methods { println(S{1}.$m()) }
}
