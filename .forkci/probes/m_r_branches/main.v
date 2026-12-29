import other
import value { Real }
fn arg(r Real) bool { return r is int }
fn ret() Real { return Real{} }
fn opt() ?Real { return Real{} }
fn res() !Real { return Real{} }
fn two() (int, Real) { return 1, Real{} }
fn non() ?Real { return none }
fn va(r ...Real) bool { return r[0] is int }
struct Mt { mut: o ?Real a []Real }
fn main() { other.touch()
 k := other.touch().len
 a := if k > 0 { Real{} } else { Real('x') }
 b := match k { 0 { Real('x') } else { Real{} } }
 mut c := Real('x')
 c = Real{}
 if a is int && b is int && c is int { println('ok') } }
