module my_nft::my_nft;

use std::string;
use sui::event;
use sui::object::{Self, UID};
use sui::transfer;
use sui::tx_context::{Self, TxContext};
use sui::url::{Self, Url};

public struct TestnetSoulboundNFT has key {
    id: UID,
    name: string::String,
    description: string::String,
    url: Url,
    creator: address,
}

/// Event emitted when a new NFT is minted
public struct NFTMinted has copy, drop {
    object_id: ID,
    creator: address,
    name: string::String,
}

/// Mint a new soulbound NFT
public fun mint_to_sender(
    name: vector<u8>,
    description: vector<u8>,
    url: vector<u8>,
    ctx: &mut TxContext,
) {
    let sender = tx_context::sender(ctx);
    let nft = TestnetSoulboundNFT {
        id: object::new(ctx),
        name: string::utf8(name),
        description: string::utf8(description),
        url: url::new_unsafe_from_bytes(url),
        creator: sender,
    };

    event::emit(NFTMinted {
        object_id: object::id(&nft),
        creator: sender,
        name: nft.name,
    });

    transfer::transfer(nft, sender);
}

/// Get NFT name
public fun name(nft: &TestnetSoulboundNFT): &string::String {
    &nft.name
}

/// Get NFT description
public fun description(nft: &TestnetSoulboundNFT): &string::String {
    &nft.description
}

/// Get NFT URL
public fun url(nft: &TestnetSoulboundNFT): &Url {
    &nft.url
}

/// Get NFT creator
public fun creator(nft: &TestnetSoulboundNFT): address {
    nft.creator
}
