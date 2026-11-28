# Stats Scroll

Full-height stats cards with 12 interactive charts. They page on springs, and a floating glass window of thumbnails lets you scrub through them.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="media/stats-scroll-dark.jpg">
  <img alt="Stats Scroll: a full-height stats card with a floating glass preview window of card thumbnails" src="media/stats-scroll-light.jpg" width="320">
</picture>

**iOS 17+ · macOS 14+ · SwiftUI only · one file** (build with Xcode 26 or later)

▶ **Watch it in 4K, light and dark:** [prokinetic.app/blocks/stats-scroll](https://prokinetic.app/blocks/stats-scroll)

## What it does

- **Pages on springs.** The leaving card tips back, shrinks, blurs and flies out at the edge while the next one arrives from the other side. The card under your finger follows it, and a fling lands where UIScrollView's deceleration says it would.
- **Scrubs through a glass window.** While the cards move, the slim scroll bar grows into a floating window of card thumbnails, with the current card magnified under a silver rim. It folds back into the bar once the cards settle. It uses Liquid Glass on iOS 26 and macOS 26, and a material before that.
- **12 charts:** bars, line with a range band, sleep stages, gauge, donut, heat map, horizontal bars, lollipop, trend, ranges, waffle and bullet. Each one answers a tap and a touch-and-hold scrub, and the headline follows the selection.
- **Pages vertically or horizontally**, in light and dark, with haptics as pages land and at the edges.
- **Accessible:** VoiceOver scrolls the pages and adjusts every chart. With Reduce Motion on, cards fade instead of flying, the window fades instead of growing, and the lens and the charts' entrance animations are off.

## Use it

Copy [`StatsScroll.swift`](StatsScroll.swift) into your app target. It has no dependencies.

```swift
struct ActivityView: View {
    var body: some View {
        StatsScroll(cards: StatCard.samples)   // twelve sample cards, one per chart type
    }
}
```

Bring your own cards. Each one takes a tint, and every colour role is derived from it, so any mix of tints looks consistent:

```swift
StatCard(id: "steps", title: "Steps", symbol: "figure.walk", tint: .orange, context: "This week",
         value: "48,210", unit: "steps",
         change: .init(tone: .good, direction: .up, text: "12%", note: "vs last week"),
         chart: .bars(.init(values: steps, labels: ["M", "T", "W", "T", "F", "S", "S"], names: week,
                            maxValue: 12000, goal: 8000, goalLabel: "Goal 8,000", unit: "steps")),
         footer: [.init(label: "Daily avg", value: "6,887"), .init(label: "Best day", value: "Thursday")])
```

`StatCard.samples` builds one card for each chart type, so use it as the reference for every chart's data. Other options:

```swift
StatsScroll(cards: cards,
            axis: .horizontal,           // page sideways
            brand: .indigo,              // the scroll bar's position mark
            initialPage: 2,
            onPageChange: { page in … })
```

## Tune it

### In ProKinetic Tuner

This motion was tuned in [ProKinetic](https://prokinetic.app) Tuner, a live editor for SwiftUI motion on the Mac. In Tuner the block opens on a canvas with a dial for every value below, 60 in all. Drag a dial and the cards respond as you drag. When it feels right, **Copy Swift** writes your values into `Tuning` as the new defaults, so the file you paste is the file you tuned.

In ProKinetic 0.10 or later, open it from the Library (View ▸ Library, ⇧⌘L), or with Open in ProKinetic on [its page](https://prokinetic.app/blocks/stats-scroll). [Install or update ProKinetic](https://prokinetic.app/install)

### In code

Every dial is a field on `StatsScroll.Tuning`. Pass the ones you want to change, and the rest keep their tuned values:

```swift
StatsScroll(cards: cards, tuning: .init(pageResponse: 0.5, pageDamping: 0.9, haptics: false))
```

Response is the spring's period in seconds (lower is quicker). Damping runs from 0 to 1: lower overshoots and wobbles, and 1 settles without overshoot.

### All 60 values

<details><summary><b>Paging</b> · 11</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `pageResponse` | 0.42 s | 0.2 – 1 s | **Page · response**. The spring every card settles on, after a page drag or a fling. |
| `pageDamping` | 0.751 | 0.5 – 1 | **Page · damping** |
| `pageDecay` | 0.998 | 0.99 – 0.9995 | **Page · fling deceleration**. Momentum decay per ms; projects where a fling would rest (UIScrollView's formula). |
| `rubberBand` | 0.55 | 0.2 – 1 | **Page · edge rubber band**. Resistance past the first and last card. |
| `tiltAngle` | 6 ° | -45 – 45 ° | **Flight · 3D tilt**. How far a card tips away at an edge: the leaving card as it flies out, the incoming card as it arrives. Negative tips toward you. |
| `tiltPerspective` | 0.6 | 0 – 1.5 | **Flight · perspective**. 0 is flat; higher is a closer, stronger 3D. |
| `flyDistance` | 1× | 0.2 – 1.2× | **Flight · travel**. How far a card travels between its place and the edge, in card lengths. The finger drags this far for one card, so the card under it follows. |
| `leaveScale` | 0.9× | 0.6 – 1× | **Flight · scale at the edge**. The leaving card shrinks to this; the incoming card starts from it. |
| `flyBlur` | 8 pt | 0 – 30 pt | **Flight · blur at the edge**. The leaving card blurs to this; the incoming card sharpens from it. |
| `fadeCurve` | 1.2 | 0.5 – 4 | **Flight · fade curve**. Opacity falls as (1 − distance from place)^curve: higher fades the leaving card sooner and the incoming one later. |
| `markResponse` | 0.3 s | 0.1 – 0.8 s | **Scroll bar · mark glide response**. The minimised scroll bar's position mark glides after the page on this critically damped spring. |

</details>

<details><summary><b>Preview growth and fold</b> · 13</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `liftResponse` | 0.24 s | 0.1 – 0.8 s | **Growth · lift response**. The scroll bar thickens and steps in from the edge. |
| `liftDamping` | 0.86 | 0.4 – 1 | **Growth · lift damping** |
| `stretchResponse` | 0.42 s | 0.15 – 1 s | **Growth · stretch response**. The bar stretches into the window, evenly from its centre, with a slight overshoot. |
| `stretchDamping` | 0.72 | 0.4 – 1 | **Growth · stretch damping** |
| `growSpeed` | 40 pt/s | 0 – 400 pt/s | **Growth · scroll speed that opens it**. The window grows out of the scroll bar once the cards move faster than this. |
| `stretchDelay` | 0.06 s | 0 – 0.3 s | **Growth · stretch delay**. Lift starts at 0 ms; the rim follows 40 ms after the stretch and the unfold 80 ms after. |
| `rimInResponse` | 0.3 s | 0.1 – 0.8 s | **Growth · rim response**. The current card swells into the rim (0.9 → 1.35×); the neighbours unfold on the same spring. |
| `rimInDamping` | 0.8 | 0.4 – 1 | **Growth · rim damping** |
| `unfoldStagger` | 0.028 s | 0 – 0.08 s | **Growth · unfold stagger**. Per neighbour, nearest first. |
| `foldResponse` | 0.32 s | 0.1 – 0.8 s | **Fold · response** |
| `foldDamping` | 0.9 | 0.5 – 1 | **Fold · damping** |
| `foldDelay` | 1.2 s | 0.3 – 4 s | **Fold · delay after settling** |
| `foldStagger` | 0.0595 s | 0 – 0.06 s | **Fold · stagger**. Per neighbour, furthest first. |

</details>

<details><summary><b>Preview window</b> · 12</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `rimScale` | 1.35× | 1 – 1.7× | **Rim · magnification** |
| `rimStretch` | 0.06 | 0 – 0.15 | **Rim · stretch at speed**. Along the scroll axis, at 3,000 pt/s. |
| `rimStretchResponse` | 0.2 s | 0.08 – 0.6 s | **Rim · stretch response** |
| `pulseScale` | 1.05× | 1 – 1.15× | **Snap · rim pulse** |
| `pulseResponse` | 0.25 s | 0.1 – 0.6 s | **Snap · pulse response** |
| `pulseDamping` | 0.6 | 0.3 – 1 | **Snap · pulse damping** |
| `scrubResponse` | 0.28 s | 0.1 – 0.8 s | **Scrub · cards follow response**. While the list is scrubbed, the cards follow it on this spring. |
| `scrubDamping` | 0.9 | 0.5 – 1 | **Scrub · cards follow damping** |
| `listDecay` | 0.998 | 0.99 – 0.9995 | **Scrub · fling deceleration** |
| `edgeResponse` | 0.4 s | 0.15 – 0.9 s | **Edges · return response** |
| `fadeRate` | 0.66 | 0.3 – 0.95 | **Fade · opacity per card**. Each step away from the rim keeps this share of the opacity. |
| `mirrorList` | on | on / off | **List · upcoming cards after the rim**. Off: upcoming cards sit above the rim, or right of it when horizontal (the way the scroll bar runs). On swaps both. |

</details>

<details><summary><b>Haptics</b> · 3</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `haptics` | on | on / off | **Haptics** |
| `landIntensity` | 0.5 | 0 – 1 | **Haptics · settle and growth peak**. The soft impact as a card lands under the rim and at the peak of the growth. |
| `edgeIntensity` | 0.7 | 0 – 1 | **Haptics · edge bump** |

</details>

<details><summary><b>Card arrival</b> · 10</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `numberResponse` | 0.5 s | 0.2 – 1.2 s | **Arrival · headline response** |
| `marksResponse` | 0.45 s | 0.15 – 1 s | **Arrival · marks response**. Bars rise, cells cascade, segments light, dots pop. |
| `marksDamping` | 0.7 | 0.4 – 1 | **Arrival · marks damping** |
| `sweepResponse` | 0.6 s | 0.2 – 1.2 s | **Arrival · sweeps response**. Lines draw on and slices sweep. |
| `sweepDamping` | 0.8 | 0.5 – 1 | **Arrival · sweeps damping** |
| `markStagger` | 0.03 s | 0 – 0.08 s | **Arrival · stagger** |
| `pillDelay` | 0.12 s | 0 – 0.6 s | **Arrival · change pill delay** |
| `chartDelay` | 0.16 s | 0 – 0.6 s | **Arrival · chart delay** |
| `calloutDelay` | 0.26 s | 0 – 0.8 s | **Arrival · callout delay** |
| `replayArrival` | on | on / off | **Arrival · replay on return** |

</details>

<details><summary><b>Charts</b> · 8</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `holdDuration` | 0.22 s | 0.08 – 0.6 s | **Charts · hold to scrub**. Touch and hold this long to scrub along the paging direction. |
| `selectResponse` | 0.28 s | 0.1 – 0.8 s | **Charts · selection response**. Highlights, callouts and the headline follow the finger on this spring. |
| `selectDamping` | 0.82 | 0.4 – 1 | **Charts · selection damping** |
| `dimOpacity` | 0.35 | 0.1 – 1 | **Charts · other marks dim to** |
| `linger` | 2.5 s | 0.5 – 8 s | **Charts · selection lingers** |
| `popDistance` | 7 pt | 0 – 16 pt | **Donut · slice pop** |
| `cellLift` | 1.3× | 1 – 1.6× | **Heatmap · cell lift** |
| `heroReadout` | on | on / off | **Charts · headline follows the selection** |

</details>

<details><summary><b>Theme and axis</b> · 3</summary>

| Field | Tuned | Range | What it does |
| --- | --- | --- | --- |
| `axisResponse` | 0.45 s | 0.2 – 1 s | **Axis · response** |
| `axisDamping` | 0.85 | 0.5 – 1 | **Axis · damping** |
| `themeResponse` | 0.35 s | 0.1 – 1 s | **Theme · cross-fade response** |

</details>

## Licence

MIT. Use it in anything, commercial apps included. See [LICENSE](../LICENSE).
