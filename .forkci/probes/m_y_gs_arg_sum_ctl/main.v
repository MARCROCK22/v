import gm
type Real = bool | string
fn main() { a := gm.Gc[Real]{} if a.b.t is bool { println('ok') } }
