struct S { n int }
fn (s S) show() string { return 'method' }
fn show(x int) string { return 'plain ${x}' }
fn main() { $for m in S.methods { println(S{}.$m()) } println(show(3)) }
