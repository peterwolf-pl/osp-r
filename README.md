# SocialStudio AI (OSP-R)

Native macOS 14+ application for Instagram and TikTok publishing workflows, AI content, analytics and ElevenLabs narration. SwiftUI, AVFoundation, Swift Package Manager.

## Run on macOS

Install Xcode and Command Line Tools. Then:

    swift test
    swift run SocialStudio
    bash build-app.sh
    open dist/SocialStudio.app

## Configuration

Enter credentials in Settings; they are stored in macOS Keychain. Never commit tokens.

- Instagram professional account: Instagram Login token, account ID, supported Graph API version, instagram_business_basic, instagram_business_content_publishing, instagram_business_manage_insights. App Review may be necessary. Reel publishing requires an externally hosted accessible HTTPS video URL.
- TikTok: Login Kit token with user.info.basic and video.list. Display API retrieves authorized public videos. For a private/internal tool, export video and caption and publish manually; Direct Post is not implemented due to TikTok's eligibility rules.
- OpenAI: API key and a Responses API model with structured outputs. Review generated content and consent to sending post captions and metrics.
- ElevenLabs: API key and authorized voice ID; TTS may consume paid credits.

## MVP

- Paginated video statistics; missing metrics remain unavailable rather than zero.
- Local JSON snapshots and draft persistence.
- AI captions, title, keywords, hook, CTA, narration, recommendations based on statistics.
- Voice generation, preview, source-audio mixing, MP4 export.
- Instagram Reel creation, status checks and explicit publication.
- Manual TikTok export with captions.

No automatic OAuth/token renewal, automatic scheduling, hosting, image/carousel publishing, video-frame analysis, subtitles or multi-account management in this version. API integrations require real credentials and verification. Mac UI and AVFoundation require testing on macOS; core tests can run on Linux. Use bash build-app.sh if the script is not executable.

Official documentation: Meta Instagram API with Instagram Login; TikTok Display API and Content Sharing Guidelines; OpenAI Responses API; ElevenLabs Text to Speech API.

This is an initial source-code prototype, not a production-ready signed distribution.
