# ProKinetic Blocks

Drop-in SwiftUI interactions with the motion already tuned. Each block is a single Swift file with no dependencies: copy it into your target and it works. Every spring, delay and threshold is a field you can change, either in code or live with the dials in [ProKinetic](https://prokinetic.app) Tuner.

## Blocks

See them in motion, in 4K, at [prokinetic.app/blocks](https://prokinetic.app/blocks).

| | Block | |
| --- | --- | --- |
| <a href="stats-scroll"><img src="stats-scroll/media/stats-scroll-light.jpg" width="120" alt="Stats Scroll"></a> | **[Stats Scroll](stats-scroll)**<br>Full-height stats cards with 12 interactive charts. They page on springs, and a floating glass window of thumbnails lets you scrub through them. | iOS 17+<br>macOS 14+ |

## How a block works

- **One file.** `StatsScroll.swift` holds the component, its model, sample data and an Xcode preview. It needs only SwiftUI.
- **Your content, its motion.** Content goes in through the initializer, actions come out through closures, and colours come from tints, so it takes on your app's look.
- **Tuned defaults.** The block's `Tuning` struct holds every value the motion uses. Its defaults are the values tuned in ProKinetic Tuner, and you can pass any of them to change it.
- **Springs only, and accessible.** Every gesture has a VoiceOver action, Reduce Motion gets a calmer version, and haptics fire when something lands.

## Tune a block in ProKinetic

[ProKinetic](https://prokinetic.app) Tuner is a live editor for SwiftUI motion on the Mac. A block opens on its canvas with a dial for every `Tuning` field, so you drag and watch it respond. Copy Swift then writes your values back in as the defaults. In ProKinetic 0.10 or later, View ▸ Library (⇧⌘L) opens any block in Tuner.

```bash
curl -fsSL https://prokinetic.app/install.sh | bash
```

## Licence

[MIT](LICENSE). Use the blocks in anything, commercial apps included.
