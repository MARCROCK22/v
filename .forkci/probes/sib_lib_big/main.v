import math.big
fn main() { a := big.integer_from_int(-7) $for m in big.Integer.methods { $if m.name == 'abs' || m.name == 'neg' || m.name == 'bit_len' { println(a.$m()) } } }
