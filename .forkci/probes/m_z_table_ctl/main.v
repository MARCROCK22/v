import value
fn main() { mut t := value.Table{} t['a'] = 1 mut n := value.Nums{} n << 1 println('${t} ${n.len}') }
