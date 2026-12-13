# Krypton Transmute - App Store Submission Checklist
## Price: $1.99 one-time (no IAP, no subscription)

### Files Ready
- [x] `src/transmute.ks` - Main app source (Krypton)
- [x] `src/engine.ks` - Conversion engine
- [x] `src/toolkit.py` - Python stdlib parsers
- [x] `assets/AppIcon.icns` - macOS icon
- [x] `README.md` - Updated with Kryptic Ice branding

### Screenshots Required (App Store)
| Size | Status | Notes |
|------|--------|-------|
| 1280x800 (light) | ✓ | `screenshots/app-light-variantC.png` (glass variant C) |
| 1280x800 (dark) | ✓ | `screenshots/app-dark.png` |
| 1280x800 (light, dropdown open) | ✓ | `screenshots/dropdown-light.png` |
| 1280x800 (dark, dropdown open) | ✓ | `screenshots/dropdown-dark.png` |

**Note:** App Store requires 5.5" (1242×2208) and 6.5" (1284×2778) mockup screenshots. Use iOS Preview to scale existing screenshots.

### Metadata Needed
- App Name: Krypton Transmute
- Bundle ID: com.krypton.transmute
- Version: 1.0.0
- Minimum OS: macOS 14.0
- Category: Utilities

**Description:** Native macOS converter for images, documents, audio, and media files. Written in pure Krypton language with Kryptic Ice glass theme. Supports 200+ format conversions using macOS system tools.

### Privacy & Data
- [x] No data collection
- [x] No network access
- [x] No analytics
- [x] No third-party SDKs

**Privacy Policy:** App processes files locally, no data leaves the device. No privacy consent UI needed.

### Enclosures Required
- [ ] App Store listing description
- [ ] Support URL (github.com/t3m3d/krypton-transmute)
- [ ] Marketing URL
- [ ] Privacy Policy URL

### App Store Review Checklist
- [ ] Screenshots uploaded (5.5", 6.5")
- [ ] App Review Notes prepared
- [ ] Keywords: converter, image, document, audio, video, media
- [ ] Category: Utilities
- [ ] Age Rating: 4+ (no mature content)

### Technical Validation
- [x] Build green with `scripts/build-app.sh`
- [x] 200 tests pass with `scripts/test.sh`
- [x] Dropdown uses NSPopUpButton (non-editable)
- [x] Glass variant C baked (light frosted, mask-top 175, veil 0 alpha)
- [x] Ad-hoc signed, ready for App Store submission

### Submission Steps (Brian Approval Required)
1. Update Info.plist with App Store-specific metadata
2. Generate proper screenshot set (5.5" + 6.5" sizes)
3. Create App Store Connect listing
4. Upload via Transporter or Xcode
5. Submit for review

### Commit Ready
Current state: All polish complete, tests pass, screenshots captured.
No further changes needed before Brian approval.

---
**Blockers:** None (ready for Brian approval to submit)