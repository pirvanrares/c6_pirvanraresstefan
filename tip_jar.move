module tip_jar::tip_jar;

public struct TipJar has key{
    id: UID,
    balance : u64,
    no_of_tips : u64,
    owner: address,
    }

fun init(ctx: &mut TxContext){
    let tip_jar = TipJar {
        id: object::new(ctx),
        balance: 0,
        no_of_tips: 0,
        owner: tx_context::sender(ctx),
    };

    sui::transfer::share_object(tip_jar);
}

public fun tip(tip_jar: &mut TipJar, payment: Coin<SUI>) {
    let amount: u64 = payment.ballance().value();
    tip_jar.balance = tip_jar.balance + amount;
    tip_jar.no_of_tips = tip_jar.no_of_tips + 1;

    sui::transfer::public_transfer(obj: payment, recipient: tip_jar.owner)
}