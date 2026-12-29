import os
fn show[T](v T) { println(v) }
struct Command {}
fn (c Command) run() { show(1) }
fn (c Command) str() string { return 'c' }
fn main() { println(Command{}) println(os.args.len) }
