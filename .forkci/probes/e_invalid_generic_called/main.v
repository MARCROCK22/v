struct S {}
fn only_int[T](x T) T { $if T !is int { $compile_error('only int') } return x }
fn (s S) bad() string { return only_int('x') }
fn main() { $for m in S.methods { println(S{}.$m()) } }
