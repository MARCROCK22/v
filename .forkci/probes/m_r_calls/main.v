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
 a := opt() or { return }
 b := res() or { return }
 _, c := two()
 d := non() or { Real{} }
 r := ret()
 if arg(Real{}) && r is int && a is int && b is int && c is int && d is int && va(Real{}) { println('ok') } }
