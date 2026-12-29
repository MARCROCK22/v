struct Box[T] { v T }
fn (b Box[T]) get() T { return b.v }
struct Command {}
fn (c Command) run() { b := Box[int]{ v: 9 } println(b.get()) }
fn main() { $for method in Command.methods { Command{}.$method() } }
