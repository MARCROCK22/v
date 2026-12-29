module main
import lib { Ref, Two }
type Tag = string
struct Emb[T] { Two[T, Tag] }
fn all[T](x T) string { mut w := lib.mk(x) return w.g(Tag('t')) + '\n' + w.g(Ref(1)) + '\n' + w.g(x) + '\n' + Two[T, Tag]{x, Tag('k')}.with(Ref(2)).f(Tag('z')) }
fn main() { println(all(1.5)) println(all(Tag('g'))) mut w := lib.mk(Tag('u')) println(w.g(Ref(3))) println(w.inner.f(Ref(4))) e := Emb[f64]{ Two: Two[f64, Tag]{1.5, 'q'} } println(e.f(Ref(6))) println(e.f(7)) }
