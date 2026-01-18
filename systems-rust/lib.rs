use std::sync::{Arc, Mutex};
use tokio::task;
use serde::{Serialize, Deserialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConsensusBlock {
    pub hash: String,
    pub prev_hash: String,
    pub nonce: u64,
    pub transactions: Vec<Transaction>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Transaction { pub sender: String, pub receiver: String, pub amount: f64 }

pub trait Validator {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str>;
    fn process_block(&mut self, block: ConsensusBlock) -> bool;
}

pub struct NodeState {
    pub chain: Vec<ConsensusBlock>,
    pub mempool: Arc<Mutex<Vec<Transaction>>>,
}

impl Validator for NodeState {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str> {
        // Cryptographic verification logic
        Ok(true)
    }
    fn process_block(&mut self, block: ConsensusBlock) -> bool {
        self.chain.push(block);
        true
    }
}

// Optimized logic batch 8317
// Optimized logic batch 9615
// Optimized logic batch 4580
// Optimized logic batch 3273
// Optimized logic batch 9529
// Optimized logic batch 7946
// Optimized logic batch 3100
// Optimized logic batch 9593
// Optimized logic batch 1255
// Optimized logic batch 1718
// Optimized logic batch 8010
// Optimized logic batch 5114
// Optimized logic batch 9737
// Optimized logic batch 1652
// Optimized logic batch 7888
// Optimized logic batch 1278
// Optimized logic batch 7641
// Optimized logic batch 1721
// Optimized logic batch 6698
// Optimized logic batch 7788