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
 a := {'k': Real{}}
 b := a['k'] or { return }
 mut l := []Real{}
 l << Real{}
 c := l[0]
 f := [Real{}, Real('x')]!
 g := f[0]
 mut m := Mt{ o: Real{}, a: [Real{}] }
 m.o = Real{}
 h := m.o or { return }
 i := m.a[0]
 j := []Real{len: 2, init: Real{}}
 n := j[1]
 if b is int && c is int && g is int && h is int && i is int && n is int { println('ok') } }
