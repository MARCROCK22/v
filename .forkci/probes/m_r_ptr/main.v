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
 a := &Real{}
 c := fn () Real { return Real{} }
 d := c()
 if *a is int && d is int { println('ok') } }
