module lib
pub type Ref = int
pub struct Two[A, B] { pub mut: a A b B }
pub struct Wrap[A] { pub mut: inner Two[A, Ref] }
pub fn (t Two[A, B]) f[C](c C) string { return '${A.name},${B.name},${C.name}:${t.a}:${t.b}:${c}' }
pub fn (t Two[A, B]) sw() Two[B, A] { return Two[B, A]{t.b, t.a} }
pub fn (t Two[A, B]) with[C](c C) Two[A, C] { return Two[A, C]{t.a, c} }
pub fn (mut w Wrap[A]) g[C](c C) string { return w.inner.f(c) + '|' + w.inner.sw().f(c) + '|' + w.inner.with(c).f(Ref(8)) + '|' + w.inner.with(Ref(9)).f(c) }
pub fn mk[A](a A) Wrap[A] { return Wrap[A]{Two[A, Ref]{a, Ref(5)}} }
