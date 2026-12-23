#[derive(Debug)]
enum Command {
    Move { x: i32, y: i32 },
    Say(String),
    Quit,
}

fn run(cmd: Command) -> String {
    match cmd {
        Command::Move { x, y } if x == 0 && y == 0 => "その場にとどまる".to_string(),
        Command::Move { x, y } => format!("({x}, {y}) へ移動"),
        Command::Say(msg) => format!("「{msg}」"),
        Command::Quit => "終了".to_string(),
    }
}

fn main() {
    for c in [Command::Move { x: 1, y: 2 }, Command::Move { x: 0, y: 0 }, Command::Say("やあ".into()), Command::Quit] {
        println!("{}", run(c));
    }
}
