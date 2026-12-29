type Id = int
type Name = string
struct Two[A, B] { a A b B }
fn (t Two[A, B]) m0() string { return '${A.name},${B.name}' }
fn (t Two[A, B]) m1[U](u U) string { return '${A.name},${B.name},${U.name}:${u}' }
fn (t Two[A, B]) m2[U, W](u U, w W) string { return '${A.name},${B.name},${U.name},${W.name}:${u}:${w}' }
fn (t Two[B, A]) sw[U](u U) string { return '${A.name},${B.name},${U.name}:${u}' }
fn (t &Two[A, B]) p1[U](u U) string { return '${A.name},${B.name},${U.name}:${u}' }
fn (mut t Two[A, B]) q1[U](u U, b B) string { t.b = b return '${A.name},${B.name},${U.name}:${u}:${t.b}' }
fn main() { mut t := Two[string, f64]{'a', 1.5}
 println(t.m0()) println(t.m1(Id(1))) println(t.m2(Id(1), Name('n'))) println(t.m2(true, Id(1))) println(t.sw(Id(1))) println(t.p1(Id(1))) println(t.q1(Id(1), 2.5))
 mut s := Two[Id, Name]{1, 'n'}
 println(s.m0()) println(s.m1(1)) println(s.m1(Id(1))) println(s.m1(Name('z'))) println(s.m2('s', Id(1))) println(s.sw(true)) println(s.p1('p')) println(s.q1(1.5, 'nn'))
 r := &Two[Id, string]{3, 's'}
 println(r.m1(true)) println(r.p1(Id(2))) println(r.m2(Id(1), 2)) }
