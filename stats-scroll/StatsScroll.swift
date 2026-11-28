import SwiftUI

// StatsScroll.swift · ProKinetic Blocks · https://github.com/tonyDeesign/prokinetic-blocks
// MIT License. iOS 17+ / macOS 14+, SwiftUI only: drop this one file into your target.
// The defaults are the values tuned in ProKinetic Tuner; every one is a field on StatsScroll.Tuning.

// Stats Scroll · ProKinetic Library block 01.
//
// Full-height stats cards that page on springs. While the cards move, the minimised scroll
// bar grows into a floating glass window of card thumbnails, with the current card magnified
// under a silver glass rim; it folds back into the bar once the cards settle. Every chart
// answers a tap, a touch-and-hold scrub (a drag across the paging direction scrubs at once)
// and VoiceOver's adjust gestures, and the headline follows the selection. The motion is the
// design's motion spec: every spring, stagger, threshold and haptic is a field on Tuning.

// MARK: - The block

struct StatsScroll: View {
    enum PagingAxis: Hashable, Sendable { case vertical, horizontal }

    /// Every spring, delay and threshold. The defaults are the values tuned in ProKinetic Tuner.
    struct Tuning: Equatable, Sendable {
        // Paging
        /// Page · response. The spring every card settles on, after a page drag or a fling.
        var pageResponse: Double
        /// Page · damping
        var pageDamping: Double
        /// Page · fling deceleration. Momentum decay per ms; projects where a fling would rest (UIScrollView's formula).
        var pageDecay: Double
        /// Page · edge rubber band. Resistance past the first and last card.
        var rubberBand: Double
        /// Flight · 3D tilt. How far a card tips away at an edge: the leaving card as it flies out, the incoming card as it arrives. Negative tips toward you.
        var tiltAngle: Double
        /// Flight · perspective. 0 is flat; higher is a closer, stronger 3D.
        var tiltPerspective: Double
        /// Flight · travel. How far a card travels between its place and the edge, in card lengths. The finger drags this far for one card, so the card under it follows.
        var flyDistance: Double
        /// Flight · scale at the edge. The leaving card shrinks to this; the incoming card starts from it.
        var leaveScale: Double
        /// Flight · blur at the edge. The leaving card blurs to this; the incoming card sharpens from it.
        var flyBlur: Double
        /// Flight · fade curve. Opacity falls as (1 − distance from place)^curve: higher fades the leaving card sooner and the incoming one later.
        var fadeCurve: Double
        /// Scroll bar · mark glide response. The minimised scroll bar's position mark glides after the page on this critically damped spring.
        var markResponse: Double
        // Preview growth and fold
        /// Growth · lift response. The scroll bar thickens and steps in from the edge.
        var liftResponse: Double
        /// Growth · lift damping
        var liftDamping: Double
        /// Growth · stretch response. The bar stretches into the window, evenly from its centre, with a slight overshoot.
        var stretchResponse: Double
        /// Growth · stretch damping
        var stretchDamping: Double
        /// Growth · scroll speed that opens it. The window grows out of the scroll bar once the cards move faster than this.
        var growSpeed: Double
        /// Growth · stretch delay. Lift starts at 0 ms; the rim follows 40 ms after the stretch and the unfold 80 ms after.
        var stretchDelay: Double
        /// Growth · rim response. The current card swells into the rim (0.9 → 1.35×); the neighbours unfold on the same spring.
        var rimInResponse: Double
        /// Growth · rim damping
        var rimInDamping: Double
        /// Growth · unfold stagger. Per neighbour, nearest first.
        var unfoldStagger: Double
        /// Fold · response
        var foldResponse: Double
        /// Fold · damping
        var foldDamping: Double
        /// Fold · delay after settling
        var foldDelay: Double
        /// Fold · stagger. Per neighbour, furthest first.
        var foldStagger: Double
        // Preview window
        /// Rim · magnification
        var rimScale: Double
        /// Rim · stretch at speed. Along the scroll axis, at 3,000 pt/s.
        var rimStretch: Double
        /// Rim · stretch response
        var rimStretchResponse: Double
        /// Snap · rim pulse
        var pulseScale: Double
        /// Snap · pulse response
        var pulseResponse: Double
        /// Snap · pulse damping
        var pulseDamping: Double
        /// Scrub · cards follow response. While the list is scrubbed, the cards follow it on this spring.
        var scrubResponse: Double
        /// Scrub · cards follow damping
        var scrubDamping: Double
        /// Scrub · fling deceleration
        var listDecay: Double
        /// Edges · return response
        var edgeResponse: Double
        /// Fade · opacity per card. Each step away from the rim keeps this share of the opacity.
        var fadeRate: Double
        /// List · upcoming cards after the rim. Off: upcoming cards sit above the rim, or right of it when horizontal (the way the scroll bar runs). On swaps both.
        var mirrorList: Bool
        // Haptics
        /// Haptics
        var haptics: Bool
        /// Haptics · settle and growth peak. The soft impact as a card lands under the rim and at the peak of the growth.
        var landIntensity: Double
        /// Haptics · edge bump
        var edgeIntensity: Double
        // Card arrival
        /// Arrival · headline response
        var numberResponse: Double
        /// Arrival · marks response. Bars rise, cells cascade, segments light, dots pop.
        var marksResponse: Double
        /// Arrival · marks damping
        var marksDamping: Double
        /// Arrival · sweeps response. Lines draw on and slices sweep.
        var sweepResponse: Double
        /// Arrival · sweeps damping
        var sweepDamping: Double
        /// Arrival · stagger
        var markStagger: Double
        /// Arrival · change pill delay
        var pillDelay: Double
        /// Arrival · chart delay
        var chartDelay: Double
        /// Arrival · callout delay
        var calloutDelay: Double
        /// Arrival · replay on return
        var replayArrival: Bool
        // Charts
        /// Charts · hold to scrub. Touch and hold this long to scrub along the paging direction.
        var holdDuration: Double
        /// Charts · selection response. Highlights, callouts and the headline follow the finger on this spring.
        var selectResponse: Double
        /// Charts · selection damping
        var selectDamping: Double
        /// Charts · other marks dim to
        var dimOpacity: Double
        /// Charts · selection lingers
        var linger: Double
        /// Donut · slice pop
        var popDistance: Double
        /// Heatmap · cell lift
        var cellLift: Double
        /// Charts · headline follows the selection
        var heroReadout: Bool
        // Theme and axis
        /// Axis · response
        var axisResponse: Double
        /// Axis · damping
        var axisDamping: Double
        /// Theme · cross-fade response
        var themeResponse: Double

        init(
            pageResponse: Double? = nil,
            pageDamping: Double? = nil,
            pageDecay: Double? = nil,
            rubberBand: Double? = nil,
            tiltAngle: Double? = nil,
            tiltPerspective: Double? = nil,
            flyDistance: Double? = nil,
            leaveScale: Double? = nil,
            flyBlur: Double? = nil,
            fadeCurve: Double? = nil,
            markResponse: Double? = nil,
            liftResponse: Double? = nil,
            liftDamping: Double? = nil,
            stretchResponse: Double? = nil,
            stretchDamping: Double? = nil,
            growSpeed: Double? = nil,
            stretchDelay: Double? = nil,
            rimInResponse: Double? = nil,
            rimInDamping: Double? = nil,
            unfoldStagger: Double? = nil,
            foldResponse: Double? = nil,
            foldDamping: Double? = nil,
            foldDelay: Double? = nil,
            foldStagger: Double? = nil,
            rimScale: Double? = nil,
            rimStretch: Double? = nil,
            rimStretchResponse: Double? = nil,
            pulseScale: Double? = nil,
            pulseResponse: Double? = nil,
            pulseDamping: Double? = nil,
            scrubResponse: Double? = nil,
            scrubDamping: Double? = nil,
            listDecay: Double? = nil,
            edgeResponse: Double? = nil,
            fadeRate: Double? = nil,
            mirrorList: Bool? = nil,
            haptics: Bool? = nil,
            landIntensity: Double? = nil,
            edgeIntensity: Double? = nil,
            numberResponse: Double? = nil,
            marksResponse: Double? = nil,
            marksDamping: Double? = nil,
            sweepResponse: Double? = nil,
            sweepDamping: Double? = nil,
            markStagger: Double? = nil,
            pillDelay: Double? = nil,
            chartDelay: Double? = nil,
            calloutDelay: Double? = nil,
            replayArrival: Bool? = nil,
            holdDuration: Double? = nil,
            selectResponse: Double? = nil,
            selectDamping: Double? = nil,
            dimOpacity: Double? = nil,
            linger: Double? = nil,
            popDistance: Double? = nil,
            cellLift: Double? = nil,
            heroReadout: Bool? = nil,
            axisResponse: Double? = nil,
            axisDamping: Double? = nil,
            themeResponse: Double? = nil
        ) {
            self.pageResponse = pageResponse ?? 0.42
            self.pageDamping = pageDamping ?? 0.751
            self.pageDecay = pageDecay ?? 0.998
            self.rubberBand = rubberBand ?? 0.55
            self.tiltAngle = tiltAngle ?? 6.0
            self.tiltPerspective = tiltPerspective ?? 0.6
            self.flyDistance = flyDistance ?? 1.0
            self.leaveScale = leaveScale ?? 0.9
            self.flyBlur = flyBlur ?? 8.0
            self.fadeCurve = fadeCurve ?? 1.2
            self.markResponse = markResponse ?? 0.3
            self.liftResponse = liftResponse ?? 0.24
            self.liftDamping = liftDamping ?? 0.86
            self.stretchResponse = stretchResponse ?? 0.42
            self.stretchDamping = stretchDamping ?? 0.72
            self.growSpeed = growSpeed ?? 40.0
            self.stretchDelay = stretchDelay ?? 0.06
            self.rimInResponse = rimInResponse ?? 0.3
            self.rimInDamping = rimInDamping ?? 0.8
            self.unfoldStagger = unfoldStagger ?? 0.028
            self.foldResponse = foldResponse ?? 0.32
            self.foldDamping = foldDamping ?? 0.9
            self.foldDelay = foldDelay ?? 1.2
            self.foldStagger = foldStagger ?? 0.0595
            self.rimScale = rimScale ?? 1.35
            self.rimStretch = rimStretch ?? 0.06
            self.rimStretchResponse = rimStretchResponse ?? 0.2
            self.pulseScale = pulseScale ?? 1.05
            self.pulseResponse = pulseResponse ?? 0.25
            self.pulseDamping = pulseDamping ?? 0.6
            self.scrubResponse = scrubResponse ?? 0.28
            self.scrubDamping = scrubDamping ?? 0.9
            self.listDecay = listDecay ?? 0.998
            self.edgeResponse = edgeResponse ?? 0.4
            self.fadeRate = fadeRate ?? 0.66
            self.mirrorList = mirrorList ?? true
            self.haptics = haptics ?? true
            self.landIntensity = landIntensity ?? 0.5
            self.edgeIntensity = edgeIntensity ?? 0.7
            self.numberResponse = numberResponse ?? 0.5
            self.marksResponse = marksResponse ?? 0.45
            self.marksDamping = marksDamping ?? 0.7
            self.sweepResponse = sweepResponse ?? 0.6
            self.sweepDamping = sweepDamping ?? 0.8
            self.markStagger = markStagger ?? 0.03
            self.pillDelay = pillDelay ?? 0.12
            self.chartDelay = chartDelay ?? 0.16
            self.calloutDelay = calloutDelay ?? 0.26
            self.replayArrival = replayArrival ?? true
            self.holdDuration = holdDuration ?? 0.22
            self.selectResponse = selectResponse ?? 0.28
            self.selectDamping = selectDamping ?? 0.82
            self.dimOpacity = dimOpacity ?? 0.35
            self.linger = linger ?? 2.5
            self.popDistance = popDistance ?? 7.0
            self.cellLift = cellLift ?? 1.3
            self.heroReadout = heroReadout ?? true
            self.axisResponse = axisResponse ?? 0.45
            self.axisDamping = axisDamping ?? 0.85
            self.themeResponse = themeResponse ?? 0.35
        }
    }

    let cards: [StatCard]
    var axis: PagingAxis
    var brand: StatTint
    var tuning: Tuning
    var initialPage: Int
    var onPageChange: ((Int) -> Void)?

    /// - Parameters:
    ///   - cards: one card per page; each brings its own tint and chart.
    ///   - axis: the paging direction. The preview window floats over the trailing edge when
    ///     vertical, over the bottom when horizontal.
    ///   - brand: the chrome colour (the scroll bar's position mark).
    ///   - initialPage: the card it opens on.
    init(cards: [StatCard], axis: PagingAxis = .vertical, brand: StatTint = .brand,
         tuning: Tuning = Tuning(), initialPage: Int = 0, onPageChange: ((Int) -> Void)? = nil) {
        self.cards = cards
        self.axis = axis
        self.brand = brand
        self.tuning = tuning
        self.initialPage = initialPage
        self.onPageChange = onPageChange
    }

    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.displayScale) private var displayScale
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @ScaledMetric(relativeTo: .body) private var lanePadding: CGFloat = 22

    /// The settled card.
    @State private var page = 0
    /// The cards' position, in cards. Animated: the springs drive it.
    @State private var progress: CGFloat = 0
    /// The preview list's position. Equal to `progress`, except while the list is scrubbed.
    @State private var listProgress: CGFloat = 0
    @State private var arrivedPage: Int?
    @State private var seen: Set<Int> = []
    @State private var motion: SettleMotion?
    @State private var dragOrigin: CGFloat?
    @State private var listOrigin: CGFloat?
    @State private var listMoved = false
    @State private var openedByTouch = false
    @State private var crossed = 0
    @State private var bumped = false
    // The preview window's stages (0 folded … 1 open), each on its own spring.
    @State private var lift: CGFloat = 0
    @State private var stretch: CGFloat = 0
    @State private var rimIn: CGFloat = 0
    @State private var unfold: CGFloat = 0
    @State private var folding = false
    @State private var isOpen = false
    /// The scroll position the window opened at (PreviewGeometry.anchor).
    @State private var windowAnchor: CGFloat = 0.5
    /// Reduce Motion's cross-fade.
    @State private var fade: CGFloat = 1
    /// The list's speed, 0…1 of 3,000 pt/s: stretches the rim.
    @State private var speed: CGFloat = 0
    @State private var pulse = false
    @State private var snapshots: [String: Image] = [:]
    // Haptic triggers.
    @State private var ticks = 0
    @State private var lands = 0
    @State private var peaks = 0
    @State private var bumps = 0
    @State private var motionTask: Task<Void, Never>?
    @State private var stageTask: Task<Void, Never>?
    @State private var foldTask: Task<Void, Never>?
    @State private var arbiter = StatsGestureArbiter()
    // True while a touch lasts. They reset on cancellation too, which skips onEnded.
    @GestureState private var pagerHeld = false
    @GestureState private var previewHeld = false

    var body: some View {
        let dark = colorScheme == .dark
        let palette = StatsPalette(dark: dark, brand: brand)
        let roles = cards.map { $0.tint.roles(dark: dark) }
        GeometryReader { geo in
            let size = geo.size
            let g = PreviewGeometry(size: size, axis: axis, rimScale: CGFloat(tuning.rimScale),
                                    mirror: tuning.mirrorList, lane: min(lanePadding, 34))
                .anchored(at: windowAnchor)
            ZStack(alignment: .topLeading) {
                cardsLayer(size, palette, roles)
                if cards.count > 1 {
                    previewLayer(g, palette, roles)
                }
            }
            .frame(width: size.width, height: size.height, alignment: .topLeading)
            .task(id: SnapshotKey(dark: dark, size: size, ids: cards.map(\.id), rimScale: tuning.rimScale)) {
                await renderSnapshots(size: size, dark: dark, palette: palette, roles: roles, thumb: g.rim.width)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        .fontDesign(.rounded)
        .sensoryFeedback(trigger: ticks) { _, _ in tuning.haptics ? .selection : nil }
        .sensoryFeedback(trigger: lands) { _, _ in
            tuning.haptics ? .impact(flexibility: .soft, intensity: tuning.landIntensity) : nil
        }
        .sensoryFeedback(trigger: peaks) { _, _ in
            tuning.haptics ? .impact(flexibility: .soft, intensity: tuning.landIntensity) : nil
        }
        .sensoryFeedback(trigger: bumps) { _, _ in
            tuning.haptics ? .impact(flexibility: .rigid, intensity: tuning.edgeIntensity) : nil
        }
        // Theme: colours and glass cross-fade, with no layout motion.
        .animation(.spring(response: tuning.themeResponse, dampingFraction: 1), value: colorScheme)
        // Axis: the window swings from the trailing edge to the bottom as one shape.
        .animation(.spring(response: tuning.axisResponse, dampingFraction: tuning.axisDamping), value: axis)
        .onAppear {
            page = clampIndex(initialPage, cards.count)
            noAnimation {
                progress = CGFloat(page)
                listProgress = progress
            }
            Task { @MainActor in
                try? await Task.sleep(for: .milliseconds(60))
                arrivedPage = page
                seen.insert(page)
            }
        }
        .onChange(of: voiceOver) { _, on in if on { fold() } }
        .geometryGroup()
    }

    // MARK: Cards

    /// A wheel of cards, one in place at a time. Scrolling on, the current card flies out at the
    /// top (the leading edge when horizontal), tipping back as it shrinks, fades and blurs, while
    /// the next arrives from the bottom (the trailing edge), tipped the other way and blurred,
    /// and settles flat, sharp and opaque. Scrolling back runs it in reverse.
    private func cardsLayer(_ size: CGSize, _ palette: StatsPalette, _ roles: [TintRoles]) -> some View {
        let reach = travel(size)
        return ZStack(alignment: .topLeading) {
            ForEach(Array(cards.enumerated()), id: \.element.id) { i, card in
                StatCardView(card: card, roles: roles[i], palette: palette, tuning: tuning, axis: axis,
                             arrived: reduceMotion || arrivedPage == i || (!tuning.replayArrival && seen.contains(i)),
                             interactive: i == page,
                             arbiter: arbiter)
                    .frame(width: size.width, height: size.height)
                    .modifier(PageFlight(progress: progress, index: i, last: cards.count - 1,
                                         vertical: axis == .vertical, travel: reach, tilt: tuning.tiltAngle,
                                         perspective: tuning.tiltPerspective, edgeScale: CGFloat(tuning.leaveScale),
                                         blur: CGFloat(tuning.flyBlur), fadeCurve: tuning.fadeCurve,
                                         reduceMotion: reduceMotion))
                    .allowsHitTesting(i == page)
                    .accessibilityHidden(i != page)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .contentShape(Rectangle())
        .simultaneousGesture(pagerDrag(size))
        .onChange(of: pagerHeld) { _, held in if !held { pagerCancelled() } }
        .accessibilityElement(children: .contain)
        .accessibilityScrollAction { edge in
            switch edge {
            case .bottom, .trailing: step(1)
            case .top, .leading: step(-1)
            }
        }
    }

    private func pagerDrag(_ size: CGSize) -> some Gesture {
        DragGesture(minimumDistance: 10)
            .updating($pagerHeld) { _, held, _ in held = true }
            .onChanged { pagerChanged($0, size) }
            .onEnded { pagerEnded($0, size) }
    }

    /// A touch the system cancelled never reaches onEnded: settle where it was left.
    private func pagerCancelled() {
        Task { @MainActor in
            guard dragOrigin != nil, arbiter.owner == .pager else { return }
            arbiter.reset()
            dragOrigin = nil
            setSpeed(0)
            fling(from: progress, velocity: 0, decay: tuning.pageDecay)
        }
    }

    private func pagerChanged(_ value: DragGesture.Value, _ size: CGSize) {
        let along = axis == .vertical ? value.translation.height : value.translation.width
        let cross = axis == .vertical ? value.translation.width : value.translation.height
        switch arbiter.owner {
        case .chart, .preview:
            return
        case .none:
            guard abs(along) >= abs(cross) else { return }
            arbiter.owner = .pager
        case .pager:
            break
        }
        arbiter.pagerActive = true
        let pitch = travel(size)
        if dragOrigin == nil {
            catchMotion()
            dragOrigin = progress
            crossed = Int(progress.rounded())
            bumped = false
        }
        let raw = (dragOrigin ?? 0) - along / pitch
        let x = rubberBanded(raw)
        noAnimation {
            progress = x
            listProgress = x
        }
        track(x, raw: raw)
        let velocity = abs(axis == .vertical ? value.velocity.height : value.velocity.width)
        if velocity > CGFloat(tuning.growSpeed) { grow() }
        let g = PreviewGeometry(size: size, axis: axis, rimScale: CGFloat(tuning.rimScale), mirror: tuning.mirrorList, lane: 22)
        setSpeed(velocity / pitch * g.pitch)
    }

    private func pagerEnded(_ value: DragGesture.Value, _ size: CGSize) {
        guard arbiter.owner == .pager, dragOrigin != nil else {
            if arbiter.owner == .pager { arbiter.reset() }
            return
        }
        arbiter.reset()
        dragOrigin = nil
        setSpeed(0)
        let velocity = -(axis == .vertical ? value.velocity.height : value.velocity.width) / travel(size)
        fling(from: progress, velocity: velocity, decay: tuning.pageDecay)
    }

    /// How far a card travels between its place and the edge, which is also how far the finger
    /// drags for one card: the card under the finger follows it.
    private func travel(_ size: CGSize) -> CGFloat {
        max((axis == .vertical ? size.height : size.width) * CGFloat(tuning.flyDistance), 1)
    }

    // MARK: Motion

    /// Momentum decays by `decay` per ms; the rest it projects (UIScrollView's formula) picks
    /// the nearest card, and the settle spring takes over with the release velocity.
    private func fling(from x: CGFloat, velocity: CGFloat, decay: Double) {
        let rest = x + velocity * CGFloat(decay / (1 - decay) / 1000)
        let target = clampIndex(Int(rest.rounded()), cards.count)
        let outside = x < 0 || x > CGFloat(cards.count - 1)
        settle(to: target, from: x, velocity: velocity, spring: outside ? edgeSpring : pageSpring)
    }

    private func settle(to target: Int, from: CGFloat, velocity: CGFloat, spring: Spring) {
        let to = CGFloat(target)
        let delta = to - from
        let relative = abs(delta) > 0.0001 ? Double(velocity / delta) : 0
        withAnimation(.interpolatingSpring(spring, initialVelocity: relative)) {
            progress = to
            listProgress = to
        }
        motion = SettleMotion(start: .now, from: from, to: to, velocity: velocity, spring: spring)
        if target != page {
            page = target
            onPageChange?(target)
        }
        schedule(from: from, to: to, velocity: velocity, spring: spring, target: target)
        if !isOpen { foldTask?.cancel() }
    }

    /// Walks the settle spring's own curve to place a detent tick at every card it crosses
    /// (no closer than 30 ms), the arrival once 60% of the card is on screen, and the landing
    /// (soft impact, rim pulse) as it reaches the card.
    private func schedule(from: CGFloat, to: CGFloat, velocity: CGFloat, spring: Spring, target: Int) {
        motionTask?.cancel()
        enum Event { case tick, arrive, land }
        var events: [(time: Double, event: Event)] = []
        let delta = Double(to - from)
        let v0 = Double(velocity)
        let horizon = min(spring.settlingDuration, 2.5)
        let arriveWithin = 0.4
        let tickGap = 0.03
        var index = Int(from.rounded())
        var lastTick = -1.0
        var arrived = false
        var landed = false
        var t = 1.0 / 240
        while t <= horizon {
            let x = Double(from) + spring.value(target: delta, initialVelocity: v0, time: t)
            let i = Int(x.rounded())
            if i != index {
                index = i
                if i >= 0, i < cards.count, t - lastTick >= tickGap {
                    events.append((t, .tick))
                    lastTick = t
                }
            }
            let off = abs(x - Double(to))
            if !arrived, off <= arriveWithin { arrived = true; events.append((t, .arrive)) }
            if !landed, off < 0.04 { landed = true; events.append((t, .land)) }
            t += 1.0 / 240
        }
        if !arrived { events.append((0, .arrive)) }
        if !landed { events.append((horizon, .land)) }
        events.sort { $0.time < $1.time }
        motionTask = Task { @MainActor in
            var clock = 0.0
            for item in events {
                if item.time > clock {
                    try? await Task.sleep(for: .seconds(item.time - clock))
                    clock = item.time
                }
                if Task.isCancelled { return }
                switch item.event {
                case .tick: ticks += 1
                case .arrive:
                    arrivedPage = target
                    seen.insert(target)
                case .land: land()
                }
            }
        }
    }

    private func land() {
        lands += 1
        motion = nil
        pulseRim()
        scheduleFold()
    }

    /// The cards' position now, from the settle spring's curve, so a touch catches a moving card.
    private func presentation() -> CGFloat {
        guard let m = motion else { return progress }
        let t = Date.now.timeIntervalSince(m.start)
        if t >= m.spring.settlingDuration { return m.to }
        return m.from + CGFloat(m.spring.value(target: Double(m.to - m.from), initialVelocity: Double(m.velocity), time: t))
    }

    private func catchMotion() {
        motionTask?.cancel()
        foldTask?.cancel()
        if motion != nil {
            let x = presentation()
            noAnimation {
                progress = x
                listProgress = x
            }
            motion = nil
        }
    }

    private func track(_ x: CGFloat, raw: CGFloat) {
        let i = Int(x.rounded())
        if i != crossed {
            crossed = i
            if i >= 0, i < cards.count { ticks += 1 }
        }
        let over = raw < 0 || raw > CGFloat(cards.count - 1)
        if over, !bumped { bumped = true; bumps += 1 }
        if !over { bumped = false }
    }

    /// Past either end the list resists: offset = c·x·d / (d + c·x), in cards.
    private func rubberBanded(_ x: CGFloat) -> CGFloat {
        let last = CGFloat(max(cards.count - 1, 0))
        let c = CGFloat(tuning.rubberBand)
        if x < 0 { return -(c * -x / (1 + c * -x)) }
        if x > last { return last + c * (x - last) / (1 + c * (x - last)) }
        return x
    }

    private func setSpeed(_ ptPerSecond: CGFloat) {
        let s = reduceMotion ? 0 : min(1, ptPerSecond / 3000)
        guard abs(s - speed) > 0.01 else { return }
        withAnimation(.spring(response: tuning.rimStretchResponse, dampingFraction: 0.8)) { speed = s }
    }

    private func step(_ by: Int) {
        let target = clampIndex(page + by, cards.count)
        guard target != page else { return }
        catchMotion()
        settle(to: target, from: progress, velocity: 0, spring: pageSpring)
    }

    private var pageSpring: Spring { Spring(response: tuning.pageResponse, dampingRatio: tuning.pageDamping) }
    private var edgeSpring: Spring { Spring(response: tuning.edgeResponse, dampingRatio: 0.9) }

    private func noAnimation(_ body: () -> Void) {
        var t = Transaction()
        t.disablesAnimations = true
        withTransaction(t, body)
    }

    // MARK: Preview window

    private func previewLayer(_ g: PreviewGeometry, _ palette: StatsPalette, _ roles: [TintRoles]) -> some View {
        let items = cards.indices.map { PreviewItem(card: cards[$0], roles: roles[$0], image: snapshots[snapshotKey(cards[$0].id, palette.dark)]) }
        let count = max(cards.count - 1, 1)
        let mark = min(max(progress / CGFloat(count), 0), 1)
        return ZStack(alignment: .topLeading) {
            PreviewWindow(lift: lift, stretch: stretch, unfold: unfold, progress: listProgress,
                          folding: folding, mark: mark, items: items, palette: palette, geometry: g,
                          fadeRate: tuning.fadeRate, unfoldStagger: tuning.unfoldStagger,
                          foldStagger: tuning.foldStagger, solid: reduceTransparency,
                          markSpring: .spring(response: tuning.markResponse, dampingFraction: 1))
                .opacity(Double(fade))
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            rim(g, palette, items)
            hitArea(g)
        }
        .frame(width: g.size.width, height: g.size.height, alignment: .topLeading)
    }

    private func rim(_ g: PreviewGeometry, _ palette: StatsPalette, _ items: [PreviewItem]) -> some View {
        // Growth swells the card under the rim 0.9 → 1.35×; the fold releases it 1.35 → 1×.
        let from: CGFloat = folding ? 1 : 0.9
        let swell = reduceMotion ? 1 : (from + (g.rimScale - from) * rimIn) / g.rimScale
        let stretchBy = 1 + CGFloat(tuning.rimStretch) * speed
        let pulseBy: CGFloat = pulse ? CGFloat(tuning.pulseScale) : 1
        return RimLens(progress: listProgress, items: items, palette: palette, geometry: g, refract: !reduceMotion)
            .scaleEffect(x: g.vertical ? 1 : stretchBy, y: g.vertical ? stretchBy : 1)
            .scaleEffect(pulseBy)
            .scaleEffect(swell)
            .opacity(Double(min(1, rimIn * 1.6) * fade))
            .position(g.windowCenter)
            // The rim leads the window when the axis turns.
            .animation(.spring(response: tuning.axisResponse * 0.8, dampingFraction: tuning.axisDamping), value: axis)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private func hitArea(_ g: PreviewGeometry) -> some View {
        let frame = isOpen ? g.windowHit : g.laneSize
        let center = isOpen ? g.windowCenter : g.laneCenter
        let card = cards.indices.contains(page) ? cards[page] : nil
        return Color.clear
            .frame(width: frame.width, height: frame.height)
            .contentShape(Rectangle())
            .gesture(previewDrag(g))
            .onChange(of: previewHeld) { _, held in if !held { previewCancelled() } }
            .accessibilityElement()
            .accessibilityLabel(Text("Card \(page + 1) of \(cards.count)"))
            .accessibilityValue(Text(card.map { "\($0.title), \($0.spokenValue)" } ?? ""))
            .accessibilityHint(Text(axis == .vertical ? "Swipe up or down to change" : "Swipe up or down to change cards"))
            .accessibilityAdjustableAction { direction in
                switch direction {
                case .increment: step(1)
                case .decrement: step(-1)
                @unknown default: break
                }
            }
            .position(center)
    }

    private func previewDrag(_ g: PreviewGeometry) -> some Gesture {
        DragGesture(minimumDistance: 0)
            .updating($previewHeld) { _, held, _ in held = true }
            .onChanged { previewChanged($0, g) }
            .onEnded { previewEnded($0, g) }
    }

    private func previewCancelled() {
        Task { @MainActor in
            guard listOrigin != nil else { return }
            listOrigin = nil
            arbiter.reset()
            setSpeed(0)
            if listMoved { fling(from: listProgress, velocity: 0, decay: tuning.listDecay) } else { scheduleFold() }
        }
    }

    private func previewChanged(_ value: DragGesture.Value, _ g: PreviewGeometry) {
        if listOrigin == nil {
            arbiter.owner = .preview
            openedByTouch = !isOpen
            catchMotion()
            grow()
            listOrigin = listProgress
            listMoved = false
            crossed = Int(listProgress.rounded())
            bumped = false
        }
        let along = g.vertical ? value.translation.height : value.translation.width
        if !listMoved {
            guard abs(along) > 4 else { return }
            listMoved = true
        }
        // The list follows the finger 1:1 under the fixed rim; the cards follow just behind.
        let raw = (listOrigin ?? 0) + g.direction * along / g.pitch
        let x = rubberBanded(raw)
        noAnimation { listProgress = x }
        withAnimation(.spring(response: tuning.scrubResponse, dampingFraction: tuning.scrubDamping)) { progress = x }
        track(x, raw: raw)
        setSpeed(abs(g.vertical ? value.velocity.height : value.velocity.width))
    }

    private func previewEnded(_ value: DragGesture.Value, _ g: PreviewGeometry) {
        defer {
            listOrigin = nil
            arbiter.reset()
        }
        setSpeed(0)
        guard listMoved else {
            // A tap on the open window folds it; a touch on the scroll bar leaves it open.
            if openedByTouch { scheduleFold() } else { fold() }
            return
        }
        let along = g.vertical ? value.velocity.height : value.velocity.width
        fling(from: listProgress, velocity: g.direction * along / g.pitch, decay: tuning.listDecay)
    }

    /// Out of the scroll bar: lift (the bar thickens and steps in, the frost ramps up), stretch
    /// (into the window, evenly from the bar's centre), rim (the card swells in under it),
    /// unfold (the neighbours slide out from behind the rim, nearest first).
    private func grow() {
        guard !voiceOver, !isOpen, cards.count > 1 else { return }
        // Open where the user left off: at the scroll position, which the bar's mark shows.
        let position = min(max(progress / CGFloat(max(cards.count - 1, 1)), 0), 1)
        noAnimation { windowAnchor = position }
        isOpen = true
        folding = false
        stageTask?.cancel()
        let t = tuning
        if reduceMotion {
            noAnimation {
                lift = 1; stretch = 1; rimIn = 1; unfold = 1
                fade = 0
            }
            withAnimation(.spring(response: 0.15, dampingFraction: 1)) { fade = 1 }
            return
        }
        fade = 1
        withAnimation(.spring(response: t.liftResponse, dampingFraction: t.liftDamping)) { lift = 1 }
        stageTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(t.stretchDelay))
            guard !Task.isCancelled else { return }
            withAnimation(.spring(response: t.stretchResponse, dampingFraction: t.stretchDamping)) { stretch = 1 }
            try? await Task.sleep(for: .milliseconds(40))
            guard !Task.isCancelled else { return }
            withAnimation(.spring(response: t.rimInResponse, dampingFraction: t.rimInDamping)) { rimIn = 1 }
            try? await Task.sleep(for: .milliseconds(40))
            guard !Task.isCancelled else { return }
            withAnimation(.spring(response: t.rimInResponse, dampingFraction: t.rimInDamping)) { unfold = 1 }
            // the stretch peaks a little under half its response after it starts
            let peak = max(0, t.stretchResponse * 0.5 - 0.08)
            try? await Task.sleep(for: .seconds(peak))
            guard !Task.isCancelled else { return }
            peaks += 1
        }
    }

    /// Back into the scroll bar: the neighbours slide under the rim, furthest first; the rim
    /// releases its card; the window shrinks onto the bar's position mark; the frost goes last.
    private func fold() {
        guard isOpen else { return }
        isOpen = false
        foldTask?.cancel()
        stageTask?.cancel()
        if reduceMotion {
            withAnimation(.spring(response: 0.15, dampingFraction: 1)) { fade = 0 }
            stageTask = Task { @MainActor in
                try? await Task.sleep(for: .milliseconds(200))
                guard !Task.isCancelled else { return }
                noAnimation { lift = 0; stretch = 0; rimIn = 0; unfold = 0 }
            }
            return
        }
        folding = true
        let t = tuning
        // Optional, so ProKinetic Tuner's slow-motion wrapper resolves to one overload.
        let spring: Animation? = .spring(response: t.foldResponse, dampingFraction: t.foldDamping)
        withAnimation(spring) { unfold = 0 }
        stageTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(t.foldStagger * 4))
            guard !Task.isCancelled else { return }
            withAnimation(spring) { rimIn = 0 }
            try? await Task.sleep(for: .milliseconds(40))
            guard !Task.isCancelled else { return }
            withAnimation(spring) { stretch = 0 }
            try? await Task.sleep(for: .milliseconds(90))
            guard !Task.isCancelled else { return }
            withAnimation(spring) { lift = 0 }
        }
    }

    private func scheduleFold() {
        foldTask?.cancel()
        guard isOpen else { return }
        let delay = tuning.foldDelay
        foldTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(delay))
            guard !Task.isCancelled, arbiter.owner == .none, motion == nil else { return }
            fold()
        }
    }

    private func pulseRim() {
        guard isOpen, !reduceMotion else { return }
        let t = tuning
        withAnimation(.spring(response: 0.1, dampingFraction: 1)) { pulse = true }
        Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(80))
            withAnimation(.spring(response: t.pulseResponse, dampingFraction: t.pulseDamping)) { pulse = false }
        }
    }

    // MARK: Snapshots

    private func snapshotKey(_ id: String, _ dark: Bool) -> String { "\(id)·\(dark ? "dark" : "light")" }

    /// Thumbnails are snapshots, rendered once per card and theme at the rim's size, so the
    /// window draws one texture per item. One card per frame, so the theme cross-fade stays smooth.
    private func renderSnapshots(size: CGSize, dark: Bool, palette: StatsPalette, roles: [TintRoles], thumb: CGFloat) async {
        guard size.width > 1, size.height > 1, cards.count > 1 else { return }
        let scale = max(thumb / size.width, 0.05) * max(displayScale, 1)
        var fresh: [String: Image] = [:]
        for (i, card) in cards.enumerated() {
            if Task.isCancelled { return }
            let view = StatCardView(card: card, roles: roles[i], palette: palette, tuning: tuning, interactive: false)
                .frame(width: size.width, height: size.height)
                .environment(\.colorScheme, dark ? .dark : .light)
            let renderer = ImageRenderer(content: view)
            renderer.scale = scale
            renderer.proposedSize = ProposedViewSize(size)
            if let cg = renderer.cgImage {
                fresh[snapshotKey(card.id, dark)] = Image(decorative: cg, scale: scale)
            }
            try? await Task.sleep(for: .milliseconds(10))
        }
        snapshots.merge(fresh) { _, new in new }
    }
}

struct SnapshotKey: Hashable {
    let dark: Bool
    let size: CGSize
    let ids: [String]
    let rimScale: Double

    static func == (a: SnapshotKey, b: SnapshotKey) -> Bool {
        a.dark == b.dark && a.size == b.size && a.ids == b.ids && a.rimScale == b.rimScale
    }

    func hash(into h: inout Hasher) {
        h.combine(dark)
        h.combine(size.width)
        h.combine(size.height)
        h.combine(ids)
        h.combine(rimScale)
    }
}

struct SettleMotion {
    var start: Date
    var from: CGFloat
    var to: CGFloat
    var velocity: CGFloat
    var spring: Spring
}

/// A card's place on the wheel, worked out every frame from the animated scroll position, so a
/// fling across several cards turns each one through in turn. `r` is how far the card is from
/// its place, in cards: −1 at the top (leading) edge, 0 in place, 1 at the bottom (trailing).
/// Toward an edge a card travels `travel` points, tips up to `tilt` degrees away from the viewer
/// on that side, shrinks to `edgeScale`, blurs to `blur` points and fades as (1 − |r|)^fadeCurve.
/// Past either end the edge card resists, staying sharp. Reduce Motion cross-fades in place.
struct PageFlight: ViewModifier, Animatable {
    var progress: CGFloat
    let index: Int
    let last: Int
    let vertical: Bool
    let travel: CGFloat
    let tilt: Double
    let perspective: Double
    let edgeScale: CGFloat
    let blur: CGFloat
    let fadeCurve: Double
    let reduceMotion: Bool

    nonisolated var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func body(content: Content) -> some View {
        let r = CGFloat(index) - progress
        let resisting = (index == 0 && r > 0) || (index == last && r < 0)
        let d = min(abs(r), 1)
        let side = Double(min(max(r, -1), 1))
        var offset = r * travel
        var angle = -side * tilt
        var scale = 1 - (1 - edgeScale) * d
        var opacity = pow(Double(1 - d), fadeCurve)
        var radius = blur * d
        if resisting {
            offset *= 0.5
            scale = 1 - (1 - edgeScale) * d * 0.5
            opacity = 1
            radius = 0
        }
        if reduceMotion {
            offset = 0
            angle = 0
            scale = 1
            radius = 0
            opacity = resisting ? 1 : Double(1 - d)
        }
        let shown = resisting || abs(r) < 1
        return content
            .scaleEffect(scale)
            .blur(radius: radius)
            .rotation3DEffect(.degrees(angle), axis: vertical ? (x: 1, y: 0, z: 0) : (x: 0, y: -1, z: 0),
                              anchor: .center, perspective: CGFloat(perspective))
            .offset(vertical ? CGSize(width: 0, height: offset) : CGSize(width: offset, height: 0))
            .opacity(shown ? opacity : 0)
            .zIndex(1 - Double(d))
    }
}

/// Who owns the touch: the pager, a chart's scrub or the preview window. A chart claims it
/// after a touch-and-hold, or at once for a drag across the paging direction.
@MainActor
final class StatsGestureArbiter {
    enum Owner { case none, pager, chart, preview }
    var owner: Owner = .none
    var pagerActive = false

    func reset() {
        owner = .none
        pagerActive = false
    }
}

func clampIndex(_ i: Int, _ count: Int) -> Int { min(max(i, 0), max(count - 1, 0)) }

// MARK: - Preview window

/// Where everything in the preview sits, for one container size and axis.
struct PreviewGeometry: Equatable {
    let vertical: Bool
    let size: CGSize
    /// The window's thickness and length.
    let thickness: CGFloat
    let length: CGFloat
    /// A thumbnail: the card's own shape at one size.
    let thumb: CGSize
    let gap: CGFloat
    let fadeEdge: CGFloat
    let rimScale: CGFloat
    let mirror: Bool
    let lane: CGFloat
    let spineLength: CGFloat = 132
    let markLength: CGFloat = 22

    init(size: CGSize, axis: StatsScroll.PagingAxis, rimScale: CGFloat, mirror: Bool, lane: CGFloat) {
        vertical = axis == .vertical
        self.size = size
        self.rimScale = rimScale
        self.mirror = mirror
        self.lane = lane
        let aspect = size.height / max(size.width, 1)
        if vertical {
            thickness = 44
            gap = 6
            fadeEdge = 40
            thumb = CGSize(width: 32, height: 32 * aspect)
            length = min(456, size.height * 0.67)
        } else {
            thickness = 60
            gap = 5
            fadeEdge = 36
            thumb = CGSize(width: 46 / max(aspect, 0.1), height: 46)
            length = min(300, size.width * 0.81)
        }
    }

    var scale: CGFloat { thumb.width / max(size.width, 1) }
    /// A thumbnail's length along the list, and the list's pitch.
    var along: CGFloat { vertical ? thumb.height : thumb.width }
    var pitch: CGFloat { along + gap }
    var rim: CGSize { CGSize(width: thumb.width * rimScale, height: thumb.height * rimScale) }
    var rimAlong: CGFloat { vertical ? rim.height : rim.width }
    var rimAcross: CGFloat { vertical ? rim.width : rim.height }
    /// The strip the window and its rim occupy across the axis.
    var strip: CGFloat { max(thickness, rimAcross + 6).rounded(.up) + 4 }
    /// The scroll position the window opened at (0 the first card … 1 the last). The open
    /// window sits there along the card, kept inside it, so it opens where the user left off
    /// rather than at the middle of the bar.
    var anchor: CGFloat = 0.5
    /// How far the open window sits from the card's middle along the axis.
    var windowShift: CGFloat {
        let room = max(0, (vertical ? size.height : size.width) - length - 24)
        return room * (min(max(anchor, 0), 1) - 0.5)
    }
    var windowCenter: CGPoint {
        vertical ? CGPoint(x: size.width - 10 - strip / 2, y: size.height / 2 + windowShift)
                 : CGPoint(x: size.width / 2 + windowShift, y: size.height - 10 - strip / 2)
    }

    /// This geometry with the window opened at `fraction`.
    func anchored(at fraction: CGFloat) -> PreviewGeometry {
        var g = self
        g.anchor = fraction
        return g
    }
    /// The minimised scroll bar, inside the card's padding lane.
    var spineCenter: CGPoint {
        vertical ? CGPoint(x: size.width - lane * 0.55, y: size.height / 2)
                 : CGPoint(x: size.width / 2, y: size.height - lane * 0.55)
    }
    /// The bar's 44 pt hit area covers only the padding lane and the chart's tick gutter.
    var laneSize: CGSize { vertical ? CGSize(width: lane * 2, height: 220) : CGSize(width: 220, height: lane * 2) }
    var laneCenter: CGPoint {
        vertical ? CGPoint(x: size.width - lane, y: size.height / 2) : CGPoint(x: size.width / 2, y: size.height - lane)
    }
    var windowHit: CGSize {
        vertical ? CGSize(width: strip + 8, height: length + 16) : CGSize(width: length + 16, height: strip + 8)
    }
    var trackSize: CGSize { vertical ? CGSize(width: thickness, height: length) : CGSize(width: length, height: thickness) }
    /// Upcoming cards sit above the rim, or right of it when horizontal (the way the scroll bar
    /// runs, so the list moves with the finger and against the mark); mirrored, both swap.
    var sign: CGFloat { vertical == mirror ? 1 : -1 }
    /// Dragging the list by +1 pitch along the axis moves this many cards.
    var direction: CGFloat { -sign }
    /// The first neighbour clears the rim; the rest sit one pitch apart.
    var firstOffset: CGFloat { rimAlong / 2 + gap + along / 2 }
    var thumbRadius: CGFloat { 30 * scale + 1 }
    var rimRadius: CGFloat { 30 * scale * rimScale + 2 }

    /// Distance along the track of the item `x` cards from the rim (signed by x).
    func position(_ x: CGFloat) -> CGFloat {
        let d = abs(x)
        let p = d <= 1 ? d * firstOffset : firstOffset + (d - 1) * pitch
        return x < 0 ? -p : p
    }

    func markOffset(_ fraction: CGFloat) -> CGFloat { (spineLength - markLength) * (fraction - 0.5) }

    /// The one shape the bar grows into: lift thickens it to 14 pt and steps it in 3 pt; stretch
    /// takes it to the window's size and centre line, moving it to where the window opens (the
    /// scroll position, `anchor`). Folding, it shrinks onto the position mark instead.
    func windowRect(lift: CGFloat, stretch: CGFloat, folding: Bool, mark: CGFloat) -> CGRect {
        let thick = 4 + 10 * lift + (thickness - 14) * stretch
        let base = folding ? markLength : spineLength
        let long = base + (length - base) * stretch
        let shift = folding
            ? markOffset(mark) * (1 - stretch) + windowShift * stretch
            : windowShift * stretch
        let spineAcross = vertical ? spineCenter.x : spineCenter.y
        let windowAcross = vertical ? windowCenter.x : windowCenter.y
        let across = spineAcross - 3 * lift + (windowAcross - (spineAcross - 3)) * stretch
        let middle = (vertical ? spineCenter.y : spineCenter.x) + shift
        return vertical
            ? CGRect(x: across - thick / 2, y: middle - long / 2, width: thick, height: long)
            : CGRect(x: middle - long / 2, y: across - thick / 2, width: long, height: thick)
    }
}

struct PreviewItem {
    let card: StatCard
    let roles: TintRoles
    let image: Image?
}

/// A capsule at a rectangle inside a full-size frame, so the window's growth animates a path,
/// never layout.
struct CapsuleAt: Shape {
    let rect: CGRect

    func path(in _: CGRect) -> Path {
        Path(roundedRect: rect, cornerRadius: min(rect.width, rect.height) / 2, style: .continuous)
    }
}

/// Animates the lift on its own spring and hands the live value to the stretch stage.
struct PreviewWindow: View, Animatable {
    var lift: CGFloat
    let stretch: CGFloat
    let unfold: CGFloat
    let progress: CGFloat
    let folding: Bool
    let mark: CGFloat
    let items: [PreviewItem]
    let palette: StatsPalette
    let geometry: PreviewGeometry
    let fadeRate: Double
    let unfoldStagger: Double
    let foldStagger: Double
    let solid: Bool
    let markSpring: Animation?

    nonisolated var animatableData: CGFloat {
        get { lift }
        set { lift = newValue }
    }

    var body: some View {
        PreviewWindowBody(lift: lift, stretch: stretch, unfold: unfold, progress: progress, folding: folding,
                          mark: mark, items: items, palette: palette, geometry: geometry, fadeRate: fadeRate,
                          unfoldStagger: unfoldStagger, foldStagger: foldStagger, solid: solid, markSpring: markSpring)
    }
}

struct PreviewWindowBody: View, Animatable {
    let lift: CGFloat
    var stretch: CGFloat
    let unfold: CGFloat
    let progress: CGFloat
    let folding: Bool
    let mark: CGFloat
    let items: [PreviewItem]
    let palette: StatsPalette
    let geometry: PreviewGeometry
    let fadeRate: Double
    let unfoldStagger: Double
    let foldStagger: Double
    let solid: Bool
    let markSpring: Animation?

    nonisolated var animatableData: CGFloat {
        get { stretch }
        set { stretch = newValue }
    }

    var body: some View {
        let g = geometry
        let shape = CapsuleAt(rect: g.windowRect(lift: lift, stretch: stretch, folding: folding, mark: mark))
        ZStack(alignment: .topLeading) {
            // the minimised scroll bar and its position mark; they fade as the bar lifts
            ZStack(alignment: .topLeading) {
                Capsule()
                    .fill(palette.primary.opacity(0.16))
                    .frame(width: g.vertical ? 4 : g.spineLength, height: g.vertical ? g.spineLength : 4)
                    .position(g.spineCenter)
                Capsule()
                    .fill(palette.brand)
                    .frame(width: g.vertical ? 4 : g.markLength, height: g.vertical ? g.markLength : 4)
                    .position(g.vertical
                              ? CGPoint(x: g.spineCenter.x, y: g.spineCenter.y + g.markOffset(mark))
                              : CGPoint(x: g.spineCenter.x + g.markOffset(mark), y: g.spineCenter.y))
                    .animation(markSpring, value: mark)
            }
            .opacity(Double(max(0, 1 - lift * 1.4)))

            // the window: clear Liquid Glass that ramps up with the lift, and the list inside it
            ZStack(alignment: .topLeading) {
                glass(shape)
                UnfoldTrack(unfold: unfold, progress: progress, folding: folding, items: items, palette: palette,
                            geometry: g, fadeRate: fadeRate, unfoldStagger: unfoldStagger, foldStagger: foldStagger)
                    .position(g.windowCenter)
            }
            .frame(width: g.size.width, height: g.size.height)
            .clipShape(shape)
            .opacity(Double(min(1, lift * 1.25)))
        }
        .frame(width: g.size.width, height: g.size.height, alignment: .topLeading)
    }

    @ViewBuilder
    private func glass(_ shape: CapsuleAt) -> some View {
        if solid {
            shape.fill(palette.raised)
                .overlay(shape.stroke(palette.glassEdge, lineWidth: 1))
        } else if #available(iOS 26.0, macOS 26.0, *) {
            // Clear, untinted: the cards show through it (the frosted .regular
            // glass with a tint read as frosted).
            Color.clear
                .glassEffect(.clear, in: shape)
                .overlay(shape.stroke(palette.glassEdge, lineWidth: 1))
        } else {
            shape.fill(.ultraThinMaterial)
                .overlay(shape.fill(palette.glassFill))
                .overlay(shape.stroke(palette.glassEdge, lineWidth: 1))
        }
    }
}

/// Unfolds the neighbours from behind the rim on one spring, with a stagger read off it:
/// nearest first as it opens, furthest first as it folds.
struct UnfoldTrack: View, Animatable {
    var unfold: CGFloat
    let progress: CGFloat
    let folding: Bool
    let items: [PreviewItem]
    let palette: StatsPalette
    let geometry: PreviewGeometry
    let fadeRate: Double
    let unfoldStagger: Double
    let foldStagger: Double

    nonisolated var animatableData: CGFloat {
        get { unfold }
        set { unfold = newValue }
    }

    var body: some View {
        PreviewTrack(progress: progress, unfold: unfold, folding: folding, items: items, palette: palette,
                     geometry: geometry, fadeRate: fadeRate, stagger: folding ? foldStagger : unfoldStagger)
    }
}

/// The list, tracking the cards 1:1: offset = progress × pitch. Opacity falls with distance
/// from the rim and toward the window's ends; a card passing under the rim swells to its size.
struct PreviewTrack: View, Animatable {
    var progress: CGFloat
    let unfold: CGFloat
    let folding: Bool
    let items: [PreviewItem]
    let palette: StatsPalette
    let geometry: PreviewGeometry
    let fadeRate: Double
    let stagger: Double

    nonisolated var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    var body: some View {
        let g = geometry
        let reach = 1.5 + (g.length / 2 + g.along / 2 - g.firstOffset) / g.pitch
        let lo = max(0, Int((progress - reach).rounded(.down)))
        let hi = min(items.count - 1, Int((progress + reach).rounded(.up)))
        ZStack {
            if lo <= hi {
                ForEach(lo...hi, id: \.self) { k in
                    item(k)
                }
            }
        }
        .frame(width: g.trackSize.width, height: g.trackSize.height)
    }

    private func item(_ k: Int) -> some View {
        let g = geometry
        let x = CGFloat(k) - progress
        let d = abs(x)
        let shown = reveal(d)
        let along = g.position(x)
        let offset = g.sign * along * shown
        let edge = min(max((g.length / 2 - abs(along) - g.along / 2 + 14) / g.fadeEdge, 0), 1)
        let opacity = pow(fadeRate, Double(d)) * Double(edge) * Double(min(1, shown))
        let border = Double(min(1, d)) * 0.5 * pow(0.76, Double(max(0, d - 1)))
        let swell = 1 + (g.rimScale - 1) * min(max(1 - d * 2, 0), 1)
        return Thumb(item: items[k], palette: palette, size: g.thumb, radius: g.thumbRadius)
            .overlay(
                RoundedRectangle(cornerRadius: g.thumbRadius, style: .continuous)
                    .strokeBorder(palette.primary.opacity(border), lineWidth: 1)
            )
            .scaleEffect(swell)
            .opacity(opacity)
            .offset(x: g.vertical ? 0 : offset, y: g.vertical ? offset : 0)
    }

    /// 0 hidden behind the rim … 1 in place; the spring's overshoot carries through.
    private func reveal(_ d: CGFloat) -> CGFloat {
        let deepest: CGFloat = 6
        let step = CGFloat(stagger / 0.3)
        let order = folding ? deepest - min(d, deepest) : max(d - 1, 0)
        let span = max(0.25, 1 - step * (deepest - 1))
        let base = min(max((unfold - step * order) / span, 0), 1)
        return base + max(0, unfold - 1)
    }
}

/// A card at thumbnail size: its snapshot, or a stand-in while the snapshot renders.
struct Thumb: View {
    let item: PreviewItem
    let palette: StatsPalette
    let size: CGSize
    let radius: CGFloat

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: radius, style: .continuous)
        ZStack {
            if let image = item.image {
                image.resizable().interpolation(.medium).antialiased(true)
            } else {
                shape.fill(palette.card)
                    .overlay(alignment: .topLeading) {
                        Capsule().fill(item.roles.solid)
                            .frame(width: size.width * 0.3, height: max(size.height * 0.02, 1.5))
                            .padding(size.width * 0.12)
                    }
            }
        }
        .frame(width: size.width, height: size.height)
        .clipShape(shape)
    }
}

/// The rim: a fixed silver glass frame at the window's centre holding the current card at
/// the rim's magnification. The list passes through it as through a lens; its clear glass
/// bends the edges, so the card reads magnified.
struct RimLens: View, Animatable {
    var progress: CGFloat
    let items: [PreviewItem]
    let palette: StatsPalette
    let geometry: PreviewGeometry
    let refract: Bool

    nonisolated var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    var body: some View {
        let g = geometry
        let shape = RoundedRectangle(cornerRadius: g.rimRadius, style: .continuous)
        let pitch = g.rimAlong + g.gap * g.rimScale
        let lo = max(0, Int((progress - 1.2).rounded(.down)))
        let hi = min(items.count - 1, Int((progress + 1.2).rounded(.up)))
        ZStack {
            palette.card
            if lo <= hi {
                ForEach(lo...hi, id: \.self) { k in
                    let a = g.sign * (CGFloat(k) - progress) * pitch
                    Thumb(item: items[k], palette: palette, size: g.rim, radius: g.rimRadius)
                        .offset(x: g.vertical ? 0 : a, y: g.vertical ? a : 0)
                }
            }
            // the lens: a touch darker toward the rim, a specular sweep across the top, so
            // the magnified card reads as seen through curved glass
            if refract {
                RadialGradient(colors: [.clear, .black.opacity(palette.dark ? 0.26 : 0.1)], center: .center,
                               startRadius: min(g.rim.width, g.rim.height) * 0.32,
                               endRadius: max(g.rim.width, g.rim.height) * 0.62)
                LinearGradient(colors: [.white.opacity(palette.dark ? 0.14 : 0.32), .white.opacity(0)],
                               startPoint: .topLeading, endPoint: UnitPoint(x: 0.62, y: 0.42))
            }
        }
        .frame(width: g.rim.width, height: g.rim.height)
        .clipShape(shape)
        .overlay { shape.strokeBorder(Color.black.opacity(palette.dark ? 0.45 : 0.16), lineWidth: 0.5) }
        .padding(3)
        .overlay {
            RoundedRectangle(cornerRadius: g.rimRadius + 3, style: .continuous)
                .strokeBorder(silver, lineWidth: 3)
        }
        .padding(1)
        .overlay {
            RoundedRectangle(cornerRadius: g.rimRadius + 4, style: .continuous)
                .strokeBorder(palette.glassEdge, lineWidth: 1)
        }
        .compositingGroup()
        .shadow(color: .black.opacity(palette.dark ? 0.5 : 0.18), radius: 5, x: 0, y: 3)
    }

    private var silver: LinearGradient {
        let hi = palette.glassRim
        let lo = palette.dark ? Color(hex: 0x8E8E96) : Color(hex: 0xC9C9D0)
        let mid = palette.dark ? Color.white.opacity(0.6) : Color(hex: 0xEDEDF1)
        return LinearGradient(colors: [hi, lo, mid, hi, lo], startPoint: .topLeading, endPoint: .bottomTrailing)
    }

}

// MARK: - Card

/// One anatomy for every card, whatever its tint: header (icon and name in the label tint,
/// range and chevron muted), a rounded headline with a small unit, the change pill, the chart,
/// the footer tray.
struct StatCardView: View {
    let card: StatCard
    let roles: TintRoles
    let palette: StatsPalette
    let tuning: StatsScroll.Tuning
    var axis: StatsScroll.PagingAxis = .vertical
    var arrived = true
    var interactive = true
    var arbiter: StatsGestureArbiter?

    @State private var pick: ChartPick?
    @ScaledMetric(relativeTo: .largeTitle) private var figureSize: CGFloat = 58
    @ScaledMetric(relativeTo: .headline) private var nameSize: CGFloat = 15
    @ScaledMetric(relativeTo: .subheadline) private var smallSize: CGFloat = 13
    @ScaledMetric(relativeTo: .body) private var unitSize: CGFloat = 17
    @ScaledMetric(relativeTo: .callout) private var footValueSize: CGFloat = 16
    @ScaledMetric(relativeTo: .caption) private var footLabelSize: CGFloat = 12
    @ScaledMetric(relativeTo: .body) private var padding: CGFloat = 22

    private var select: Animation? { .spring(response: tuning.selectResponse, dampingFraction: tuning.selectDamping) }

    private var context: ChartContext {
        ChartContext(roles: roles, palette: palette, tuning: tuning, arrived: arrived, interactive: interactive,
                     pagingAxis: axis, arbiter: arbiter)
    }

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 30, style: .continuous)
        let readout = tuning.heroReadout ? pick.flatMap { card.chart.readout($0) } : nil
        VStack(alignment: .leading, spacing: 16) {
            header
            hero(readout)
            GeometryReader { geo in
                ChartView(chart: card.chart, cardID: card.id, title: card.title, ctx: context, size: geo.size,
                          current: pick) { pick = $0 }
                    .equatable()
            }
            footer
        }
        .padding(min(padding, 34))
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background { glow }
        .clipShape(shape)
        .overlay { shape.strokeBorder(palette.hairline, lineWidth: 1) }
        .overlay {
            if palette.dark {
                shape.strokeBorder(LinearGradient(colors: [.white.opacity(0.09), .white.opacity(0)],
                                                  startPoint: .top, endPoint: UnitPoint(x: 0.5, y: 0.06)), lineWidth: 1)
            }
        }
        .background {
            // the two-layer shadow, flattened once into a texture so a moving card never
            // re-blurs it
            if !palette.dark {
                GeometryReader { geo in
                    shape.fill(palette.card)
                        .shadow(color: .black.opacity(0.04), radius: 1, x: 0, y: 1)
                        .shadow(color: .black.opacity(0.06), radius: 16, x: 0, y: 12)
                        .frame(width: geo.size.width, height: geo.size.height)
                        .padding(48)
                        .drawingGroup()
                        .padding(-48)
                }
            }
        }
        .onChange(of: interactive) { _, now in if !now { pick = nil } }
        .accessibilityElement(children: .contain)
    }

    /// The card's tint as a soft glow top right: the same placement and strength on every card.
    /// A radial gradient with a blurred disc's falloff, so it costs no filter pass.
    private var glow: some View {
        let a = palette.dark ? 0.16 : 0.1
        let falloff = Gradient(stops: [
            .init(color: roles.base.opacity(a), location: 0),
            .init(color: roles.base.opacity(a * 0.86), location: 0.3),
            .init(color: roles.base.opacity(a * 0.5), location: 0.59),
            .init(color: roles.base.opacity(a * 0.14), location: 0.82),
            .init(color: roles.base.opacity(0), location: 1),
        ])
        return GeometryReader { geo in
            ZStack(alignment: .topLeading) {
                palette.card
                RadialGradient(gradient: falloff, center: .center, startRadius: 0, endRadius: 270)
                    .frame(width: 540, height: 540)
                    .offset(x: geo.size.width - 30 - 270, y: -55 - 270)
            }
        }
    }

    private var header: some View {
        HStack(spacing: 8) {
            HStack(spacing: 7) {
                Image(systemName: card.symbol)
                    .font(.system(size: nameSize, weight: .semibold))
                Text(card.title)
                    .font(.rounded(nameSize, .semibold))
            }
            .foregroundStyle(roles.label)
            Spacer(minLength: 8)
            HStack(spacing: 3) {
                Text(card.context)
                    .font(.rounded(smallSize, .medium))
                Image(systemName: "chevron.right")
                    .font(.system(size: smallSize * 0.82, weight: .bold))
            }
            .foregroundStyle(palette.muted)
        }
        .lineLimit(1)
        .accessibilityElement(children: .combine)
    }

    private func hero(_ readout: StatCard.Readout?) -> some View {
        let value = readout?.value ?? (arrived ? card.value : rolled(card.value))
        let unit = readout?.unit ?? card.unit
        let numbers: Animation? = arrived ? .spring(response: tuning.numberResponse, dampingFraction: 1) : nil
        return VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 5) {
                figure(value)
                    .contentTransition(.numericText())
                    .animation(numbers, value: arrived)
                Text(unit)
                    .font(.rounded(unitSize, .semibold))
                    .foregroundStyle(palette.muted)
                    .contentTransition(.opacity)
            }
            .lineLimit(1)
            .minimumScaleFactor(0.6)
            ZStack(alignment: .leading) {
                // the change row lifts away as the selection's context rises into its place
                change
                    .offset(y: readout == nil ? 0 : -8)
                    .opacity(readout == nil ? 1 : 0)
                Text(readout?.context ?? " ")
                    .font(.rounded(smallSize, .medium))
                    .foregroundStyle(palette.secondary)
                    .lineLimit(1)
                    .contentTransition(.opacity)
                    .offset(y: readout == nil ? 8 : 0)
                    .opacity(readout == nil ? 0 : 1)
            }
            .frame(height: 24, alignment: .leading)
        }
        .animation(select, value: readout)
        .accessibilityElement(children: .combine)
    }

    /// The change pill pops in after the headline rolls.
    private var change: some View {
        let good = card.change.tone == .good
        let pop: Animation? = arrived
            ? .spring(response: tuning.marksResponse, dampingFraction: tuning.marksDamping).delay(tuning.pillDelay) : nil
        return HStack(spacing: 8) {
            HStack(spacing: 3) {
                if let direction = card.change.direction {
                    Image(systemName: direction == .up ? "arrow.up" : "arrow.down")
                        .font(.system(size: smallSize * 0.8, weight: .bold))
                }
                Text(card.change.text)
                    .font(.rounded(smallSize, .semibold))
                    .fixedSize()
            }
            .foregroundStyle(good ? palette.good : palette.secondary)
            .padding(.leading, card.change.direction == nil ? 9 : 6)
            .padding(.trailing, 9)
            .padding(.vertical, 3)
            .background(Capsule().fill(good ? palette.goodTint : palette.raised))
            .scaleEffect(arrived ? 1 : 0.8, anchor: .leading)
            .opacity(arrived ? 1 : 0)
            .animation(pop, value: arrived)
            if !card.change.note.isEmpty {
                Text(card.change.note)
                    .font(.rounded(smallSize, .medium))
                    .foregroundStyle(palette.muted)
            }
        }
        .lineLimit(1)
    }

    private var footer: some View {
        HStack(spacing: 0) {
            ForEach(card.footer.indices, id: \.self) { i in
                if i > 0 {
                    Rectangle().fill(palette.hairline).frame(width: 1, height: 32)
                }
                VStack(alignment: .leading, spacing: 3) {
                    Text(card.footer[i].label)
                        .font(.rounded(footLabelSize, .medium))
                        .foregroundStyle(palette.muted)
                        .minimumScaleFactor(0.8)
                    Text(card.footer[i].value)
                        .font(.rounded(footValueSize, .semibold))
                        .foregroundStyle(palette.primary)
                        .minimumScaleFactor(0.7)
                }
                .lineLimit(1)
                .padding(.leading, i > 0 ? 12 : 0)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityElement(children: .combine)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 14)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(palette.inset))
    }

    /// The headline in rounded bold; letters (h, m) drop to half size in the muted ink.
    private func figure(_ s: String) -> Text {
        var out = Text(verbatim: "")
        var run = ""
        var letters = false
        func flush() {
            guard !run.isEmpty else { return }
            let part = letters
                ? Text(verbatim: run).font(.rounded(figureSize * 0.48, .bold)).foregroundStyle(palette.muted)
                : Text(verbatim: run).font(.rounded(figureSize, .bold)).foregroundStyle(palette.primary).tracking(-figureSize * 0.025)
            out = Text("\(out)\(part)")
            run = ""
        }
        for ch in s {
            let isLetter = ch.isLetter && ch.isLowercase
            if isLetter != letters { flush() }
            letters = isLetter
            run.append(ch)
        }
        flush()
        return out
    }

    /// The headline before it rolls in: the same shape, every digit at zero.
    private func rolled(_ s: String) -> String {
        String(s.map { $0.isNumber ? "0" : $0 })
    }
}

// MARK: - Chart plumbing

struct ChartPick: Hashable, Sendable {
    /// 0 for the chart's main marks; 1 for its second set (legend, parts, strip, history).
    var group: Int
    var index: Int
}

struct ChartContext: Equatable {
    let roles: TintRoles
    let palette: StatsPalette
    let tuning: StatsScroll.Tuning
    let arrived: Bool
    let interactive: Bool
    let pagingAxis: StatsScroll.PagingAxis
    let arbiter: StatsGestureArbiter?

    static func == (a: ChartContext, b: ChartContext) -> Bool {
        a.roles == b.roles && a.palette == b.palette && a.tuning == b.tuning && a.arrived == b.arrived
            && a.interactive == b.interactive && a.pagingAxis == b.pagingAxis && a.arbiter === b.arbiter
    }

    /// Optional on purpose: ProKinetic Tuner wraps animations in a slow-motion helper with an
    /// `Animation` and an `Animation?` overload, and only an optional argument picks one.
    var select: Animation? { .spring(response: tuning.selectResponse, dampingFraction: tuning.selectDamping) }

    /// A mark's arrival: marks spring, after the chart delay, staggered by `i × step`.
    func mark(_ i: Int, step: Double = 1) -> Animation? {
        guard arrived else { return nil }
        return .spring(response: tuning.marksResponse, dampingFraction: tuning.marksDamping)
            .delay(tuning.chartDelay + Double(i) * tuning.markStagger * step)
    }

    /// Lines drawing on, slices sweeping.
    func sweep(_ i: Int = 0) -> Animation? {
        guard arrived else { return nil }
        return .spring(response: tuning.sweepResponse, dampingFraction: tuning.sweepDamping)
            .delay(tuning.chartDelay + Double(i) * tuning.markStagger)
    }

    /// Callouts pop in last.
    var callout: Animation? {
        guard arrived else { return nil }
        return .spring(response: tuning.marksResponse, dampingFraction: tuning.marksDamping).delay(tuning.calloutDelay)
    }

    /// The opacity of a mark while another is selected.
    func dim(_ selected: Int?, _ i: Int, floor: Double = 0) -> Double {
        guard let selected, selected != i else { return 1 }
        return max(tuning.dimOpacity, floor)
    }
}

/// The chart surface: draws the card's chart, owns its gestures and its VoiceOver reading.
/// Equatable, so paging (which moves the card every frame) never redraws the marks.
struct ChartView: View, Equatable {
    let chart: StatChart
    let cardID: String
    let title: String
    let ctx: ChartContext
    let size: CGSize
    let current: ChartPick?
    let setPick: (ChartPick?) -> Void

    nonisolated static func == (a: ChartView, b: ChartView) -> Bool {
        a.cardID == b.cardID && a.ctx == b.ctx && a.size == b.size && a.current == b.current
    }

    var body: some View {
        let chart = self.chart
        let size = self.size
        surface
            .frame(width: size.width, height: size.height, alignment: .topLeading)
            .contentShape(Rectangle())
            .modifier(ChartGesture(ctx: ctx, current: current, hit: { chart.hit($0, in: size) }, setPick: setPick))
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(Text("\(title) chart"))
            .accessibilityValue(Text(current.flatMap { chart.readout($0)?.spoken } ?? chart.summary))
            .accessibilityHint(Text("Swipe up or down to read each value"))
            .accessibilityAdjustableAction { direction in adjust(direction) }
    }

    @ViewBuilder
    private var surface: some View {
        switch chart {
        case .bars(let d): BarsChart(data: d, ctx: ctx, size: size, pick: current)
        case .line(let d): LineChart(data: d, ctx: ctx, size: size, pick: current)
        case .sleep(let d): SleepChart(data: d, ctx: ctx, size: size, pick: current)
        case .gauge(let d): GaugeChart(data: d, ctx: ctx, size: size, pick: current)
        case .donut(let d): DonutChart(data: d, ctx: ctx, size: size, pick: current)
        case .heat(let d): HeatChart(data: d, ctx: ctx, size: size, pick: current)
        case .hbars(let d): HBarsChart(data: d, ctx: ctx, size: size, pick: current)
        case .lollipop(let d): LollipopChart(data: d, ctx: ctx, size: size, pick: current)
        case .trend(let d): TrendChart(data: d, ctx: ctx, size: size, pick: current)
        case .range(let d): RangeChart(data: d, ctx: ctx, size: size, pick: current)
        case .waffle(let d): WaffleChart(data: d, ctx: ctx, size: size, pick: current)
        case .bullet(let d): BulletChart(data: d, ctx: ctx, size: size, pick: current)
        }
    }

    private func adjust(_ direction: AccessibilityAdjustmentDirection) {
        let group = chart.spokenGroup
        let count = chart.count(group: group)
        guard count > 0 else { return }
        let now = current?.group == group ? current?.index : nil
        switch direction {
        case .increment: setPick(ChartPick(group: group, index: min((now ?? -1) + 1, count - 1)))
        case .decrement: setPick(ChartPick(group: group, index: max((now ?? count) - 1, 0)))
        @unknown default: break
        }
    }
}

/// Tap to select (tap again to clear); touch and hold, then drag, to scrub. A drag across the
/// paging direction scrubs at once; one along it belongs to the pager unless the hold came
/// first. The selection lingers, then lets go.
struct ChartGesture: ViewModifier {
    let ctx: ChartContext
    let current: ChartPick?
    let hit: (CGPoint) -> ChartPick?
    let setPick: (ChartPick?) -> Void

    @State private var touching = false
    @State private var scrubbing = false
    @State private var decided = false
    @State private var latest: CGPoint = .zero
    @State private var lastSent: ChartPick?
    @State private var hold: Task<Void, Never>?
    @State private var linger: Task<Void, Never>?
    @State private var ticks = 0
    @GestureState private var held = false

    func body(content: Content) -> some View {
        content
            .gesture(drag, including: ctx.interactive ? .all : .subviews)
            .onChange(of: held) { _, now in if !now { cancelled() } }
            .sensoryFeedback(trigger: ticks) { _, _ in ctx.tuning.haptics ? .selection : nil }
            .onChange(of: current) { _, now in lastSent = now }
    }

    private var drag: some Gesture {
        DragGesture(minimumDistance: 0)
            .updating($held) { _, h, _ in h = true }
            .onChanged { changed($0) }
            .onEnded { ended($0) }
    }

    /// A cancelled touch skips onEnded: let go of the claim, keep a scrub's selection.
    private func cancelled() {
        Task { @MainActor in
            guard touching else { return }
            hold?.cancel()
            touching = false
            decided = false
            if let a = ctx.arbiter, a.owner == .chart { a.reset() }
            if scrubbing {
                scrubbing = false
                scheduleLinger()
            }
        }
    }

    private func changed(_ value: DragGesture.Value) {
        latest = value.location
        if !touching {
            touching = true
            scrubbing = false
            decided = false
            linger?.cancel()
            if let a = ctx.arbiter, a.owner != .none, !a.pagerActive { a.reset() }
            let wait = ctx.tuning.holdDuration
            hold = Task { @MainActor in
                try? await Task.sleep(for: .seconds(wait))
                guard !Task.isCancelled, touching, !decided else { return }
                if let a = ctx.arbiter {
                    guard a.owner == .none else { return }
                    a.owner = .chart
                }
                decided = true
                scrubbing = true
                send(hit(latest))
            }
            return
        }
        if scrubbing {
            send(hit(value.location))
            return
        }
        guard !decided else { return }
        let t = value.translation
        guard max(abs(t.width), abs(t.height)) > 8 else { return }
        decided = true
        hold?.cancel()
        let along = ctx.pagingAxis == .vertical ? abs(t.height) : abs(t.width)
        let across = ctx.pagingAxis == .vertical ? abs(t.width) : abs(t.height)
        guard let a = ctx.arbiter else {
            scrubbing = true
            send(hit(value.location))
            return
        }
        guard a.owner == .none else { return }
        if across > along {
            a.owner = .chart
            scrubbing = true
            send(hit(value.location))
        } else {
            a.owner = .pager
        }
    }

    private func ended(_ value: DragGesture.Value) {
        hold?.cancel()
        let wasScrubbing = scrubbing
        let wasDecided = decided
        touching = false
        scrubbing = false
        decided = false
        if let a = ctx.arbiter {
            if a.owner == .chart || (a.owner == .pager && !a.pagerActive) { a.reset() }
        }
        if wasScrubbing {
            scheduleLinger()
            return
        }
        let t = value.translation
        guard !wasDecided, max(abs(t.width), abs(t.height)) <= 8 else { return }
        let target = hit(value.location)
        if target == nil || target == current {
            lastSent = nil
            setPick(nil)
        } else {
            send(target)
            scheduleLinger()
        }
    }

    private func send(_ p: ChartPick?) {
        guard let p, p != lastSent else { return }
        lastSent = p
        setPick(p)
        ticks += 1
    }

    private func scheduleLinger() {
        linger?.cancel()
        let wait = ctx.tuning.linger
        linger = Task { @MainActor in
            try? await Task.sleep(for: .seconds(wait))
            guard !Task.isCancelled else { return }
            lastSent = nil
            setPick(nil)
        }
    }
}

// MARK: - Chart parts

extension Font {
    static func rounded(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }
}

extension View {
    /// Places the view so its `alignment` point sits at `point` in a top-leading chart space.
    func pin(_ point: CGPoint, _ alignment: Alignment) -> some View {
        fixedSize()
            .frame(width: 0, height: 0, alignment: alignment)
            .offset(x: point.x, y: point.y)
    }
}

/// A width estimate for SF Rounded at `size`, for layout that can't measure.
func textWidth(_ s: String, _ size: CGFloat) -> CGFloat { CGFloat(s.count) * size * 0.58 }

/// The room a reference label takes at the trailing end of the plot.
func refGutter(_ label: String) -> CGFloat { textWidth(label, 11) + 14 + 10 }

/// Keeps a callout of `text` inside the chart.
func calloutX(_ x: CGFloat, _ text: String, _ width: CGFloat) -> CGFloat {
    let half = (textWidth(text, 11) + 16) / 2
    return min(max(x, half), max(width - half, half))
}

enum TickAlign: Sendable {
    case leading, center, trailing

    var top: Alignment {
        switch self {
        case .leading: .topLeading
        case .center: .top
        case .trailing: .topTrailing
        }
    }
}

struct TickText: View {
    let text: String
    let color: Color
    var weight: Font.Weight = .medium

    init(_ text: String, _ color: Color, weight: Font.Weight = .medium) {
        self.text = text
        self.color = color
        self.weight = weight
    }

    var body: some View {
        Text(text)
            .font(.rounded(11, weight))
            .foregroundStyle(color)
            .lineLimit(1)
    }
}

/// One callout style for every chart: the solid tint, ink text.
struct ChartCallout: View {
    let text: String
    let roles: TintRoles

    var body: some View {
        Text(text)
            .font(.rounded(11, .semibold))
            .foregroundStyle(roles.ink)
            .monospacedDigit()
            .contentTransition(.numericText())
            .lineLimit(1)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(Capsule().fill(roles.solid))
    }
}

/// A labelled reference line: a hairline in the strong line colour, its label a pill at the
/// trailing end that reserves the plot's gutter.
struct RefLine: View {
    let y: CGFloat
    let width: CGFloat
    let label: String
    let palette: StatsPalette

    var body: some View {
        let tag = textWidth(label, 11) + 14
        ZStack(alignment: .topLeading) {
            Rectangle()
                .fill(palette.strong)
                .frame(width: max(width - tag - 6, 0), height: 1)
                .offset(y: y.rounded())
            Text(label)
                .font(.rounded(11, .semibold))
                .foregroundStyle(palette.muted)
                .lineLimit(1)
                .padding(.horizontal, 7)
                .padding(.vertical, 2)
                .background(Capsule().fill(palette.card))
                .overlay(Capsule().strokeBorder(palette.strong, lineWidth: 1))
                .pin(CGPoint(x: width, y: y), .trailing)
        }
    }
}

/// A dot ringed in the card colour.
struct RingDot: View {
    let diameter: CGFloat
    let fill: Color
    let ring: Color

    var body: some View {
        Circle()
            .fill(fill)
            .frame(width: diameter, height: diameter)
            .padding(2)
            .background(Circle().fill(ring))
    }
}

/// Dot and label on a raised capsule.
struct LegendPill: View {
    let label: String
    let color: Color
    let palette: StatsPalette
    var on = true

    nonisolated static func width(_ label: String) -> CGFloat { 7 + 7 + 5 + textWidth(label, 11) + 8 }

    var body: some View {
        HStack(spacing: 5) {
            Circle().fill(color).frame(width: 7, height: 7)
            Text(label)
                .font(.rounded(11, .medium))
                .foregroundStyle(on ? palette.primary : palette.secondary)
                .lineLimit(1)
        }
        .padding(.leading, 7)
        .padding(.trailing, 8)
        .padding(.vertical, 3)
        .background(Capsule().fill(palette.raised))
    }
}

/// Callouts and dots pop in last.
struct Arrive: ViewModifier {
    let ctx: ChartContext
    var anchor: UnitPoint = .center

    func body(content: Content) -> some View {
        content
            .scaleEffect(ctx.arrived ? 1 : 0.6, anchor: anchor)
            .opacity(ctx.arrived ? 1 : 0)
            .animation(ctx.callout, value: ctx.arrived)
    }
}

extension Path {
    /// Catmull-Rom through the points, as cubic Béziers.
    mutating func addSmooth(_ pts: [CGPoint], join: Bool = false) {
        guard let first = pts.first else { return }
        if join { addLine(to: first) } else { move(to: first) }
        guard pts.count > 1 else { return }
        for i in 0..<(pts.count - 1) {
            let p0 = pts[max(i - 1, 0)], p1 = pts[i], p2 = pts[i + 1], p3 = pts[min(i + 2, pts.count - 1)]
            let c1 = CGPoint(x: p1.x + (p2.x - p0.x) / 6, y: p1.y + (p2.y - p0.y) / 6)
            let c2 = CGPoint(x: p2.x - (p3.x - p1.x) / 6, y: p2.y - (p3.y - p1.y) / 6)
            addCurve(to: p2, control1: c1, control2: c2)
        }
    }
}

struct SmoothShape: Shape {
    let points: [CGPoint]

    func path(in _: CGRect) -> Path {
        var p = Path()
        p.addSmooth(points)
        return p
    }
}

/// The band between two smooth curves.
struct BandShape: Shape {
    let upper: [CGPoint]
    let lower: [CGPoint]

    func path(in _: CGRect) -> Path {
        var p = Path()
        p.addSmooth(upper)
        p.addSmooth(lower.reversed(), join: true)
        p.closeSubpath()
        return p
    }
}

/// The area under a smooth curve, down to `base`.
struct AreaShape: Shape {
    let points: [CGPoint]
    let base: CGFloat

    func path(in _: CGRect) -> Path {
        var p = Path()
        p.addSmooth(points)
        if let last = points.last, let first = points.first {
            p.addLine(to: CGPoint(x: last.x, y: base))
            p.addLine(to: CGPoint(x: first.x, y: base))
        }
        p.closeSubpath()
        return p
    }
}

/// An annular sector with a gap at each end, inset by `corner` so a round-joined stroke of
/// twice that width gives it rounded corners at its true size. Radii and angles animate.
struct RingSector: Shape {
    var center: CGPoint
    var outer: CGFloat
    var inner: CGFloat
    var start: Double
    var end: Double
    let gap: CGFloat
    let corner: CGFloat

    var animatableData: AnimatablePair<AnimatablePair<CGFloat, CGFloat>, AnimatablePair<Double, Double>> {
        get { AnimatablePair(AnimatablePair(outer, inner), AnimatablePair(start, end)) }
        set {
            outer = newValue.first.first
            inner = newValue.first.second
            start = newValue.second.first
            end = newValue.second.second
        }
    }

    func path(in _: CGRect) -> Path {
        let ro = outer - corner, ri = inner + corner
        guard ro > ri, ri > 0 else { return Path() }
        let degrees = 180 / Double.pi
        let go = Double((gap / 2 + corner) / ro) * degrees
        let gi = Double((gap / 2 + corner) / ri) * degrees
        let a0o = start + go, a1o = end - go, a0i = start + gi, a1i = end - gi
        guard a1o > a0o, a1i > a0i else { return Path() }
        var p = Path()
        p.addArc(center: center, radius: ro, startAngle: .degrees(a0o), endAngle: .degrees(a1o), clockwise: false)
        p.addArc(center: center, radius: ri, startAngle: .degrees(a1i), endAngle: .degrees(a0i), clockwise: true)
        p.closeSubpath()
        return p
    }
}

struct RoundedSector: View {
    let sector: RingSector
    let color: Color

    var body: some View {
        sector.fill(color)
            .overlay(sector.stroke(color, style: StrokeStyle(lineWidth: sector.corner * 2, lineJoin: .round)))
    }
}

// MARK: - Charts
//
// One presentation system for every chart, whatever its colour: the key value in the card's
// solid tint, its context in the soft tint, fills in the wash; almost no axes (a baseline or
// one labelled reference line, start and end labels); capsule marks with clean gaps, 2.5 pt
// lines, dots ringed in the card colour; one callout style; legend pills for multiple series.

/// Bars rise from the baseline; tap or scrub a day.
struct BarsChart: View {
    let data: StatChart.Bars
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let top: CGFloat = 30
        let plot: CGFloat
        let slot: CGFloat
        let bar: CGFloat
        let maxValue: CGFloat
        let count: Int

        init(_ d: StatChart.Bars, _ size: CGSize) {
            plot = max(size.height - 52, 20)
            count = max(d.values.count, 1)
            slot = (size.width - (d.goal == nil ? 0 : refGutter(d.goalLabel))) / CGFloat(count)
            bar = min(22, (slot * 0.5).rounded())
            maxValue = CGFloat(max(d.maxValue, 1))
        }

        var base: CGFloat { top + plot }
        func y(_ v: Double) -> CGFloat { top + plot * (1 - CGFloat(v) / maxValue) }
        func x(_ i: Int) -> CGFloat { (slot * CGFloat(i) + (slot - bar) / 2).rounded() }
        func center(_ i: Int) -> CGFloat { x(i) + bar / 2 }
        func hit(_ p: CGPoint) -> ChartPick? { ChartPick(group: 0, index: clampIndex(Int(p.x / slot), count)) }
    }

    var body: some View {
        let g = Geo(data, size)
        let r = ctx.roles, p = ctx.palette
        let best = data.values.indices.max { data.values[$0] < data.values[$1] } ?? 0
        let sel = pick?.index
        let hi = sel ?? best
        let label = grouped(data.values[hi])
        ZStack(alignment: .topLeading) {
            if let goal = data.goal {
                RefLine(y: g.y(goal), width: size.width, label: data.goalLabel, palette: p)
            }
            ForEach(data.values.indices, id: \.self) { i in
                let h = ctx.arrived ? g.base - g.y(data.values[i]) : 0
                Capsule()
                    .fill(i == hi ? r.solid : r.soft)
                    .frame(width: g.bar, height: max(h, 0.5))
                    .offset(x: g.x(i), y: g.base - h)
                    .opacity(ctx.dim(sel, i))
                    .animation(ctx.mark(i), value: ctx.arrived)
                TickText(data.labels[i], i == hi ? p.primary : p.muted, weight: i == hi ? .semibold : .medium)
                    .pin(CGPoint(x: g.center(i), y: g.base + 8), .top)
            }
            ChartCallout(text: label, roles: r)
                .pin(CGPoint(x: calloutX(g.center(hi), label, size.width), y: g.y(data.values[hi]) - 16), .center)
                .modifier(Arrive(ctx: ctx, anchor: .bottom))
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }
}

/// The line draws on over its range band; scrub for a playhead and a ringed dot.
struct LineChart: View {
    let data: StatChart.Line
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let top: CGFloat = 34
        let plot: CGFloat
        let width: CGFloat
        let lower: Double
        let upper: Double
        let count: Int

        init(_ d: StatChart.Line, _ size: CGSize) {
            plot = max(size.height - 56, 20)
            width = size.width - refGutter(d.referenceLabel)
            lower = d.lower
            upper = d.upper
            count = max(d.values.count, 2)
        }

        var base: CGFloat { top + plot }
        func x(_ i: Double) -> CGFloat { width * CGFloat(i) / CGFloat(count - 1) }
        func y(_ v: Double) -> CGFloat { top + plot * CGFloat(1 - (v - lower) / (upper - lower)) }
        func hit(_ p: CGPoint) -> ChartPick? {
            ChartPick(group: 0, index: clampIndex(Int((p.x / width * CGFloat(count - 1)).rounded()), count))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let r = ctx.roles, p = ctx.palette
        let v = data.values
        let points = v.indices.map { CGPoint(x: g.x(Double($0)), y: g.y(v[$0])) }
        let up = v.indices.map { CGPoint(x: g.x(Double($0)), y: g.y(v[$0] + data.high[$0])) }
        let down = v.indices.map { CGPoint(x: g.x(Double($0)), y: g.y(v[$0] - data.low[$0])) }
        let peak = v.indices.max { v[$0] < v[$1] } ?? 0
        let sel = pick?.index
        let focus = sel ?? peak
        let label = sel == nil ? "\(Int(v[peak])) \(data.unit) · \(data.peakNote)" : "\(Int(v[focus])) \(data.unit)"
        let w = textWidth(label, 11) + 16
        let anchor = sel == nil
            ? CGPoint(x: max(points[peak].x - 10 - w / 2, w / 2), y: points[peak].y)
            : CGPoint(x: calloutX(points[focus].x, label, size.width), y: max(up[focus].y - 14, 10))
        ZStack(alignment: .topLeading) {
            RefLine(y: g.y(data.reference), width: size.width, label: data.referenceLabel, palette: p)
            BandShape(upper: up, lower: down)
                .fill(r.wash)
                .opacity(ctx.arrived ? 1 : 0)
                .animation(ctx.sweep(), value: ctx.arrived)
            SmoothShape(points: points)
                .trim(from: 0, to: ctx.arrived ? 1 : 0)
                .stroke(r.solid, style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))
                .animation(ctx.sweep(), value: ctx.arrived)
            Rectangle()
                .fill(p.strong)
                .frame(width: 1, height: g.plot + 6)
                .offset(x: points[focus].x - 0.5, y: g.top - 6)
                .opacity(sel == nil ? 0 : 1)
            RingDot(diameter: sel == nil ? 9 : 11, fill: r.solid, ring: p.card)
                .pin(points[focus], .center)
                .modifier(Arrive(ctx: ctx))
            ChartCallout(text: label, roles: r)
                .pin(anchor, .center)
                .modifier(Arrive(ctx: ctx))
            ForEach(data.ticks.indices, id: \.self) { t in
                TickText(data.ticks[t].label, p.muted)
                    .pin(CGPoint(x: g.x(data.ticks[t].at), y: g.base + 8), data.ticks[t].align.top)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }
}

/// Stages on four lanes with step connectors, the night's share bar and legend below. Scrub the
/// night for one stretch; tap the share bar or a legend pill to isolate a stage.
struct SleepChart: View {
    let data: StatChart.Sleep
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let gutter: CGFloat = 46
        let top: CGFloat = 4
        let width: CGFloat
        let plot: CGFloat
        let lane: CGFloat
        let bar: CGFloat
        let shareY: CGFloat
        let full: CGFloat
        let total: CGFloat
        let starts: [Double]
        let shares: [CGFloat]
        let lanes: Int
        let pills: [CGFloat]

        init(_ d: StatChart.Sleep, _ size: CGSize) {
            lanes = max(d.stages.count, 1)
            width = size.width - 46
            plot = max(size.height - 104, 40)
            lane = plot / CGFloat(lanes)
            bar = min(16, max(10, (lane * 0.2).rounded()))
            shareY = size.height - 58
            full = size.width
            var s: [Double] = []
            var t = 0.0
            for seg in d.segments {
                s.append(t)
                t += Double(seg.minutes)
            }
            starts = s
            total = CGFloat(max(t, 1))
            shares = d.stages.indices.map { k in
                CGFloat(d.segments.filter { $0.stage == k }.reduce(0) { $0 + $1.minutes })
            }
            pills = d.stages.map { LegendPill.width($0.name) }
        }

        func x(_ t: Double) -> CGFloat { gutter + width * CGFloat(t) / total }
        func laneY(_ k: Int) -> CGFloat { top + lane * (CGFloat(k) + 0.5) }
        var shareSpan: CGFloat { full - 3 * CGFloat(lanes - 1) }
        func shareWidth(_ k: Int) -> CGFloat { shareSpan * shares[k] / total }
        func shareX(_ k: Int) -> CGFloat { (0..<k).reduce(0) { $0 + shareWidth($1) + 3 } }
        func pillX(_ k: Int) -> CGFloat { (0..<k).reduce(0) { $0 + pills[$1] + 6 } }

        func hit(_ p: CGPoint) -> ChartPick? {
            if p.y >= shareY - 6 {
                if p.y <= shareY + 32 {
                    for k in 0..<lanes where p.x < shareX(k) + shareWidth(k) + 1.5 { return ChartPick(group: 1, index: k) }
                    return ChartPick(group: 1, index: lanes - 1)
                }
                for k in 0..<lanes where p.x < pillX(k) + pills[k] + 3 { return ChartPick(group: 1, index: k) }
                return nil
            }
            let t = Double((p.x - gutter) / width * total)
            for i in starts.indices.reversed() where t >= starts[i] { return ChartPick(group: 0, index: i) }
            return ChartPick(group: 0, index: 0)
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette
        let stage: Int? = pick.map { $0.group == 1 ? $0.index : data.segments[clampIndex($0.index, data.segments.count)].stage }
        let picked = pick?.group == 0 ? pick?.index : nil
        let focus = clampIndex(picked ?? 0, data.segments.count)
        let focusSeg = data.segments[focus]
        let focusX = g.x(g.starts[focus] + Double(focusSeg.minutes) / 2)
        let label = "\(data.stages[focusSeg.stage].name) · \(hm(focusSeg.minutes))"
        ZStack(alignment: .topLeading) {
            ForEach(data.stages.indices, id: \.self) { k in
                TickText(data.stages[k].name, stage == k ? p.primary : p.muted, weight: stage == k ? .semibold : .medium)
                    .pin(CGPoint(x: 0, y: g.laneY(k)), .leading)
            }
            ForEach(Array(data.segments.indices.dropFirst()), id: \.self) { i in
                connector(i, g)
            }
            ForEach(data.segments.indices, id: \.self) { i in
                segment(i, g)
            }
            Rectangle()
                .fill(p.strong)
                .frame(width: 1, height: g.plot)
                .offset(x: focusX - 0.5, y: g.top)
                .opacity(picked == nil ? 0 : 1)
            ChartCallout(text: label, roles: ctx.roles)
                .pin(CGPoint(x: calloutX(focusX, label, size.width), y: max(g.laneY(focusSeg.stage) - g.bar / 2 - 14, 10)), .center)
                .opacity(picked == nil ? 0 : 1)
            ForEach(data.stages.indices, id: \.self) { k in
                share(k, g, stage)
            }
            HStack(spacing: 6) {
                ForEach(data.stages.indices, id: \.self) { k in
                    LegendPill(label: data.stages[k].name, color: data.stages[k].tint.color(dark: p.dark), palette: p,
                               on: stage == nil || stage == k)
                        .opacity(ctx.dim(stage, k, floor: 0.5))
                }
            }
            .offset(y: size.height - 20)
            ForEach(data.ticks.indices, id: \.self) { t in
                TickText(data.ticks[t].label, p.muted)
                    .pin(CGPoint(x: g.x(data.ticks[t].at), y: g.top + g.plot + 6), data.ticks[t].align.top)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func isOn(_ i: Int) -> Bool {
        guard let pick else { return true }
        return pick.group == 0 ? pick.index == i : data.segments[i].stage == pick.index
    }

    private func connector(_ i: Int, _ g: Geo) -> some View {
        let a = g.laneY(data.segments[i - 1].stage), b = g.laneY(data.segments[i].stage)
        return Rectangle()
            .fill(ctx.palette.strong)
            .frame(width: 1, height: abs(b - a))
            .offset(x: g.x(g.starts[i]) - 0.5, y: min(a, b))
            .opacity(ctx.arrived ? (pick == nil ? 1 : 0.4) : 0)
            .animation(ctx.mark(i, step: 0.5), value: ctx.arrived)
    }

    private func segment(_ i: Int, _ g: Geo) -> some View {
        let seg = data.segments[i]
        let x0 = g.x(g.starts[i])
        let w = max(4, g.x(g.starts[i] + Double(seg.minutes)) - x0)
        let picked = pick?.group == 0 && pick?.index == i
        return RoundedRectangle(cornerRadius: g.bar / 2, style: .continuous)
            .fill(data.stages[seg.stage].tint.color(dark: ctx.palette.dark))
            .frame(width: ctx.arrived ? w : 0.5, height: g.bar)
            .scaleEffect(x: 1, y: picked ? 1.3 : 1)
            .offset(x: x0, y: g.laneY(seg.stage) - g.bar / 2)
            .opacity(isOn(i) ? 1 : ctx.tuning.dimOpacity)
            .animation(ctx.mark(i, step: 0.5), value: ctx.arrived)
    }

    private func share(_ k: Int, _ g: Geo, _ stage: Int?) -> some View {
        let w = g.shareWidth(k)
        let tint = data.stages[k].tint
        let ink = tint.rgb(dark: ctx.palette.dark).luminance > 0.179 ? Color(hex: 0x0B0B0F) : Color.white
        let percent = Int((100 * g.shares[k] / g.total).rounded())
        return ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(tint.color(dark: ctx.palette.dark))
                .frame(width: ctx.arrived ? w : 0.5, height: 26)
            if w >= 40 {
                Text("\(percent)%")
                    .font(.rounded(12, .semibold))
                    .foregroundStyle(ink)
                    .padding(.leading, 9)
                    .opacity(ctx.arrived ? 1 : 0)
            }
        }
        .frame(width: w, height: 26, alignment: .leading)
        .scaleEffect(stage == k && pick?.group == 1 ? 1.04 : 1)
        .offset(x: g.shareX(k), y: g.shareY)
        .opacity(ctx.dim(stage, k, floor: 0.4))
        .animation(ctx.sweep(k), value: ctx.arrived)
    }
}

/// Twenty rounded segments; the one at the value stands proud as the pointer. Drag around
/// the arc to read any score's zone; tap a contributor to see its own score on the gauge.
struct GaugeChart: View {
    let data: StatChart.Gauge
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let ro: CGFloat
        let ri: CGFloat
        let cx: CGFloat
        let cy: CGFloat
        let r0: CGFloat
        let rowsTop: CGFloat
        let rowHeight: CGFloat
        let n: Int
        let step: Double
        let parts: Int

        init(_ d: StatChart.Gauge, _ size: CGSize) {
            let sw: CGFloat = 18
            let diameter = min(size.width - 60, size.height * 0.52).rounded()
            ro = diameter / 2
            ri = ro - sw
            cx = size.width / 2
            cy = 4 + ro
            r0 = ro - sw / 2
            n = max(d.segments, 1)
            step = 270 / Double(n)
            parts = max(d.parts.count, 1)
            rowsTop = (cy + r0 * 0.7071 + sw / 2 + 34).rounded()
            rowHeight = min(58, (size.height - rowsTop) / CGFloat(parts))
        }

        func angle(_ i: Int) -> Double { 135 + Double(i) * step }

        func hit(_ p: CGPoint) -> ChartPick? {
            if p.y >= rowsTop - 10 {
                return ChartPick(group: 1, index: clampIndex(Int((p.y - rowsTop + 4) / rowHeight), parts))
            }
            let dx = Double(p.x - cx), dy = Double(p.y - cy)
            guard (dx * dx + dy * dy).squareRoot() > Double(ri) - 34 else { return nil }
            var a = atan2(dy, dx) * 180 / .pi
            if a < 0 { a += 360 }
            if a < 135 { a += 360 }
            if a > 405 { a = a < 450 ? 405 : 135 }
            return ChartPick(group: 0, index: clampIndex(Int((a - 135) / step), n))
        }
    }

    struct Reading {
        let shown: Int
        let title: String
        let subtitle: String
    }

    private func reading(_ g: Geo) -> Reading {
        if let pick, pick.group == 1, data.parts.indices.contains(pick.index) {
            let part = data.parts[pick.index]
            return Reading(shown: Int((Double(g.n) * part.fraction).rounded()), title: part.name, subtitle: "\(part.value) \(part.unit)")
        }
        let score = pick.map { ($0.index + 1) * 100 / g.n } ?? data.score
        let zone = data.zone(for: score)
        let shown = pick.map { $0.index + 1 } ?? Int((Double(g.n) * Double(score) / 100).rounded())
        return Reading(shown: shown, title: zone.status, subtitle: pick == nil ? zone.name : "\(score) · \(zone.name)")
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette, r = ctx.roles
        let now = reading(g)
        ZStack(alignment: .topLeading) {
            ForEach(0..<g.n, id: \.self) { i in
                segment(i, now.shown, g)
            }
            TickText("0", p.muted).pin(end(135, g), .top)
            TickText("100", p.muted).pin(end(405, g), .top)
            Text(now.title)
                .font(.rounded(17, .semibold))
                .foregroundStyle(p.primary)
                .contentTransition(.opacity)
                .pin(CGPoint(x: g.cx, y: g.cy - 22), .top)
            Text(now.subtitle)
                .font(.rounded(12, .medium))
                .foregroundStyle(r.label)
                .contentTransition(.numericText())
                .pin(CGPoint(x: g.cx, y: g.cy + 3), .top)
            ForEach(data.parts.indices, id: \.self) { i in
                part(i, g)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func end(_ degrees: Double, _ g: Geo) -> CGPoint {
        let a = degrees * .pi / 180
        return CGPoint(x: g.cx + g.r0 * CGFloat(cos(a)), y: g.cy + g.r0 * CGFloat(sin(a)) + 17)
    }

    private func segment(_ i: Int, _ shown: Int, _ g: Geo) -> some View {
        let r = ctx.roles
        let pointer = i == shown - 1 && ctx.arrived
        let color = !ctx.arrived ? r.wash : (pointer ? r.label : (i < shown ? r.solid : r.wash))
        let sector = RingSector(center: CGPoint(x: g.cx, y: g.cy), outer: pointer ? g.ro + 4 : g.ro,
                                inner: pointer ? g.ri - 2 : g.ri, start: g.angle(i), end: g.angle(i + 1), gap: 4, corner: 3.5)
        return RoundedSector(sector: sector, color: color)
            .animation(ctx.mark(i, step: 0.4), value: ctx.arrived)
    }

    private func part(_ i: Int, _ g: Geo) -> some View {
        let p = ctx.palette, r = ctx.roles
        let item = data.parts[i]
        let y = (g.rowsTop + g.rowHeight * CGFloat(i)).rounded()
        let focused = pick?.group == 1 ? (pick?.index == i ? 1 : max(ctx.tuning.dimOpacity, 0.45)) : 1.0
        return ZStack(alignment: .topLeading) {
            Text(item.name)
                .font(.rounded(13, .medium))
                .foregroundStyle(p.primary)
                .pin(CGPoint(x: 0, y: y), .topLeading)
            Text("\(item.value) \(item.unit)")
                .font(.rounded(13, .semibold))
                .foregroundStyle(p.secondary)
                .pin(CGPoint(x: size.width, y: y), .topTrailing)
            Capsule()
                .fill(r.wash)
                .frame(width: size.width, height: 6)
                .offset(y: y + 25)
            Capsule()
                .fill(r.solid)
                .frame(width: ctx.arrived ? size.width * CGFloat(item.fraction) : 0.5, height: 6)
                .offset(y: y + 25)
                .animation(ctx.mark(i + 6), value: ctx.arrived)
        }
        .opacity(focused)
    }
}

/// Slices sweep round from the top; tap or drag around the ring, or tap a row, and the slice
/// pops out while the centre reads it.
struct DonutChart: View {
    let data: StatChart.Donut
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let ro: CGFloat
        let ri: CGFloat
        let cx: CGFloat
        let cy: CGFloat
        let rowsTop: CGFloat
        let rowHeight: CGFloat
        let starts: [Double]
        let ends: [Double]
        let total: Double

        init(_ d: StatChart.Donut, _ size: CGSize) {
            let diameter = min(size.width * 0.6, size.height * 0.46).rounded()
            ro = diameter / 2
            ri = ro * 0.74
            cx = size.width / 2
            cy = 4 + ro
            rowsTop = 4 + diameter + 24
            rowHeight = min(46, (size.height - rowsTop) / CGFloat(max(d.slices.count, 1)))
            total = max(d.slices.reduce(0) { $0 + $1.value }, 1)
            var a = -90.0
            var s: [Double] = []
            var e: [Double] = []
            for slice in d.slices {
                s.append(a)
                a += 360 * slice.value / max(d.slices.reduce(0) { $0 + $1.value }, 1)
                e.append(a)
            }
            starts = s
            ends = e
        }

        func hit(_ p: CGPoint) -> ChartPick? {
            if p.y >= rowsTop - 4 {
                return ChartPick(group: 0, index: clampIndex(Int((p.y - rowsTop) / rowHeight), ends.count))
            }
            let dx = Double(p.x - cx), dy = Double(p.y - cy)
            let dist = (dx * dx + dy * dy).squareRoot()
            guard dist > Double(ri) - 18, dist < Double(ro) + 24 else { return nil }
            var a = atan2(dy, dx) * 180 / .pi
            if a < -90 { a += 360 }
            for i in ends.indices where a <= ends[i] { return ChartPick(group: 0, index: i) }
            return ChartPick(group: 0, index: max(ends.count - 1, 0))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette
        let sel = pick?.index
        let center = sel.map { "\(Int((100 * data.slices[$0].value / g.total).rounded()))%" } ?? data.center
        let caption = sel.map { "\(data.slices[$0].name) · \(data.slices[$0].detail)" } ?? data.centerLabel
        ZStack(alignment: .topLeading) {
            ForEach(data.slices.indices, id: \.self) { i in
                slice(i, g)
            }
            Text(center)
                .font(.rounded(34, .bold))
                .tracking(-0.7)
                .foregroundStyle(p.primary)
                .contentTransition(.numericText())
                .pin(CGPoint(x: g.cx, y: g.cy - 5), .center)
                .modifier(Arrive(ctx: ctx))
            Text(caption)
                .font(.rounded(12, .medium))
                .foregroundStyle(p.muted)
                .contentTransition(.opacity)
                .pin(CGPoint(x: g.cx, y: g.cy + 22), .center)
            ForEach(data.slices.indices, id: \.self) { i in
                row(i, g)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func slice(_ i: Int, _ g: Geo) -> some View {
        let mid = (g.starts[i] + g.ends[i]) / 2 * .pi / 180
        let pop = pick?.index == i ? CGFloat(ctx.tuning.popDistance) : 0
        let sector = RingSector(center: CGPoint(x: g.cx, y: g.cy), outer: g.ro, inner: g.ri,
                                start: ctx.arrived ? g.starts[i] : -90, end: ctx.arrived ? g.ends[i] : -90, gap: 3, corner: 2)
        return RoundedSector(sector: sector, color: data.slices[i].tint.color(dark: ctx.palette.dark))
            .offset(x: CGFloat(cos(mid)) * pop, y: CGFloat(sin(mid)) * pop)
            .opacity(ctx.dim(pick?.index, i))
            .animation(ctx.sweep(), value: ctx.arrived)
    }

    private func row(_ i: Int, _ g: Geo) -> some View {
        let p = ctx.palette
        let item = data.slices[i]
        let y = g.rowsTop + g.rowHeight * CGFloat(i)
        let mid = y + g.rowHeight / 2
        let percent = Int((100 * item.value / g.total).rounded())
        return ZStack(alignment: .topLeading) {
            Group {
                Circle()
                    .fill(item.tint.color(dark: p.dark))
                    .frame(width: 9, height: 9)
                    .offset(y: mid - 4.5)
                Text(item.name)
                    .font(.rounded(14, .medium))
                    .foregroundStyle(p.primary)
                    .pin(CGPoint(x: 19, y: mid), .leading)
                Text(item.detail)
                    .font(.rounded(14, .medium))
                    .foregroundStyle(p.muted)
                    .pin(CGPoint(x: size.width - 58, y: mid), .trailing)
                Text("\(percent)%")
                    .font(.rounded(14, .semibold))
                    .foregroundStyle(p.primary)
                    .pin(CGPoint(x: size.width, y: mid), .trailing)
            }
            .opacity(ctx.dim(pick?.index, i, floor: 0.45))
            if i < data.slices.count - 1 {
                Rectangle()
                    .fill(p.hairline)
                    .frame(width: size.width - 19, height: 1)
                    .offset(x: 19, y: (y + g.rowHeight).rounded())
            }
        }
    }
}

/// Weeks of days; cells cascade in diagonally. Scrub a day: it lifts, ringed, with its minutes.
struct HeatChart: View {
    let data: StatChart.Heat
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let rows: Int
        let cell: CGFloat
        let gap: CGFloat = 6
        let top: CGFloat = 20
        let x0: CGFloat
        let gridHeight: CGFloat
        let count: Int

        init(_ d: StatChart.Heat, _ size: CGSize) {
            count = d.levels.count
            rows = max((d.levels.count + 6) / 7, 1)
            let across = (size.width - 32 - 36) / 7
            let down = (size.height - 52 - CGFloat(rows - 1) * 6) / CGFloat(rows)
            cell = min(across, down).rounded(.down)
            x0 = size.width - (7 * cell + 36)
            gridHeight = CGFloat(rows) * cell + CGFloat(rows - 1) * 6
        }

        func origin(_ k: Int) -> CGPoint {
            CGPoint(x: x0 + CGFloat(k % 7) * (cell + gap), y: top + CGFloat(k / 7) * (cell + gap))
        }

        func hit(_ p: CGPoint) -> ChartPick? {
            guard p.x >= x0 - 8, p.y >= top - 8, p.y <= top + gridHeight + 8 else { return nil }
            let col = min(max(Int((p.x - x0 + gap / 2) / (cell + gap)), 0), 6)
            let row = min(max(Int((p.y - top + gap / 2) / (cell + gap)), 0), rows - 1)
            return ChartPick(group: 0, index: clampIndex(row * 7 + col, count))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let sel = pick?.index
        ZStack(alignment: .topLeading) {
            labels(g)
            ForEach(data.levels.indices, id: \.self) { k in
                cell(k, g)
            }
            if let sel {
                callout(sel, g)
            }
            legend(g)
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private static let weekdays = ["M", "T", "W", "T", "F", "S", "S"]

    private func labels(_ g: Geo) -> some View {
        let p = ctx.palette
        return ZStack(alignment: .topLeading) {
            ForEach(0..<7, id: \.self) { j in
                TickText(Self.weekdays[j], p.muted)
                    .pin(CGPoint(x: g.x0 + CGFloat(j) * (g.cell + g.gap) + g.cell / 2, y: 0), .top)
            }
            ForEach(data.months.indices, id: \.self) { m in
                TickText(data.months[m].label, p.muted)
                    .pin(CGPoint(x: 0, y: g.top + CGFloat(data.months[m].row) * (g.cell + g.gap) + g.cell / 2), .leading)
            }
        }
    }

    private func callout(_ sel: Int, _ g: Geo) -> some View {
        let o = g.origin(sel)
        let label = data.minutes[sel] > 0 ? "\(data.minutes[sel]) min" : "Rest"
        return ChartCallout(text: label, roles: ctx.roles)
            .pin(CGPoint(x: calloutX(o.x + g.cell / 2, label, size.width), y: o.y - 16), .center)
            .transition(.opacity)
    }

    private func legend(_ g: Geo) -> some View {
        let p = ctx.palette
        let ly = g.top + g.gridHeight + 16
        let keysX = size.width - textWidth("More", 11) - 6 - 62
        return ZStack(alignment: .topLeading) {
            TickText("More", p.muted).pin(CGPoint(x: size.width, y: ly), .topTrailing)
            ForEach(0..<5, id: \.self) { i in
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .fill(heat(i))
                    .frame(width: 10, height: 10)
                    .offset(x: keysX + CGFloat(i) * 13, y: ly + 2)
            }
            TickText("Less", p.muted).pin(CGPoint(x: keysX - 6, y: ly), .topTrailing)
            RoundedRectangle(cornerRadius: 3, style: .continuous)
                .fill(p.heat0)
                .frame(width: 10, height: 10)
                .overlay(RoundedRectangle(cornerRadius: 4.5, style: .continuous).strokeBorder(p.primary, lineWidth: 1.5).padding(-1.5))
                .offset(x: g.x0 + 1, y: ly + 2)
            TickText("Today", p.muted).pin(CGPoint(x: g.x0 + 18, y: ly), .topLeading)
        }
    }

    private func heat(_ level: Int) -> Color {
        let r = ctx.roles
        switch level {
        case 0: return ctx.palette.heat0
        case 1: return r.s1
        case 2: return r.s2
        case 3: return r.s3
        default: return r.solid
        }
    }

    private func cell(_ k: Int, _ g: Geo) -> some View {
        let o = g.origin(k)
        let selected = pick?.index == k
        let today = k == data.levels.count - 1
        let radius = (g.cell * 0.32).rounded()
        let opacity = ctx.arrived ? ctx.dim(pick?.index, k, floor: 0.55) : 0
        return RoundedRectangle(cornerRadius: radius, style: .continuous)
            .fill(heat(data.levels[k]))
            .frame(width: g.cell, height: g.cell)
            .overlay {
                if today || selected {
                    RoundedRectangle(cornerRadius: radius + 2, style: .continuous)
                        .strokeBorder(ctx.palette.primary, lineWidth: 2)
                        .padding(-2)
                }
            }
            .scaleEffect(selected ? CGFloat(ctx.tuning.cellLift) : (ctx.arrived ? 1 : 0.5))
            .opacity(opacity)
            .animation(ctx.mark(k / 7 + k % 7, step: 0.6), value: ctx.arrived)
            .offset(x: o.x, y: o.y)
            .zIndex(selected ? 1 : 0)
    }
}

/// Time by activity as bars, sessions by day as bubbles. Tap or scrub a row; scrub the strip.
struct HBarsChart: View {
    let data: StatChart.HBars
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let rowHeight: CGFloat
        let stripTop: CGFloat
        let stripCenter: CGFloat
        let slot: CGFloat
        let span: CGFloat
        let rows: Int
        let days: Int
        let longest: Int
        let most: Int

        init(_ d: StatChart.HBars, _ size: CGSize) {
            rows = max(d.rows.count, 1)
            days = max(d.sessions.count, 1)
            rowHeight = min(64, (size.height - 118) / CGFloat(rows))
            stripTop = size.height - 98
            stripCenter = size.height - 42
            slot = size.width / CGFloat(days)
            // the longest bar stops short of the floating preview's lane, so its value stays readable
            span = size.width - 108
            longest = max(d.rows.map(\.minutes).max() ?? 1, 1)
            most = max(d.sessions.max() ?? 1, 1)
        }

        func barWidth(_ m: Int) -> CGFloat { max(16, (span * CGFloat(m) / CGFloat(longest)).rounded()) }
        func bubble(_ m: Int) -> CGFloat { (10 + 22 * (CGFloat(m) / CGFloat(most)).squareRoot()).rounded() }

        func hit(_ p: CGPoint) -> ChartPick? {
            p.y < stripTop
                ? ChartPick(group: 0, index: clampIndex(Int(p.y / rowHeight), rows))
                : ChartPick(group: 1, index: clampIndex(Int(p.x / slot), days))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette
        let row = pick?.group == 0 ? pick?.index : nil
        let day = pick?.group == 1 ? pick?.index : nil
        ZStack(alignment: .topLeading) {
            ForEach(data.rows.indices, id: \.self) { i in
                bar(i, g, row)
            }
            TickText(data.stripLabel, p.muted)
                .pin(CGPoint(x: 0, y: g.stripTop + 10), .topLeading)
            ForEach(data.sessions.indices, id: \.self) { j in
                session(j, g, day)
            }
            if let day {
                let m = data.sessions[day]
                let label = m > 0 ? "\(m) min" : "Rest day"
                let cx = g.slot * (CGFloat(day) + 0.5)
                ChartCallout(text: label, roles: ctx.roles)
                    .pin(CGPoint(x: calloutX(cx, label, size.width), y: g.stripCenter - g.bubble(max(m, 1)) / 2 - 16), .center)
                    .transition(.opacity)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func bar(_ i: Int, _ g: Geo, _ row: Int?) -> some View {
        let p = ctx.palette, r = ctx.roles
        let item = data.rows[i]
        let y = (CGFloat(i) * g.rowHeight).rounded()
        let hi = (row ?? 0) == i
        let w = g.barWidth(item.minutes)
        return ZStack(alignment: .topLeading) {
            Text(item.name)
                .font(.rounded(13, .medium))
                .foregroundStyle(p.primary)
                .pin(CGPoint(x: 0, y: y), .topLeading)
            Capsule()
                .fill(hi ? r.solid : r.soft)
                .frame(width: ctx.arrived ? w : 0.5, height: 16)
                .offset(y: y + 25)
                .animation(ctx.mark(i), value: ctx.arrived)
            Text(hm(item.minutes))
                .font(.rounded(12, .semibold))
                .foregroundStyle(hi ? p.primary : p.secondary)
                .pin(CGPoint(x: w + 8, y: y + 33), .leading)
                .opacity(ctx.arrived ? 1 : 0)
                .animation(ctx.callout, value: ctx.arrived)
        }
        .opacity(ctx.dim(row, i, floor: 0.4))
    }

    private func session(_ j: Int, _ g: Geo, _ day: Int?) -> some View {
        let p = ctx.palette, r = ctx.roles
        let m = data.sessions[j]
        let cx = g.slot * (CGFloat(j) + 0.5)
        let selected = day == j
        return ZStack(alignment: .topLeading) {
            if m > 0 {
                let d = g.bubble(m)
                Circle()
                    .fill(m == g.most || selected ? r.solid : r.soft)
                    .frame(width: d, height: d)
                    .scaleEffect(ctx.arrived ? (selected ? 1.15 : 1) : 0.01)
                    .offset(x: cx - d / 2, y: g.stripCenter - d / 2)
                    .animation(ctx.mark(j + data.rows.count), value: ctx.arrived)
            } else {
                Circle()
                    .strokeBorder(selected ? p.primary : p.strong, lineWidth: 1.5)
                    .frame(width: 8, height: 8)
                    .offset(x: cx - 4, y: g.stripCenter - 4)
            }
            TickText(data.dayLabels[j], selected ? p.primary : p.muted, weight: selected ? .semibold : .medium)
                .pin(CGPoint(x: cx, y: size.height - 14), .top)
        }
        .opacity(ctx.dim(day, j, floor: 0.45))
    }
}

/// Stems grow from the baseline and their dots pop; scrub a day.
struct LollipopChart: View {
    let data: StatChart.Lollipop
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let top: CGFloat = 34
        let plot: CGFloat
        let width: CGFloat
        let slot: CGFloat
        let maxValue: CGFloat
        let count: Int

        init(_ d: StatChart.Lollipop, _ size: CGSize) {
            plot = max(size.height - 56, 20)
            width = size.width - refGutter(d.goalLabel)
            count = max(d.values.count, 1)
            slot = width / CGFloat(count)
            maxValue = CGFloat(max(d.maxValue, 1))
        }

        var base: CGFloat { top + plot }
        func y(_ v: Double) -> CGFloat { top + plot * (1 - CGFloat(v) / maxValue) }
        func cx(_ i: Int) -> CGFloat { slot * (CGFloat(i) + 0.5) }
        func hit(_ p: CGPoint) -> ChartPick? { ChartPick(group: 0, index: clampIndex(Int(p.x / slot), count)) }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette, r = ctx.roles
        let best = data.values.indices.max { data.values[$0] < data.values[$1] } ?? 0
        let sel = pick?.index
        let focus = sel ?? best
        let v = data.values[focus]
        let label = v > 0 ? "\(Int(v)) \(data.unit)" : "Skipped"
        ZStack(alignment: .topLeading) {
            RefLine(y: g.y(data.goal), width: size.width, label: data.goalLabel, palette: p)
            ForEach(data.values.indices, id: \.self) { i in
                stem(i, g, sel)
            }
            ChartCallout(text: label, roles: r)
                .pin(CGPoint(x: calloutX(g.cx(focus), label, size.width), y: (v > 0 ? g.y(v) : g.base) - 22), .center)
                .modifier(Arrive(ctx: ctx, anchor: .bottom))
            ForEach(data.ticks.indices, id: \.self) { t in
                let tick = data.ticks[t]
                let x: CGFloat = tick.align == .leading ? 0 : (tick.align == .trailing ? g.width : g.cx(Int(tick.at)))
                TickText(tick.label, p.muted).pin(CGPoint(x: x, y: g.base + 8), tick.align.top)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func stem(_ i: Int, _ g: Geo, _ sel: Int?) -> some View {
        let p = ctx.palette, r = ctx.roles
        let v = data.values[i]
        let cx = g.cx(i)
        let selected = sel == i
        return ZStack(alignment: .topLeading) {
            if v > 0 {
                let h = ctx.arrived ? g.base - g.y(v) : 0
                Capsule()
                    .fill(selected ? r.solid : r.soft)
                    .frame(width: 2.5, height: max(h, 0.5))
                    .offset(x: cx - 1.25, y: g.base - h)
                    .animation(ctx.mark(i, step: 0.6), value: ctx.arrived)
                RingDot(diameter: selected ? 14 : 10, fill: r.solid, ring: p.card)
                    .scaleEffect(ctx.arrived ? 1 : 0.01)
                    .pin(CGPoint(x: cx, y: g.y(v)), .center)
                    .animation(ctx.mark(i + 5, step: 0.6), value: ctx.arrived)
            } else {
                Circle()
                    .fill(p.card)
                    .overlay(Circle().strokeBorder(selected ? p.primary : p.strong, lineWidth: 1.5))
                    .frame(width: 6, height: 6)
                    .offset(x: cx - 3, y: g.base - 3)
            }
        }
        .opacity(ctx.dim(sel, i))
    }
}

/// Weigh-ins as dots under a 7-day average that draws on, over the goal band. Scrub a day.
struct TrendChart: View {
    let data: StatChart.Trend
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let top: CGFloat = 30
        let plot: CGFloat
        let width: CGFloat
        let lower: Double
        let upper: Double
        let count: Int

        init(_ d: StatChart.Trend, _ size: CGSize) {
            plot = max(size.height - 52, 20)
            width = size.width
            lower = d.lower
            upper = d.upper
            count = max(d.values.count, 2)
        }

        var base: CGFloat { top + plot }
        func x(_ i: Double) -> CGFloat { width * CGFloat(i) / CGFloat(count - 1) }
        func y(_ v: Double) -> CGFloat { top + plot * CGFloat(1 - (v - lower) / (upper - lower)) }
        func hit(_ p: CGPoint) -> ChartPick? {
            ChartPick(group: 0, index: clampIndex(Int((p.x / width * CGFloat(count - 1)).rounded()), count))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette, r = ctx.roles
        let avg = data.average
        let points = avg.indices.map { CGPoint(x: g.x(Double($0)), y: g.y(avg[$0])) }
        let last = avg.count - 1
        let sel = pick?.index
        let ex = points[last].x - 4
        let ey = points[last].y
        let resting = max(ey + 22, g.y(data.goalHigh).rounded() + 34)
        let latest = "\(oneDecimal(avg[last])) \(data.unit) · \(data.window)-day avg"
        let focus = sel ?? last
        let picked = "\(oneDecimal(avg[focus])) \(data.unit)"
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(r.wash)
                .frame(width: size.width, height: (g.y(data.goalLow) - g.y(data.goalHigh)).rounded())
                .offset(y: g.y(data.goalHigh).rounded())
            Text(data.goalLabel)
                .font(.rounded(11, .semibold))
                .foregroundStyle(r.label)
                .pin(CGPoint(x: 12, y: g.y(data.goalHigh) + 10), .topLeading)
            ForEach(data.values.indices, id: \.self) { i in
                Circle()
                    .fill(sel == i ? r.solid : r.soft)
                    .frame(width: sel == i ? 7 : 5, height: sel == i ? 7 : 5)
                    .pin(CGPoint(x: g.x(Double(i)), y: g.y(data.values[i])), .center)
                    .opacity(ctx.arrived ? 1 : 0)
                    .animation(ctx.mark(i, step: 0.3), value: ctx.arrived)
            }
            SmoothShape(points: points)
                .trim(from: 0, to: ctx.arrived ? 1 : 0)
                .stroke(r.solid, style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))
                .animation(ctx.sweep(), value: ctx.arrived)
            // at rest: the latest average with its leader and callout
            Group {
                Rectangle()
                    .fill(r.soft)
                    .frame(width: 1, height: max(resting - ey - 5, 0))
                    .offset(x: ex - 0.5, y: ey + 5)
                ChartCallout(text: latest, roles: r)
                    .pin(CGPoint(x: ex + 6, y: resting), .topTrailing)
            }
            .opacity(sel == nil ? 1 : 0)
            .modifier(Arrive(ctx: ctx, anchor: .topTrailing))
            // scrubbing: a playhead, the average's dot and its value
            Rectangle()
                .fill(p.strong)
                .frame(width: 1, height: g.plot + 6)
                .offset(x: points[focus].x - 0.5, y: g.top - 6)
                .opacity(sel == nil ? 0 : 1)
            ChartCallout(text: picked, roles: r)
                .pin(CGPoint(x: calloutX(points[focus].x, picked, size.width), y: max(points[focus].y - 22, 10)), .center)
                .opacity(sel == nil ? 0 : 1)
            RingDot(diameter: 9, fill: r.solid, ring: p.card)
                .pin(sel == nil ? CGPoint(x: ex, y: ey) : points[focus], .center)
                .modifier(Arrive(ctx: ctx))
            ForEach(data.ticks.indices, id: \.self) { t in
                TickText(data.ticks[t].label, p.muted)
                    .pin(CGPoint(x: g.x(data.ticks[t].at), y: g.base + 8), data.ticks[t].align.top)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }
}

/// Nightly ranges extend from their average; scrub a night.
struct RangeChart: View {
    let data: StatChart.Ranges
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let top: CGFloat = 26
        let plot: CGFloat
        let width: CGFloat
        let slot: CGFloat
        let bar: CGFloat = 16
        let lower: Double
        let upper: Double
        let count: Int

        init(_ d: StatChart.Ranges, _ size: CGSize) {
            plot = max(size.height - 48, 20)
            width = size.width - refGutter(d.thresholdLabel)
            count = max(d.mins.count, 1)
            slot = width / CGFloat(count)
            lower = d.lower
            upper = d.upper
        }

        var base: CGFloat { top + plot }
        func y(_ v: Double) -> CGFloat { top + plot * CGFloat(1 - (v - lower) / (upper - lower)) }
        func cx(_ i: Int) -> CGFloat { slot * (CGFloat(i) + 0.5) }
        func hit(_ p: CGPoint) -> ChartPick? { ChartPick(group: 0, index: clampIndex(Int(p.x / slot), count)) }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette
        let sel = pick?.index
        ZStack(alignment: .topLeading) {
            RefLine(y: g.y(data.threshold), width: size.width, label: data.thresholdLabel, palette: p)
            ForEach(data.mins.indices, id: \.self) { i in
                night(i, g, sel)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func night(_ i: Int, _ g: Geo, _ sel: Int?) -> some View {
        let p = ctx.palette, r = ctx.roles
        let cx = g.cx(i)
        let y1 = g.y(data.maxs[i]), y2 = g.y(data.mins[i]), ya = g.y(data.avgs[i])
        let selected = sel == i
        let showCallout = sel == nil ? data.mins[i] < data.threshold : selected
        let label = selected ? "\(Int(data.mins[i]))–\(Int(data.maxs[i]))%" : "\(Int(data.mins[i]))%"
        return ZStack(alignment: .topLeading) {
            Capsule()
                .fill(selected ? r.solid : r.soft)
                .frame(width: g.bar, height: ctx.arrived ? y2 - y1 : 0.5)
                .offset(x: cx - g.bar / 2, y: ctx.arrived ? y1 : ya)
                .animation(ctx.mark(i), value: ctx.arrived)
            RingDot(diameter: 10, fill: selected ? r.label : r.solid, ring: p.card)
                .pin(CGPoint(x: cx, y: ya), .center)
                .modifier(Arrive(ctx: ctx))
            ChartCallout(text: label, roles: r)
                .pin(CGPoint(x: calloutX(cx, label, size.width), y: y2 + 18), .center)
                .opacity(showCallout ? 1 : 0)
                .modifier(Arrive(ctx: ctx, anchor: .top))
            TickText(data.labels[i], selected ? p.primary : p.muted, weight: selected ? .semibold : .medium)
                .pin(CGPoint(x: cx, y: g.base + 8), .top)
        }
        .opacity(ctx.dim(sel, i, floor: 0.4))
    }
}

/// A hundred cells, one row per glass, filling bottom-up. Scrub a row to read that glass.
struct WaffleChart: View {
    let data: StatChart.Waffle
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let n = 10
        let gap: CGFloat = 6
        let cell: CGFloat
        let side: CGFloat
        let x0: CGFloat
        let y0: CGFloat

        init(_ d: StatChart.Waffle, _ size: CGSize) {
            cell = min((size.width - 54) / 10, (size.height - 28 - 54) / 10).rounded(.down)
            side = 10 * cell + 54
            x0 = ((size.width - side) / 2).rounded()
            y0 = max(0, ((size.height - 28 - side - 10) / 2).rounded())
        }

        func origin(_ k: Int) -> CGPoint {
            let row = k / n, col = k % n
            return CGPoint(x: x0 + CGFloat(col) * (cell + gap), y: y0 + CGFloat(n - 1 - row) * (cell + gap))
        }

        func hit(_ p: CGPoint) -> ChartPick? {
            guard p.x >= x0 - 8, p.x <= x0 + side + 8, p.y >= y0 - 8, p.y <= y0 + side + 8 else { return nil }
            let fromTop = Int((p.y - y0 + gap / 2) / (cell + gap))
            return ChartPick(group: 0, index: clampIndex(n - 1 - fromTop, n))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette, r = ctx.roles
        let ly = g.y0 + g.side + 12
        let row = pick?.index
        let label = row.map { data.rowLabel($0) } ?? "\(data.percent)% of goal"
        ZStack(alignment: .topLeading) {
            ForEach(0..<(g.n * g.n), id: \.self) { k in
                cell(k, g, row)
            }
            TickText(data.note, p.muted)
                .pin(CGPoint(x: g.x0, y: ly + 2), .topLeading)
            ChartCallout(text: label, roles: r)
                .pin(CGPoint(x: g.x0 + g.side, y: ly), .topTrailing)
                .modifier(Arrive(ctx: ctx, anchor: .trailing))
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func cell(_ k: Int, _ g: Geo, _ row: Int?) -> some View {
        let p = ctx.palette, r = ctx.roles
        let o = g.origin(k)
        let on = k < data.percent
        let edge = on && k >= (data.percent / g.n) * g.n
        let mine = k / g.n
        let selected = row == mine
        return RoundedRectangle(cornerRadius: (g.cell * 0.32).rounded(), style: .continuous)
            .fill(on ? (edge ? r.soft : r.solid) : p.heat0)
            .frame(width: g.cell, height: g.cell)
            .scaleEffect(ctx.arrived ? (selected ? 1.1 : 1) : 0.4)
            .opacity(ctx.arrived ? ctx.dim(row, mine, floor: 0.45) : 0)
            .animation(ctx.mark(mine, step: 1.0).map { $0.delay(Double(k % g.n) * ctx.tuning.markStagger * 0.15) }, value: ctx.arrived)
            .offset(x: o.x, y: o.y)
    }
}

/// Zones as a bullet bar with a marker that slides in to the score, and the half-year trend
/// below. Drag along the bar to read any value's zone; scrub the trend for a month.
struct BulletChart: View {
    let data: StatChart.Bullet
    let ctx: ChartContext
    let size: CGSize
    let pick: ChartPick?

    struct Geo {
        let y0: CGFloat = 42
        let bar: CGFloat = 24
        let width: CGFloat
        let lower: Double
        let upper: Double
        let trendLabel: CGFloat
        let trendTop: CGFloat
        let trendPlot: CGFloat
        let low: Double
        let high: Double
        let months: Int

        init(_ d: StatChart.Bullet, _ size: CGSize) {
            width = size.width
            lower = d.lower
            upper = d.upper
            trendLabel = 42 + 24 + 50
            trendTop = trendLabel + 34
            trendPlot = max(size.height - trendTop - 22, 20)
            low = (d.history.min() ?? 0) - 0.6
            high = (d.history.max() ?? 1) + 0.8
            months = max(d.history.count, 2)
        }

        func x(_ v: Double) -> CGFloat { width * CGFloat((v - lower) / (upper - lower)) }
        func tx(_ i: Int) -> CGFloat { 12 + (width - 24) * CGFloat(i) / CGFloat(months - 1) }
        func ty(_ v: Double) -> CGFloat { trendTop + trendPlot * CGFloat(1 - (v - low) / (high - low)) }
        var steps: Int { Int(((upper - lower) / 0.5).rounded()) + 1 }

        func hit(_ p: CGPoint) -> ChartPick? {
            if p.y < y0 + bar + 30 {
                let v = lower + Double(p.x / width) * (upper - lower)
                return ChartPick(group: 0, index: clampIndex(Int(((v - lower) / 0.5).rounded()), steps))
            }
            return ChartPick(group: 1, index: clampIndex(Int(((p.x - 12) / (width - 24) * CGFloat(months - 1)).rounded()), months))
        }
    }

    var body: some View {
        let g = Geo(data, size)
        let p = ctx.palette, r = ctx.roles
        let scrub = pick?.group == 0 ? pick.map { data.lower + Double($0.index) * 0.5 } : nil
        let value = scrub ?? data.score
        let zone = data.zone(for: value)
        let month = pick?.group == 1 ? pick?.index : nil
        let points = data.history.indices.map { CGPoint(x: g.tx($0), y: g.ty(data.history[$0])) }
        let mx = g.x(ctx.arrived ? value : data.lower)
        ZStack(alignment: .topLeading) {
            ForEach(data.zones.indices, id: \.self) { i in
                zoneBar(i, g, zone)
            }
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(p.primary)
                .frame(width: 4, height: g.bar + 10)
                .padding(1.5)
                .background(RoundedRectangle(cornerRadius: 3.5, style: .continuous).fill(p.card))
                .offset(x: mx - 3.5, y: g.y0 - 6.5)
                .animation(ctx.mark(4), value: ctx.arrived)
            ChartCallout(text: oneDecimal(value), roles: r)
                .pin(CGPoint(x: calloutX(mx, oneDecimal(value), size.width), y: g.y0 - 22), .center)
                .modifier(Arrive(ctx: ctx, anchor: .bottom))
            TickText(data.historyLabel, p.muted)
                .pin(CGPoint(x: 0, y: g.trendLabel), .topLeading)
            AreaShape(points: points, base: g.trendTop + g.trendPlot)
                .fill(r.wash)
                .opacity(ctx.arrived ? 1 : 0)
                .animation(ctx.sweep(1), value: ctx.arrived)
            SmoothShape(points: points)
                .trim(from: 0, to: ctx.arrived ? 1 : 0)
                .stroke(r.solid, style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))
                .animation(ctx.sweep(1), value: ctx.arrived)
            ForEach(data.history.indices, id: \.self) { i in
                let latest = i == data.history.count - 1
                let selected = month == i
                Group {
                    if latest || selected {
                        RingDot(diameter: 9, fill: r.solid, ring: p.card)
                    } else {
                        Circle().fill(r.soft).frame(width: 6, height: 6)
                    }
                }
                .pin(points[i], .center)
                .modifier(Arrive(ctx: ctx))
                TickText(data.months[i], selected ? p.primary : p.muted, weight: selected ? .semibold : .medium)
                    .pin(CGPoint(x: g.tx(i), y: g.trendTop + g.trendPlot + 8), .top)
            }
            if let month {
                let label = "\(oneDecimal(data.history[month])) · \(data.months[month])"
                ChartCallout(text: label, roles: r)
                    .pin(CGPoint(x: calloutX(points[month].x, label, size.width), y: points[month].y - 20), .center)
                    .transition(.opacity)
            }
        }
        .frame(width: size.width, height: size.height, alignment: .topLeading)
        .animation(ctx.select, value: pick)
    }

    private func zoneBar(_ i: Int, _ g: Geo, _ current: Int) -> some View {
        let p = ctx.palette, r = ctx.roles
        let z = data.zones[i]
        let last = data.zones.count - 1
        let x = g.x(z.from) + (i > 0 ? 1.5 : 0)
        let w = g.x(z.to) - g.x(z.from) - (i > 0 ? 1.5 : 0) - (i < last ? 1.5 : 0)
        let fills = [r.s1, r.s2, r.s3, r.solid]
        let lead: CGFloat = i == 0 ? 12 : 3, trail: CGFloat = i == last ? 12 : 3
        let on = i == current
        return ZStack(alignment: .topLeading) {
            UnevenRoundedRectangle(topLeadingRadius: lead, bottomLeadingRadius: lead, bottomTrailingRadius: trail,
                                   topTrailingRadius: trail, style: .continuous)
                .fill(fills[min(i, fills.count - 1)])
                .frame(width: max(w, 1), height: g.bar)
                .offset(x: x, y: g.y0)
                .opacity(ctx.arrived ? 1 : 0)
                .animation(ctx.mark(i), value: ctx.arrived)
            TickText(z.name, on ? p.primary : p.muted, weight: on ? .semibold : .medium)
                .pin(CGPoint(x: x + w / 2, y: g.y0 + g.bar + 8), .top)
        }
    }
}

// MARK: - Model

/// One card: its tint, header, headline, change, chart and footer. Plug and play: any tint
/// gets the same finish, because every role is derived from it the same way.
struct StatCard: Identifiable, Sendable {
    enum Tone: Sendable { case good, neutral }
    enum Direction: Sendable { case up, down }

    struct Change: Sendable {
        var tone: Tone
        var direction: Direction?
        var text: String
        var note: String
    }

    struct Stat: Sendable {
        var label: String
        var value: String
    }

    /// What the headline shows while a chart is selected.
    struct Readout: Equatable, Sendable {
        var value: String
        var unit: String
        var context: String

        var spoken: String { "\(value) \(unit), \(context)" }
    }

    let id: String
    var title: String
    var symbol: String
    var tint: StatTint
    var context: String
    var value: String
    var unit: String
    var change: Change
    var chart: StatChart
    var footer: [Stat]

    var spokenValue: String {
        let spoken = value.contains(where: \.isNumber)
            ? value.replacingOccurrences(of: "h", with: " hours").replacingOccurrences(of: "m", with: " minutes")
            : value
        return "\(spoken) \(unit)"
    }
}

enum StatChart: Sendable {
    case bars(Bars)
    case line(Line)
    case sleep(Sleep)
    case gauge(Gauge)
    case donut(Donut)
    case heat(Heat)
    case hbars(HBars)
    case lollipop(Lollipop)
    case trend(Trend)
    case range(Ranges)
    case waffle(Waffle)
    case bullet(Bullet)

    struct Tick: Sendable {
        var label: String
        /// An index, or minutes for the sleep chart.
        var at: Double
        var align: TickAlign
    }

    struct Bars: Sendable {
        var values: [Double]
        var labels: [String]
        var names: [String]
        var maxValue: Double
        var goal: Double?
        var goalLabel: String
        var unit: String
    }

    struct Line: Sendable {
        var values: [Double]
        var high: [Double]
        var low: [Double]
        var lower: Double
        var upper: Double
        var reference: Double
        var referenceLabel: String
        var ticks: [Tick]
        var names: [String]
        var unit: String
        var peakNote: String
    }

    struct Sleep: Sendable {
        struct Stage: Sendable {
            var name: String
            var tint: StatTint
        }

        struct Segment: Sendable {
            var stage: Int
            var minutes: Int
        }

        var stages: [Stage]
        var segments: [Segment]
        /// Minutes after midnight.
        var bedtime: Int
        var ticks: [Tick]
    }

    struct Gauge: Sendable {
        struct Zone: Sendable {
            var upTo: Int
            var status: String
            var name: String
        }

        struct Part: Sendable {
            var name: String
            var value: String
            var unit: String
            var fraction: Double
        }

        var score: Int
        var segments: Int
        var zones: [Zone]
        var parts: [Part]

        func zone(for score: Int) -> Zone {
            zones.first { score <= $0.upTo } ?? zones.last ?? Zone(upTo: 100, status: "", name: "")
        }
    }

    struct Donut: Sendable {
        struct Slice: Sendable {
            var name: String
            var value: Double
            var tint: StatTint
            var detail: String
        }

        var slices: [Slice]
        var center: String
        var centerLabel: String
        var unit: String
    }

    struct Heat: Sendable {
        struct Month: Sendable {
            var row: Int
            var label: String
        }

        var minutes: [Int]
        /// 0 (goal missed) … 4, Monday-first weeks, oldest first; the last cell is today.
        var levels: [Int]
        var names: [String]
        var months: [Month]
    }

    struct HBars: Sendable {
        struct Row: Sendable {
            var name: String
            var minutes: Int
        }

        var rows: [Row]
        var sessions: [Int]
        var dayLabels: [String]
        var dayNames: [String]
        var stripLabel: String
    }

    struct Lollipop: Sendable {
        var values: [Double]
        var maxValue: Double
        var goal: Double
        var goalLabel: String
        var names: [String]
        var ticks: [Tick]
        var unit: String
    }

    struct Trend: Sendable {
        var values: [Double]
        var lower: Double
        var upper: Double
        var goalLow: Double
        var goalHigh: Double
        var goalLabel: String
        var window: Int
        var names: [String]
        var ticks: [Tick]
        var unit: String

        /// The trailing average the line draws.
        var average: [Double] {
            values.indices.map { i in
                let slice = values[max(0, i - window + 1)...i]
                return slice.reduce(0, +) / Double(slice.count)
            }
        }
    }

    struct Ranges: Sendable {
        var mins: [Double]
        var maxs: [Double]
        var avgs: [Double]
        var lower: Double
        var upper: Double
        var threshold: Double
        var thresholdLabel: String
        var labels: [String]
        var names: [String]
    }

    struct Waffle: Sendable {
        var percent: Int
        var note: String
        var glassML: Int
        /// When each full glass was logged.
        var times: [String]

        func rowLabel(_ row: Int) -> String {
            if row < times.count { return "Glass \(row + 1) · \(times[row])" }
            if row == times.count, percent % 10 > 0 { return "Glass \(row + 1) · in progress" }
            return "Glass \(row + 1) · to go"
        }
    }

    struct Bullet: Sendable {
        struct Zone: Sendable {
            var from: Double
            var to: Double
            var name: String
        }

        var score: Double
        var lower: Double
        var upper: Double
        var zones: [Zone]
        var history: [Double]
        var months: [String]
        var historyLabel: String
        var unit: String

        func zone(for value: Double) -> Int {
            zones.firstIndex { value >= $0.from && value < $0.to } ?? (value < lower ? 0 : max(zones.count - 1, 0))
        }
    }
}

extension StatChart {
    func hit(_ p: CGPoint, in size: CGSize) -> ChartPick? {
        switch self {
        case .bars(let d): BarsChart.Geo(d, size).hit(p)
        case .line(let d): LineChart.Geo(d, size).hit(p)
        case .sleep(let d): SleepChart.Geo(d, size).hit(p)
        case .gauge(let d): GaugeChart.Geo(d, size).hit(p)
        case .donut(let d): DonutChart.Geo(d, size).hit(p)
        case .heat(let d): HeatChart.Geo(d, size).hit(p)
        case .hbars(let d): HBarsChart.Geo(d, size).hit(p)
        case .lollipop(let d): LollipopChart.Geo(d, size).hit(p)
        case .trend(let d): TrendChart.Geo(d, size).hit(p)
        case .range(let d): RangeChart.Geo(d, size).hit(p)
        case .waffle(let d): WaffleChart.Geo(d, size).hit(p)
        case .bullet(let d): BulletChart.Geo(d, size).hit(p)
        }
    }

    /// The set VoiceOver steps through.
    var spokenGroup: Int {
        switch self {
        case .gauge, .bullet: 1
        default: 0
        }
    }

    func count(group: Int) -> Int {
        switch self {
        case .bars(let d): d.values.count
        case .line(let d): d.values.count
        case .sleep(let d): group == 0 ? d.segments.count : d.stages.count
        case .gauge(let d): group == 0 ? d.segments : d.parts.count
        case .donut(let d): d.slices.count
        case .heat(let d): d.levels.count
        case .hbars(let d): group == 0 ? d.rows.count : d.sessions.count
        case .lollipop(let d): d.values.count
        case .trend(let d): d.values.count
        case .range(let d): d.mins.count
        case .waffle: 10
        case .bullet(let d): group == 0 ? Int(((d.upper - d.lower) / 0.5).rounded()) + 1 : d.history.count
        }
    }

    func readout(_ pick: ChartPick) -> StatCard.Readout? {
        let i = pick.index
        guard i >= 0, i < count(group: pick.group) else { return nil }
        switch self {
        case .bars(let d):
            return .init(value: grouped(d.values[i]), unit: d.unit, context: d.names[i])
        case .line(let d):
            let lo = Int(d.values[i] - d.low[i]), hi = Int(d.values[i] + d.high[i])
            return .init(value: "\(Int(d.values[i]))", unit: d.unit, context: "\(d.names[i]) · range \(lo)–\(hi)")
        case .sleep(let d):
            if pick.group == 1 {
                let minutes = d.segments.filter { $0.stage == i }.reduce(0) { $0 + $1.minutes }
                let total = max(d.segments.reduce(0) { $0 + $1.minutes }, 1)
                return .init(value: hm(minutes), unit: d.stages[i].name, context: "\(Int((100 * Double(minutes) / Double(total)).rounded()))% of the time in bed")
            }
            let start = d.segments[..<i].reduce(d.bedtime) { $0 + $1.minutes }
            let seg = d.segments[i]
            return .init(value: hm(seg.minutes), unit: d.stages[seg.stage].name, context: "\(clock(start)) – \(clock(start + seg.minutes))")
        case .gauge(let d):
            if pick.group == 1 {
                let part = d.parts[i]
                return .init(value: part.value, unit: part.unit, context: "\(part.name) · \(Int((part.fraction * 100).rounded())) of 100")
            }
            let score = (i + 1) * 100 / max(d.segments, 1)
            return .init(value: "\(score)", unit: "/ 100", context: d.zone(for: score).name)
        case .donut(let d):
            let total = max(d.slices.reduce(0) { $0 + $1.value }, 1)
            let s = d.slices[i]
            return .init(value: grouped(s.value), unit: d.unit, context: "\(s.name) · \(s.detail) · \(Int((100 * s.value / total).rounded()))%")
        case .heat(let d):
            return .init(value: "\(d.minutes[i])", unit: "min moved", context: "\(d.names[i]) · \(d.levels[i] > 0 ? "goal met" : "goal missed")")
        case .hbars(let d):
            if pick.group == 1 {
                let m = d.sessions[i]
                return .init(value: "\(m)", unit: "min", context: m > 0 ? d.dayNames[i] : "\(d.dayNames[i]) · rest day")
            }
            let total = max(d.rows.reduce(0) { $0 + $1.minutes }, 1)
            let row = d.rows[i]
            return .init(value: hm(row.minutes), unit: row.name.lowercased(), context: "\(Int((100 * Double(row.minutes) / Double(total)).rounded()))% of your active time")
        case .lollipop(let d):
            let v = d.values[i]
            return .init(value: "\(Int(v))", unit: d.unit, context: v > 0 ? d.names[i] : "\(d.names[i]) · skipped")
        case .trend(let d):
            return .init(value: oneDecimal(d.average[i]), unit: d.unit, context: "\(d.names[i]) · weighed \(oneDecimal(d.values[i])) \(d.unit)")
        case .range(let d):
            return .init(value: "\(Int(d.avgs[i]))", unit: "% average", context: "\(d.names[i]) · \(Int(d.mins[i]))–\(Int(d.maxs[i]))%")
        case .waffle(let d):
            return .init(value: "\(i + 1)", unit: "of 10 glasses", context: d.rowLabel(i))
        case .bullet(let d):
            if pick.group == 1 {
                return .init(value: oneDecimal(d.history[i]), unit: d.unit, context: d.months[i])
            }
            let v = d.lower + Double(i) * 0.5
            return .init(value: oneDecimal(v), unit: d.unit, context: d.zones[d.zone(for: v)].name)
        }
    }

    /// What VoiceOver reads before anything is selected.
    var summary: String {
        switch self {
        case .bars(let d):
            let best = d.values.indices.max { d.values[$0] < d.values[$1] } ?? 0
            return "\(d.values.count) days. Highest \(d.names[best]), \(grouped(d.values[best])) \(d.unit)."
        case .line(let d):
            let peak = d.values.indices.max { d.values[$0] < d.values[$1] } ?? 0
            return "Peak \(Int(d.values[peak])) \(d.unit) at \(d.names[peak])."
        case .sleep(let d):
            return d.stages.indices.map { k in
                "\(d.stages[k].name) \(hm(d.segments.filter { $0.stage == k }.reduce(0) { $0 + $1.minutes }))"
            }.joined(separator: ", ")
        case .gauge(let d):
            return "\(d.score) of 100, \(d.zone(for: d.score).name)."
        case .donut(let d):
            return d.slices.map { "\($0.name) \($0.detail)" }.joined(separator: ", ")
        case .heat(let d):
            return "\(d.levels.filter { $0 > 0 }.count) of \(d.levels.count) days met the goal."
        case .hbars(let d):
            return d.rows.map { "\($0.name) \(hm($0.minutes))" }.joined(separator: ", ")
        case .lollipop(let d):
            return "\(d.values.filter { $0 > 0 }.count) sessions in \(d.values.count) days."
        case .trend(let d):
            return "\(d.window)-day average \(oneDecimal(d.average.last ?? 0)) \(d.unit)."
        case .range(let d):
            return "Lowest \(Int(d.mins.min() ?? 0))%, highest \(Int(d.maxs.max() ?? 0))%."
        case .waffle(let d):
            return "\(d.percent)% of the goal."
        case .bullet(let d):
            return "\(oneDecimal(d.score)) \(d.unit), \(d.zones[d.zone(for: d.score)].name)."
        }
    }
}

// MARK: - Colour

struct RGB: Hashable, Sendable {
    var r: Double
    var g: Double
    var b: Double

    init(r: Double, g: Double, b: Double) {
        self.r = r
        self.g = g
        self.b = b
    }

    init(_ hex: UInt32) {
        r = Double((hex >> 16) & 0xFF) / 255
        g = Double((hex >> 8) & 0xFF) / 255
        b = Double(hex & 0xFF) / 255
    }

    static let white = RGB(r: 1, g: 1, b: 1)
    static let black = RGB(r: 0, g: 0, b: 0)

    /// self × t + other × (1 − t)
    func mixed(with other: RGB, _ t: Double) -> RGB {
        RGB(r: r * t + other.r * (1 - t), g: g * t + other.g * (1 - t), b: b * t + other.b * (1 - t))
    }

    var luminance: Double {
        func lin(_ v: Double) -> Double { v <= 0.03928 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4) }
        return 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b)
    }

    func contrast(_ other: RGB) -> Double {
        let a = luminance, b = other.luminance
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    /// Steps toward `target` until it reaches `ratio` against `background`.
    func toward(_ target: RGB, contrast ratio: Double, on background: RGB) -> RGB {
        var t = 0.0
        var out = self
        while out.contrast(background) < ratio, t < 1 {
            t += 0.03
            out = target.mixed(with: self, t)
        }
        return out
    }

    var color: Color { Color(.sRGB, red: r, green: g, blue: b, opacity: 1) }
}

extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        self.init(.sRGB, red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255, opacity: alpha)
    }
}

/// A card's colour, light and dark. Every role a chart uses is derived from it by one formula.
struct StatTint: Hashable, Sendable {
    var light: RGB
    var dark: RGB

    init(light: UInt32, dark: UInt32) {
        self.light = RGB(light)
        self.dark = RGB(dark)
    }

    func rgb(dark isDark: Bool) -> RGB { isDark ? dark : light }
    func color(dark isDark: Bool) -> Color { rgb(dark: isDark).color }

    /// solid ≥ 2.3:1 on light cards (3:1 on dark), label 4.5:1, then soft, wash, ink and three
    /// sequential steps: the same finish whatever the colour.
    func roles(dark isDark: Bool) -> TintRoles {
        let card = isDark ? RGB(0x17171A) : RGB(0xFFFFFF)
        let lift = isDark ? RGB.white : RGB.black
        let base = rgb(dark: isDark)
        let solid = base.toward(lift, contrast: isDark ? 3.0 : 2.3, on: card)
        let label = base.toward(lift, contrast: 4.5, on: card)
        let soft = isDark ? base.mixed(with: card, 0.42) : solid.mixed(with: card, 0.4)
        let wash = isDark ? base.mixed(with: card, 0.2) : solid.mixed(with: card, 0.12)
        let ink = RGB.white.contrast(solid) >= RGB(0x0B0B0F).contrast(solid) ? RGB.white : RGB(0x0B0B0F)
        return TintRoles(base: base.color, solid: solid.color, label: label.color, soft: soft.color, wash: wash.color,
                         ink: ink.color, s1: solid.mixed(with: card, isDark ? 0.26 : 0.22).color,
                         s2: solid.mixed(with: card, 0.46).color, s3: solid.mixed(with: card, 0.72).color)
    }

    // Apple's system colours.
    static let red = StatTint(light: 0xFF3B30, dark: 0xFF453A)
    static let orange = StatTint(light: 0xFF9500, dark: 0xFF9F0A)
    static let yellow = StatTint(light: 0xFFCC00, dark: 0xFFD60A)
    static let green = StatTint(light: 0x34C759, dark: 0x30D158)
    static let mint = StatTint(light: 0x00C7BE, dark: 0x63E6E2)
    static let teal = StatTint(light: 0x30B0C7, dark: 0x40C8E0)
    static let cyan = StatTint(light: 0x32ADE6, dark: 0x64D2FF)
    static let blue = StatTint(light: 0x007AFF, dark: 0x0A84FF)
    static let indigo = StatTint(light: 0x5856D6, dark: 0x5E5CE6)
    static let purple = StatTint(light: 0xAF52DE, dark: 0xBF5AF2)
    static let pink = StatTint(light: 0xFF2D55, dark: 0xFF375F)
    /// The chrome colour: the scroll bar's position mark.
    static let brand = StatTint(light: 0x5B57DF, dark: 0x7470E0)
    // Fixed series: sleep stages and macros keep their colours on any card.
    static let awake = StatTint(light: 0xFF7B61, dark: 0xFF8E76)
    static let rem = StatTint(light: 0x4FB3F2, dark: 0x6CCBFF)
    static let core = StatTint(light: 0x0A6CFF, dark: 0x2F86FF)
    static let deep = StatTint(light: 0x3230A0, dark: 0x7C7AF2)
    static let protein = StatTint(light: 0x0A6CFF, dark: 0x2F86FF)
    static let carbs = StatTint(light: 0xFF8A00, dark: 0xFF9F0A)
    static let fat = StatTint(light: 0xE9B000, dark: 0xFFD60A)
}

struct TintRoles: Equatable, Sendable {
    let base: Color
    let solid: Color
    let label: Color
    let soft: Color
    let wash: Color
    let ink: Color
    let s1: Color
    let s2: Color
    let s3: Color
}

/// The shared tokens, light and dark.
struct StatsPalette: Equatable, Sendable {
    let dark: Bool
    let canvas: Color
    let card: Color
    let raised: Color
    let inset: Color
    let control: Color
    let hairline: Color
    let strong: Color
    let primary: Color
    let secondary: Color
    let muted: Color
    let good: Color
    let goodTint: Color
    let glassFill: Color
    let glassEdge: Color
    let glassRim: Color
    let heat0: Color
    let brand: Color

    init(dark: Bool, brand: StatTint = .brand) {
        self.dark = dark
        self.brand = brand.color(dark: dark)
        if dark {
            canvas = Color(hex: 0x09090B); card = Color(hex: 0x17171A); raised = Color(hex: 0x242428)
            inset = Color(hex: 0x1E1E22); control = Color(hex: 0x3A3A40); hairline = Color(hex: 0x2A2A2F)
            strong = Color(hex: 0x46464E); primary = Color(hex: 0xF2F1F6); secondary = Color(hex: 0xC9C8D2)
            muted = Color(hex: 0x9A99A5); good = Color(hex: 0x5ED38A); goodTint = Color(hex: 0x163020)
            glassFill = Color(hex: 0x2A2A30, alpha: 0.58); glassEdge = Color(hex: 0xFFFFFF, alpha: 0.14)
            glassRim = Color(hex: 0xFFFFFF, alpha: 0.78); heat0 = Color(hex: 0x232327)
        } else {
            canvas = Color(hex: 0xF2F1EE); card = Color(hex: 0xFFFFFF); raised = Color(hex: 0xEEEDE9)
            inset = Color(hex: 0xF6F5F2); control = Color(hex: 0xFFFFFF); hairline = Color(hex: 0xE6E5E0)
            strong = Color(hex: 0xCBC9C2); primary = Color(hex: 0x0B0B0F); secondary = Color(hex: 0x4A4950)
            muted = Color(hex: 0x6F6E77); good = Color(hex: 0x0B7A2E); goodTint = Color(hex: 0xE3F4E8)
            glassFill = Color(hex: 0xFFFFFF, alpha: 0.66); glassEdge = Color(hex: 0x000000, alpha: 0.08)
            glassRim = Color(hex: 0xFFFFFF); heat0 = Color(hex: 0xEEEDE9)
        }
    }
}

// MARK: - Formatting

func grouped(_ v: Double) -> String {
    let n = Int(v.rounded())
    var out = ""
    for (i, ch) in String(abs(n)).reversed().enumerated() {
        if i > 0, i % 3 == 0 { out.append(",") }
        out.append(ch)
    }
    return (n < 0 ? "-" : "") + String(out.reversed())
}

func hm(_ minutes: Int) -> String { minutes >= 60 ? "\(minutes / 60)h \(minutes % 60)m" : "\(minutes)m" }

func clock(_ minutesAfterMidnight: Int) -> String {
    let m = ((minutesAfterMidnight % 1440) + 1440) % 1440
    let h = m / 60
    let hour = h % 12 == 0 ? 12 : h % 12
    let minute = m % 60
    return "\(hour):\(minute < 10 ? "0" : "")\(minute) \(h < 12 ? "AM" : "PM")"
}

func oneDecimal(_ v: Double) -> String { String(format: "%.1f", v) }

// MARK: - Sample cards

extension StatCard {
    /// Twelve cards, one per chart type, for a week ending Sunday, November 22.
    static var samples: [StatCard] {
        let week = ["Mon, Nov 16", "Tue, Nov 17", "Wed, Nov 18", "Thu, Nov 19", "Fri, Nov 20", "Sat, Nov 21", "Sun, Nov 22"]
        let letters = ["M", "T", "W", "T", "F", "S", "S"]
        let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

        let steps: [Double] = [6120, 8450, 7310, 11204, 5980, 4210, 4936]
        let heart: [Double] = [56, 55, 54, 54, 55, 57, 63, 78, 86, 81, 76, 79, 83, 77, 75, 80, 88, 121, 142, 104, 86, 78, 70, 64, 60]
        let heartHigh: [Double] = [4, 4, 3, 3, 4, 5, 8, 12, 14, 12, 10, 11, 12, 11, 10, 12, 14, 16, 14, 14, 12, 10, 8, 6, 5]
        let heartLow: [Double] = [3, 3, 3, 3, 3, 4, 6, 9, 10, 9, 8, 8, 9, 8, 8, 9, 10, 12, 12, 12, 10, 8, 6, 5, 4]
        let hours = (0..<24).map { clock($0 * 60).replacingOccurrences(of: ":00", with: "") } + ["Now"]
        let sleep: [(Int, Int)] = [(0, 8), (2, 24), (3, 42), (2, 28), (1, 16), (2, 34), (3, 30), (2, 22), (1, 26), (0, 5),
                                   (2, 36), (3, 16), (2, 30), (1, 32), (2, 28), (1, 30), (0, 9), (2, 18), (1, 22), (0, 6)]
        let inBed = sleep.reduce(0) { $0 + $1.1 }
        let asleep = inBed - sleep.filter { $0.0 == 0 }.reduce(0) { $0 + $1.1 }
        let workouts: [(String, Int)] = [("Run", 98), ("Cycle", 84), ("Strength", 61), ("Yoga", 32)]
        let sessions = [52, 0, 45, 38, 0, 75, 65]
        let mind: [Double] = [6, 10, 0, 12, 8, 0, 15, 6, 0, 10, 4, 8, 7, 10]
        let mindNames = (9...22).map { d in "\(["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"][(d - 9 + 0) % 7]), Nov \(d)" }
        let weight = weightSeries()
        let weightNames = (0..<30).map { i in i < 8 ? "Oct \(24 + i)" : "Nov \(i - 7)" }
        let spo2Min: [Double] = [94, 95, 92, 96, 95, 93, 95]
        let spo2Max: [Double] = [99, 100, 99, 100, 99, 99, 100]
        let spo2Avg: [Double] = [97, 97, 96, 98, 97, 96, 97]
        let vo2: [Double] = [42.1, 42.6, 42.4, 43.0, 43.7, 44.2]
        let streak = streakSeries()
        let total = steps.reduce(0, +)
        let mindTrailing = mind.reversed().prefix { $0 > 0 }.count

        return [
            StatCard(id: "steps", title: "Steps", symbol: "figure.walk", tint: .orange, context: "This week",
                     value: grouped(total), unit: "steps",
                     change: .init(tone: .good, direction: .up, text: "12%", note: "vs last week"),
                     chart: .bars(.init(values: steps, labels: letters, names: week, maxValue: 12000, goal: 8000,
                                        goalLabel: "Goal 8,000", unit: "steps")),
                     footer: [.init(label: "Daily avg", value: grouped(total / 7)), .init(label: "Best day", value: "Thursday"),
                              .init(label: "Goal days", value: "\(steps.filter { $0 >= 8000 }.count) of 7")]),
            StatCard(id: "heart", title: "Heart rate", symbol: "heart.fill", tint: .red, context: "Today",
                     value: "58", unit: "bpm resting",
                     change: .init(tone: .good, direction: .down, text: "3 bpm", note: "vs last week"),
                     chart: .line(.init(values: heart, high: heartHigh, low: heartLow, lower: 40, upper: 160,
                                        reference: (heart.reduce(0, +) / Double(heart.count)).rounded(),
                                        referenceLabel: "Avg \(Int((heart.reduce(0, +) / Double(heart.count)).rounded()))",
                                        ticks: [.init(label: "12 AM", at: 0, align: .leading), .init(label: "6 AM", at: 6, align: .center),
                                                .init(label: "12 PM", at: 12, align: .center), .init(label: "6 PM", at: 18, align: .center),
                                                .init(label: "Now", at: 24, align: .trailing)],
                                        names: hours, unit: "bpm", peakNote: "run")),
                     footer: [.init(label: "Average", value: "\(Int((heart.reduce(0, +) / Double(heart.count)).rounded())) bpm"),
                              .init(label: "Peak", value: "\(Int(heart.max() ?? 0)) bpm"), .init(label: "HRV", value: "72 ms")]),
            StatCard(id: "sleep", title: "Sleep", symbol: "bed.double.fill", tint: .indigo, context: "Last night",
                     value: hm(asleep), unit: "asleep",
                     change: .init(tone: .good, direction: .up, text: "24m", note: "vs 7-day avg"),
                     chart: .sleep(.init(stages: [.init(name: "Awake", tint: .awake), .init(name: "REM", tint: .rem),
                                                  .init(name: "Core", tint: .core), .init(name: "Deep", tint: .deep)],
                                         segments: sleep.map { .init(stage: $0.0, minutes: $0.1) }, bedtime: 23 * 60 + 8,
                                         ticks: [.init(label: clock(23 * 60 + 8), at: 0, align: .leading),
                                                 .init(label: "2 AM", at: 172, align: .center),
                                                 .init(label: clock(23 * 60 + 8 + inBed), at: Double(inBed), align: .trailing)])),
                     footer: [.init(label: "In bed", value: hm(inBed)), .init(label: "Bedtime", value: clock(23 * 60 + 8)),
                              .init(label: "Woke up", value: clock(23 * 60 + 8 + inBed))]),
            StatCard(id: "readiness", title: "Readiness", symbol: "bolt.heart.fill", tint: .mint, context: "Today",
                     value: "82", unit: "/ 100",
                     change: .init(tone: .good, direction: .up, text: "6 pts", note: "vs yesterday"),
                     chart: .gauge(.init(score: 82, segments: 20,
                                         zones: [.init(upTo: 39, status: "Rest and recover", name: "Recovery zone"),
                                                 .init(upTo: 69, status: "Take it steady", name: "Maintain zone"),
                                                 .init(upTo: 89, status: "Ready to train", name: "Productive zone"),
                                                 .init(upTo: 100, status: "Primed", name: "Peak zone")],
                                         parts: [.init(name: "HRV", value: "72", unit: "ms", fraction: 0.78),
                                                 .init(name: "Resting heart rate", value: "58", unit: "bpm", fraction: 0.84),
                                                 .init(name: "Sleep", value: hm(asleep), unit: "", fraction: 0.74)])),
                     footer: [.init(label: "Strain", value: "11.4"), .init(label: "Recovery", value: "86%"),
                              .init(label: "Training load", value: "412")]),
            StatCard(id: "nutrition", title: "Nutrition", symbol: "fork.knife", tint: .green, context: "Today",
                     value: "2,140", unit: "kcal",
                     change: .init(tone: .neutral, direction: nil, text: "260 kcal left", note: "goal 2,400"),
                     chart: .donut(.init(slices: [.init(name: "Protein", value: 512, tint: .protein, detail: "128 g"),
                                                  .init(name: "Carbs", value: 984, tint: .carbs, detail: "246 g"),
                                                  .init(name: "Fat", value: 639, tint: .fat, detail: "71 g")],
                                         center: "89%", centerLabel: "of daily goal", unit: "kcal")),
                     footer: [.init(label: "Water", value: "1.8 L"), .init(label: "Fiber", value: "31 g"), .init(label: "Meals", value: "4")]),
            StatCard(id: "streak", title: "Streak", symbol: "flame.fill", tint: .pink, context: "Move goal met",
                     value: "23", unit: "days in a row",
                     change: .init(tone: .neutral, direction: nil, text: "8 days to your best", note: ""),
                     chart: .heat(streak.chart),
                     footer: [.init(label: "Active days", value: "\(streak.active) of \(streak.chart.levels.count)"),
                              .init(label: "This month", value: "\(streak.thisMonth) days"), .init(label: "Best streak", value: "31 days")]),
            StatCard(id: "workouts", title: "Workouts", symbol: "dumbbell.fill", tint: .yellow, context: "This week",
                     value: hm(workouts.reduce(0) { $0 + $1.1 }), unit: "active",
                     change: .init(tone: .good, direction: .up, text: "38m", note: "vs last week"),
                     chart: .hbars(.init(rows: workouts.map { .init(name: $0.0, minutes: $0.1) }, sessions: sessions,
                                         dayLabels: letters, dayNames: days, stripLabel: "Sessions by day")),
                     footer: [.init(label: "Sessions", value: "\(sessions.filter { $0 > 0 }.count)"),
                              .init(label: "Longest", value: hm(sessions.max() ?? 0)), .init(label: "Avg heart rate", value: "138 bpm")]),
            StatCard(id: "mindfulness", title: "Mindfulness", symbol: "wind", tint: .teal, context: "Last 14 days",
                     value: "\(Int(mind.reduce(0, +)))", unit: "min",
                     change: .init(tone: .good, direction: .up, text: "18 min", note: "vs prior 14 days"),
                     chart: .lollipop(.init(values: mind, maxValue: 20, goal: 10, goalLabel: "Goal 10 min", names: mindNames,
                                            ticks: [.init(label: "Nov 9", at: 0, align: .leading), .init(label: "Nov 16", at: 7, align: .center),
                                                    .init(label: "Today", at: 13, align: .trailing)], unit: "min")),
                     footer: [.init(label: "Sessions", value: "\(mind.filter { $0 > 0 }.count)"),
                              .init(label: "Longest", value: "\(Int(mind.max() ?? 0)) min"), .init(label: "Streak", value: "\(mindTrailing) days")]),
            StatCard(id: "weight", title: "Weight", symbol: "scalemass.fill", tint: .purple, context: "Last 30 days",
                     value: "72.4", unit: "kg",
                     change: .init(tone: .good, direction: .down, text: "1.2 kg", note: "in 30 days"),
                     chart: .trend(.init(values: weight, lower: 70, upper: 75, goalLow: 70, goalHigh: 72,
                                         goalLabel: "Goal range 70–72 kg", window: 7, names: weightNames,
                                         ticks: [.init(label: "Oct 24", at: 0, align: .leading), .init(label: "Nov 8", at: 15, align: .center),
                                                 .init(label: "Today", at: 29, align: .trailing)], unit: "kg")),
                     footer: [.init(label: "Start", value: "73.6 kg"), .init(label: "Lowest", value: "\(oneDecimal(weight.min() ?? 0)) kg"),
                              .init(label: "Goal", value: "71 kg")]),
            StatCard(id: "oxygen", title: "Blood oxygen", symbol: "lungs.fill", tint: .blue, context: "Nightly range · 7 nights",
                     value: "97", unit: "% average",
                     change: .init(tone: .neutral, direction: nil, text: "Within normal range", note: ""),
                     chart: .range(.init(mins: spo2Min, maxs: spo2Max, avgs: spo2Avg, lower: 88, upper: 100, threshold: 94,
                                         thresholdLabel: "Dip below 94%", labels: letters, names: days.map { "\($0) night" })),
                     footer: [.init(label: "Lowest", value: "\(Int(spo2Min.min() ?? 0))%"), .init(label: "Highest", value: "\(Int(spo2Max.max() ?? 0))%"),
                              .init(label: "Dips below 94%", value: "\(spo2Min.filter { $0 < 94 }.count) nights")]),
            StatCard(id: "hydration", title: "Hydration", symbol: "drop.fill", tint: .cyan, context: "Today",
                     value: "1.8", unit: "of 2.5 L",
                     change: .init(tone: .neutral, direction: nil, text: "0.7 L to go", note: ""),
                     chart: .waffle(.init(percent: 72, note: "Each row is one 250 mL glass", glassML: 250,
                                          times: ["7:10 AM", "8:30 AM", "9:40 AM", "11:05 AM", "12:30 PM", "1:15 PM", "2:40 PM"])),
                     footer: [.init(label: "Glasses", value: "7 of 10"), .init(label: "Last drink", value: "2:40 PM"),
                              .init(label: "Streak", value: "12 days")]),
            StatCard(id: "cardio", title: "Cardio fitness", symbol: "figure.run", tint: .red, context: "VO₂ max estimate",
                     value: "44.2", unit: "mL/kg/min",
                     change: .init(tone: .good, direction: .up, text: "2.1", note: "since June"),
                     chart: .bullet(.init(score: 44.2, lower: 30, upper: 52,
                                          zones: [.init(from: 30, to: 35, name: "Low"), .init(from: 35, to: 40, name: "Below avg"),
                                                  .init(from: 40, to: 46, name: "Above avg"), .init(from: 46, to: 52, name: "High")],
                                          history: vo2, months: ["Jun", "Jul", "Aug", "Sep", "Oct", "Nov"],
                                          historyLabel: "Last 6 months", unit: "mL/kg/min")),
                     footer: [.init(label: "Age group", value: "30–39"), .init(label: "Percentile", value: "72nd"),
                              .init(label: "Level", value: "Above avg")]),
        ]
    }

    /// Thirty days of weigh-ins drifting from 73.6 to 72.4 kg (the design's seeded series).
    private static func weightSeries() -> [Double] {
        var seed: Int64 = 5
        func next() -> Double {
            seed = (seed * 16807) % 2_147_483_647
            return Double(seed) / 2_147_483_647
        }
        var out: [Double] = []
        for i in 0..<30 {
            let v = 73.6 - 1.2 * Double(i) / 29 + (next() - 0.5) * 0.7
            out.append((v * 10).rounded() / 10)
        }
        out[0] = 73.6
        out[29] = 72.4
        return out
    }

    /// Eight Monday-first weeks ending today, Sunday, November 22, with a 23-day streak.
    private static func streakSeries() -> (chart: StatChart.Heat, active: Int, thisMonth: Int) {
        let count = 56
        var seed: Int64 = 11
        func next() -> Double {
            seed = (seed * 16807) % 2_147_483_647
            return Double(seed) / 2_147_483_647
        }
        var levels = (0..<count).map { _ -> Int in
            let v = next()
            return v < 0.24 ? 0 : v < 0.46 ? 1 : v < 0.7 ? 2 : v < 0.88 ? 3 : 4
        }
        for i in (count - 23)..<count where levels[i] == 0 { levels[i] = 2 }
        levels[count - 24] = 0
        seed = 29
        let minutes = levels.map { level -> Int in
            let r = next()
            switch level {
            case 0: return Int(r * 14)
            case 1: return 18 + Int(r * 11)
            case 2: return 30 + Int(r * 14)
            case 3: return 45 + Int(r * 14)
            default: return 60 + Int(r * 26)
            }
        }
        let monthDays = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        let monthNames = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
        let weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        func date(_ k: Int) -> (month: Int, day: Int) {
            var month = 11, day = 22 - (count - 1 - k)
            while day < 1 {
                month -= 1
                day += monthDays[month - 1]
            }
            return (month, day)
        }
        let names = (0..<count).map { k -> String in
            let d = date(k)
            return "\(weekdays[k % 7]), \(monthNames[d.month - 1]) \(d.day)"
        }
        var months: [StatChart.Heat.Month] = []
        for row in 0..<(count / 7) {
            let dates = (0..<7).map { date(row * 7 + $0) }
            if let first = dates.first(where: { $0.day == 1 }) {
                months.append(.init(row: row, label: monthNames[first.month - 1]))
            } else if row == 0 {
                months.append(.init(row: 0, label: monthNames[dates[0].month - 1]))
            }
        }
        let active = levels.filter { $0 > 0 }.count
        let thisMonth = (0..<count).filter { date($0).month == 11 && levels[$0] > 0 }.count
        return (StatChart.Heat(minutes: minutes, levels: levels, names: names, months: months), active, thisMonth)
    }
}

// MARK: - Preview

/// The block with its sample cards, the way an app drops it in: it fills the space its parent
/// gives it (here capped at 370 × 680) and follows the system appearance.
struct StatsScrollPreview: View {
    var axis: StatsScroll.PagingAxis = .vertical
    @State private var cards = StatCard.samples
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        StatsScroll(cards: cards, axis: axis)
            .frame(maxWidth: 370, maxHeight: 680)
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(StatsPalette(dark: colorScheme == .dark).canvas)
            .geometryGroup()
    }
}

#Preview("Vertical") { StatsScrollPreview() }
#Preview("Horizontal") { StatsScrollPreview(axis: .horizontal) }
