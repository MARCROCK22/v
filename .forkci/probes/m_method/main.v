import other
import value { Value }

struct A {}
fn (a A) f() Value { return Value{} }
fn main() { other.touch() println(A{}.f().n) }
