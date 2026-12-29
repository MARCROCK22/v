struct S { n int }
fn (s S) hello() string { return undefined_thing }
fn main() { $for m in S.methods { println(S{}.$m()) } }
