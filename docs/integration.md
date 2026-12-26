# From a reveal to an owned pet

**Design checklist for a future game.** HatchLab previews a chosen catalog entry. It has no persistent inventory, item grants or pen ownership. The checks below require a separate implementation and multiplayer tests.

## One egg, one result

- [ ] Give each earned egg a unique, permanent ID on the server. A hatch request identifies the egg. The server identifies the player from the connection, checks the request format and rate, and verifies ownership, readiness and available inventory space. If hatching requires a station, validate proximity there too. [Roblox client and server guidance](https://create.roblox.com/docs/scripting/security/client-server-boundary).
- [ ] Use one authoritative writer for the player profile. Block hatches while loading, after load errors or when another server owns the session. Account for stale locks after a crash. [Roblox player data and session locking](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing).
- [ ] Choose the species on the server. In one profile update, consume the egg, add the uniquely identified pet and record the egg-to-pet result. Recheck ownership and capacity against the latest data. On a duplicate request, return the recorded outcome without adding a pet. After pruning old results, reject an absent egg and never recycle its ID. [Grouping related data](https://create.roblox.com/docs/cloud-services/data-stores/best-practices).
- [ ] Keep the proposed result stable across retries. An update callback may run multiple times, so keep the roll, messages and visual effects outside the callback. Show the confirmed result only after the save succeeds. If a write times out, show a pending state and verify the saved outcome with an uncached read before deciding whether to retry. [Update behavior](https://create.roblox.com/docs/reference/engine/classes/GlobalDataStore#UpdateAsync) and [uncertain writes](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits).
- [ ] Map a stable species ID to a local catalog index for the reveal. Keep the saved pet ID distinct from the species ID so two rabbits can coexist. To place a pet, have the server verify both owners and the slot, then reference the same pet ID. A full pen leaves the animal in inventory.

## Failure drills

Use an [isolated test experience](https://create.roblox.com/docs/cloud-services/data-stores) for persistence checks. Compare saved IDs and counts before and after each drill.

| Trigger | Expected outcome |
| --- | --- |
| Double-tap Hatch, then resend the same egg ID after reconnecting | One egg consumed and one new pet. The retry cannot reroll it. |
| Close the reveal immediately after a successful save | Rejoining shows the saved pet even if the player never saw the name. |
| Simulate a lost save response | The player sees a pending state until the outcome is known. No automatic second grant. |
| Attempt two eggs with one free inventory slot | One succeeds. The other egg stays available. |
| Request another player's pen slot or place the same pet twice | No unauthorized placement, duplicate model or additional income source. |
