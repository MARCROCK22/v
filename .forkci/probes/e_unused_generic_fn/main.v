fn broken[T](x T) string { return x.nothing() }
struct S { a int }
fn main() { $for f in S.fields { println(f.name) } }
