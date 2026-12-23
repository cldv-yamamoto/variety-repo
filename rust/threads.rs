use std::sync::{mpsc, Arc, Mutex};
use std::thread;

fn main() {
    let counter = Arc::new(Mutex::new(0));
    let (tx, rx) = mpsc::channel();

    let handles: Vec<_> = (0..4)
        .map(|i| {
            let counter = Arc::clone(&counter);
            let tx = tx.clone();
            thread::spawn(move || {
                *counter.lock().unwrap() += i;
                tx.send(format!("thread {i} done")).unwrap();
            })
        })
        .collect();
    drop(tx);

    for h in handles { h.join().unwrap(); }
    for msg in rx { println!("{msg}"); }
    println!("total = {}", *counter.lock().unwrap());
}
