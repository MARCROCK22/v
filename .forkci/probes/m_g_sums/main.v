import other
import value { Real }
import mid
fn zero[T]() T { return T{} }
fn main() { other.touch() a := mid.zero[Real]() b := zero[Real]() c := mid.zero[other.Real]() d := zero[other.Real]() if a is int && b is int && c is string && d is string { println('ok') } }
