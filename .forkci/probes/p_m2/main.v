module main
import lib { Ref, Two }
type Tag = string
fn all[T](x T) string { mut w := lib.mk(x) return w.g(Tag('t')) + '\n' + w.g(Ref(1)) + '\n' + w.g(x) + '\n' + Two[T, Tag]{x, Tag('k')}.with(Ref(2)).f(Tag('z')) }
fn main() { println(all(1)) println(all(Ref(2))) println(all(Tag('g'))) println(all('s')) }
