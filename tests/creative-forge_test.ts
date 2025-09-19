import { Clarinet, Tx, Chain, Account, types } from 'https://deno.land/x/clarinet@v1.5.0/index.ts';
import { assertEquals } from 'https://deno.land/std@0.170.0/testing/asserts.ts';

Clarinet.test({
    name: "Ensure challenge creation works correctly",
    async fn(chain: Chain, accounts: Map<string, Account>) {
        const deployer = accounts.get('deployer')!;
        const challengeTitle = "Epic Fantasy Writing Challenge";
        const challengeDescription = "Write the most captivating fantasy story!";
        const genre = "Fantasy";
        const duration = 86400; // 24 hours
        const votingDuration = 43200; // 12 hours
        const submissionFee = 100000; // 0.1 STX
        const stake = 1000000; // 1 STX

        const block = chain.mineBlock([
            Tx.contractCall('creative-forge', 'create-challenge', [
                types.ascii(challengeTitle),
                types.utf8(challengeDescription),
                types.ascii(genre),
                types.uint(duration),
                types.uint(votingDuration),
                types.uint(submissionFee),
                types.uint(stake)
            ], deployer.address)
        ]);

        // Initial basic assertions
        assertEquals(block.receipts.length, 1);
        block.receipts[0].result.expectOk();
    }
});