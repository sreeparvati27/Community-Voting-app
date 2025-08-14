module MyModule::CommunityVoting {

    use aptos_framework::signer;
    use std::string::String;

    /// Stores voting topic and counts
    struct VoteData has key, store {
        topic: String,
        yes_votes: u64,
        no_votes: u64,    
    }

    /// Create a new voting session
    public fun create_vote(creator: &signer, topic: String) {
        move_to(creator, VoteData { topic, yes_votes: 0, no_votes: 0 });
    }

    /// Cast a vote (true = yes, false = no)
    public fun cast_vote(voter: &signer, owner: address, choice: bool) acquires VoteData {
        let data = borrow_global_mut<VoteData>(owner);
        if (choice) {
            data.yes_votes = data.yes_votes + 1;
        } else {
            data.no_votes = data.no_votes + 1;
        }
    }
}
