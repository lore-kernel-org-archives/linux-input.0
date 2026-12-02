Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796246606;
	b=Y+P2c+tBWY1mNTmqAxLx/22mqMYOWZpFdXesvbAjG5/4Df5WVyHqVK74X6aJBFBBrxHV
	 rfj83xDC6HTybLgnjom++89fAgndUJeY+4+27RMVz8MUhM8Ig8VPWHzZrBVCd8c1WuI/V
	 jy7FWo5rabk+bu1EnYEFOQuoOCwnZGdkxpYz7afsEmkTa7A9Yub0XlIbLoF3X6YGmEstc
	 BjOKspmCS0Ke7uf9ut4qUyWYyiMVEWIfmXSmXZglzL9tQFWAzBaoAixs5mfoSxTqrgTDt
	 TEKn5uUN4LVSRySLd+dluDLmVwZjpgVrjWJryVpeb38H8QLxGKpibpFAAQ9tCf4XFEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246606;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rTMX3Re1jCPH3fOFnaGHzLEacw6+XB6gNdUdR3544Tc=;
	b=EfCu6foznBGKEtfN9wCXRqZxgoEbJDz/NKLSL5y1Z+hWTbmit/Lg7CI/KEjCX+Z4Ih2v
	 b82liIL+28fGnOr8Wea0iZYTJRo51XDRqXD7qyty1/4u52Dvi6iGuIFi3qNqHCP7w/B5q
	 g42Bp6xpoGhpAxiuKYiIDgvl+v1cSzRtOJzq1UHVvBrYlCJN9fvqw7Eio6iNAIHjDADQ1
	 eeZekAof6wwViye5VuP3V1256SpS+mtX28HiIwQwrukpdMWgnXSUfI8JUShv7p2EgyowU
	 c18y/I81RImRpAagVgFxSdAmVbnnwFpjXg7yoEIMq+OggeAtB1M2mGZudIEFTrQcIiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiTZ4+rv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8D6606A322;
	Wed,  2 Dec 2026 21:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiTZ4+rv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796246605;
	b=eKMlLAvJGlD+iGiZ6j0YDnEnd2pWRDI2+NDFSLx8XeOWNu18Z16X+8HmLXl3nVkc3OIO
	 Szo+lPxRpW6BaNfvWznY26F1uNqp/9xHzyLdyPX9sCov7+bcinY6tgdopedOkpHD7+HEE
	 RlrW9acwSs5dnQXyBnRL3/lfdreA9rWLaTj8mtjVFfTg7mRmegCxPkfQFetFZxQGzvZmE
	 8DfU/U3xIDXCsfsxw0jLZhC7ZlRLJkxcq54ZzXkI2lwwtCNuqigUUrfynWtr9gBQpDApM
	 RCkNWmqqoZoO//zzfGIysOBibf94QnVCVTIddvENkYMPl/AIRiB8+XJqElmBIqbt99g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796246605;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rTMX3Re1jCPH3fOFnaGHzLEacw6+XB6gNdUdR3544Tc=;
	b=K6I8A758iofxNeUtuydMu6kUU3u/lP0wkOyoemN0HCM9COHURro+pySVlCgl1tNg4orq
	 x50ZJbmBrn89A1FxuKLU7z7ahS3AAJtwConlr79KNQgieaKHovQK01s6P02mnEgC6+qr9
	 dZwCgSO5cqOKXjb5e5ETMIthNWmOzSL6fOZXk1XJX5SzvXItsI9lCSpC2GDN8nC66nuub
	 JSHhwsULfA6P2FXtgwyPfO0W1f04cybhbO/eeXYJjd0BRNnIDY+Oeb5jPuCholX2Jz8+N
	 i9L75wJ4Q4hYX0Kh7ZIAaCqvz3G7f1+Q8ml6IDz0voIQbI9XIWxPAB26eJruzJRQjyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B57181F0089A;
	Wed,  2 Dec 2026 21:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246605;
	bh=rTMX3Re1jCPH3fOFnaGHzLEacw6+XB6gNdUdR3544Tc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eiTZ4+rvBmaBCBf5fYQoSFISIycVEFv0L7jzGZTjh6k7IEyFjFVTRbvK7s9Z79S1U
	 ZWMie8yw++yhLPRX6c3PuP+bhjB8Iv0vKXMCzB12akKLMhSz/INJXCm9NpwgU66GtQ
	 BpRHRaTA4qJ04hUmr1AdFu0NaiSfQbSen8KOtOk6QvKL+D9JZHsogprboZm9o3bkLD
	 vbNZH4V/ZSDYT6zOtIYHhrTcuGSDHKBbC7lE8r6nQUEuzlWzW8Oa8lbXhaUKkLz1UB
	 rz7hDKg0ysY3KxvG3x7HrGJn4JbySbYsyjmIHbzgPhOlXtn2sqhTgyzdi3SsxqUQuq
	 9bd20Wh4CvuYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 301F74F679;
	Wed,  2 Dec 2026 21:23:19 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Subject: [PATCH 0/4] HID: bpf: two fixes for the device event buffer
Date: Wed, 02 Dec 2026 22:22:27 +0100
Message-Id: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPbsQJdjYVykeTJw020OURKUgv
 nujvQx8h/kPykiCTM/qoIRdssyxoKkrcmGMb7BMxdSqtmvKcJCJ7eIZO+LKdvMeibXqtdGPThn
 tqFyXBC/fO/sa/s6b/cCtV4vO8weJM1XbeAAAAA==
X-Change-ID: 20261202-hid-bpf-event-buffer-40948476084c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796246553; l=2165;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=2WciLxBPLI18SGVUMsFosk4yPnZF5qEB1zNnej6U7yM=;
 b=J82gjl1ZUMJfg4iiYV3Lx7l6AHr669LUM7X9COv77bm43wVIrBBL0dOTKm5sUYzRQGIcF3Ty1
 FIbtL25BuFuBayvwbR5XixNYXq5tEpzt6UoTg6etot+fjcayXNRiFA0
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me

Two bugs in how dispatch_hid_bpf_device_event() uses device_data, both
from 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF
programs"), each fixed with a selftest that fails without it:

- a device whose own report descriptor is refused gets a 0-byte buffer
  (ZERO_SIZE_PTR) when a struct_ops with both a report descriptor fixup
  and a hid_device_event hook is attached, kept after the fixup's
  reprobe, so its first input report oopses (patches 1-2). Found with
  the Apple Siri Remote (4th generation) over Bluetooth LE.

- a report longer than the device's report descriptor declares is
  copied whole into a buffer sized from the descriptor: a slab
  out-of-bounds write with the device's data (patches 3-4).

Tested in a virtme-ng VM (QEMU, x86_64) on hid/for-next 47d0d5ce3cfc,
with the HID selftests' config and KASAN: tools/testing/selftests/hid/
hid_bpf passes 50/50 (2 skips, as before) with /sys/fs/bpf mounted;
without the fixes, the new tests oops and trigger the KASAN report
quoted in patch 3. Not tested: the hid-tools test suite, and the
patched kernel with the real device (its HID-BPF program avoids the
first bug by attaching the report descriptor fixup before its other
hooks).

The analysis, the patches and their commit messages were written with
an AI coding assistant (Claude, by Anthropic).

Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
Yassine Ouamer (4):
      HID: bpf: don't allocate an empty device event buffer
      selftests/hid: test a device event on a refused report descriptor
      HID: bpf: don't copy a report longer than the device event buffer
      selftests/hid: test a report longer than its descriptor declares

 drivers/hid/bpf/hid_bpf_dispatch.c      |  18 +++++-
 tools/testing/selftests/hid/hid_bpf.c   | 107 ++++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/progs/hid.c |  53 ++++++++++++++++
 3 files changed, 177 insertions(+), 1 deletion(-)
---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 20261202-hid-bpf-event-buffer-40948476084c

Best regards,
--  
Yassine Ouamer <yassine.ouamer@proton.me>


