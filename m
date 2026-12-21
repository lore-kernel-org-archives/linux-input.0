Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835138;
	b=a8xuPC2dpic6Qs+9DG1+M/5Ihui5nUcTAS1qom3BxuEhWxnsJ8+MtPnsZEYVtKdKvTRj
	 W12Tr9bR6RpsbKwWHacCrxpUug27CgzTvUjraxPhMUC2TkaCLhhGlIHfyOuVt0ffF2oPA
	 V9PSZ5FWpf69hgNNZsJw5pTw9kCBjsi5C8sYShB7pmCVk6MaYBbpNvOFR8IEFcRzylgFM
	 asgr2shzQjqrGsSSXO1Qd3p89jm1DB9dF31rquZzDPWRobVcA6Max2D0esD0ktXWVum6n
	 ihJpQnK8qO1R0R3JFU1ZMs7D3ybD8MoRRjAyCUEIG3oHcCsPkY/pcwEbcJJdI1CeFUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835138;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=Bl3G/IXzlkIJ/+BUwwHutwijG6xPaXt9/qgAFAAp7oo=;
	b=hTylVfNb+yTHuN/1ft66UWHTbExPH9DWfKoAcg0KatHYGu0HXpd+rYuh/rzWYZ6hrlta
	 mwb8tKrKymHfzIovhp6A2TtleOCNAzXIzonGP9R1WwIELMwq1prKrdvFR0JAWLzgEy3C8
	 p4OIKLHzgHEFxc7Dknd8KX8uikUx+ticdVR+6DyBlVWP+iz25gOvR6If/aC+Yp2CKlVeA
	 yvhFqp3Ta0gmhtrs9EMsg7PbmVoOp7OR4sKvsBBxZ5q4EQtpGvlAo5nrC1Uihn2bSs6se
	 Z7oims6fj3h0+jJBrnXEsRWuGT7W8LcfpVt1J1kALVskJnt1oYUqmVqiztrfXNZkAwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=ZdYUQEON;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148B0606A31A;
	Mon, 21 Dec 2026 06:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=ZdYUQEON
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797835137;
	b=CVXnfyjdD6lHsA+ujGsKnsiKltMZyYcUKjQbRTjOckJt4ZiFiOmQ09LQ02+DTPEDa4WE
	 uCFo7h1FpprCCHldnhIucMC9UwcnODGWADkwvFwaLFhPiGNcagj6M9VAABSiEYqUcaA7q
	 2yMsGs174Nqu4vL5V6fzeV7cBDL7zA4Me2lMCwU4hWZ7CbmB9HNp6AI9sSzGg19TvKEKf
	 CVPHG65IBUT4LtoV2s+TiGcGoIQzf+VklZnl6vLqUlQDyfgXbtzIeLhApU/6pl9S/eIOX
	 tS3Ps+XBQAjShOPEfW/E33Ccq1KCoFp/ueU0K3wCjfN9kfDnHOwW+d61G856pFT10Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797835137;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=Bl3G/IXzlkIJ/+BUwwHutwijG6xPaXt9/qgAFAAp7oo=;
	b=kGVx5UVRrwn8xMqwhaFkgZjvLKJ/4wR6CH7t0fLk8W+GwiGESmGLwhlV2q3ReQsv5g1G
	 of3PfugcQG9jEJ2HLosRUyjeO/jlrqqNqR3mmQn8/IpAnbsDRhkbitbtYEE5X0yhxjWzc
	 kHxbbeRiqVIxM3D/T55Rz2vky1bwkCfxXbCvnLoatEInOp9Nf0Ad0SLAQl6zvW6R3C7Dp
	 Oe0qK8SijP+2V7Aqb6i5eLocyg3bOKqyWk1ZUOdNLmTqjv2tsH24AbnDyMkaTKqHizFLU
	 cqjVWu4CUBc2bgVL5nnZ+b4HmmUtQxM7wT+va53pDcf3w6BBsL5UIAvHjAUPIEkxQqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB42E1F000D9;
	Mon, 21 Dec 2026 06:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797835137; bh=Bl3G/IXzlkIJ/+BUwwHutwijG6xPaXt9/qgAFAAp7oo=;
	h=From:Subject:Date:To:Cc;
	b=ZdYUQEONz+pMJBZJ25MWchzmzU6EHmDpEdRgLEyqLNstxQ5dbBPRwZxGfDt8yq46P
	 TdikxfXmMVI/IWw4MedBkTqd7wTyAMODe8DW81w9EItSY+Q/ld9GXuWP4WEN68E/Z9
	 PTlUYCH3JaxfkU4QVufU9y5Yd5AR4sSlOUjUS80c=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 411BB55F4B;
	Mon, 21 Dec 2026 06:38:56 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Subject: [PATCH v2 0/2] Input: add native Unicode character input events
Date: Mon, 21 Dec 2026 14:38:44 +0800
Message-Id: <20261221-input-v2-0-bf0391d6103d@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Nyw6CMBBFf4XM2ppOVSKu+A/DwsJUxphC+gqG9
 N+luHN5knPPXcGTY/Jwq1ZwlNjzZDdQhwr68WGfJHjYGJRUNSpEwXaOQWipSTanujEkYXNnR4a
 XvXPvfuyjflEfyrgYI/swuc9+lLB4/82EQgqjzqjxMujmqto327gcB0rQ5Zy/KbSrdqwAAAA=
X-Change-ID: 20261211-input-b0be09369fe0
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>, 
 Harry Cutts <hcutts@chromium.org>, 
 Peter Hutterer <peter.hutterer@who-t.net>, 
 Qingyan Li <soragoto@soragoto.io>, linux-input@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797835132; l=3340;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=avQkovFlPdhHPEhmcE/J+RNrq4YHQCPQFx6gdTrkDas=;
 b=hGfU2kN3DPoFUcaLtIOVBvRVBx36m5zzzB3omwLwf00tQuQXX1ESSMfvTrIt9o+50OUoZ9o8J
 pB3jPZs2RY2BZiQA9mcfNswz/YjybzfiRmtwJyn9Fms0qklt79M2t/S
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

QMK has UC(0x03b1) for entering a Greek alpha [1]. Its Linux mode
sends Ctrl+Shift+U, the hex digits and Space by default. The keyboard
already knows which character to send, but this requires an input
method that understands the sequence.

HID already defines a Unicode usage page (0x10) [2]. I'd like to get
these character values through evdev. Mapping them to keycodes runs
into the layout problem that came up in the Hyper-V clipboard text
discussion in 2014 [3].

Qingyan pointed out that v1 throws away key state that we already have
for HID arrays. With a key on a programmable keyboard mapped to a
Chinese character or a mathematical symbol, it would be useful for
userspace to see both transitions for repeat and modifier handling.
Devices supplying resolved text can send press/release pairs instead.

The first patch now encodes the key state in the low bit of the
MSC_UNICODE value and the Unicode scalar in the remaining bits. The
HID patch passes through both transitions, still only for
single-selector absolute arrays in keyboard and keypad collections.
The HID usage page is limited to UCS-2 but the input ABI need not be.

I haven't added state tracking to the input core. For SYN_DROPPED, my
proposal for now is that userspace forgets which Unicode keys were
held and tolerates unmatched releases. That doesn't recover a key
which is still down, and we don't have the equivalent of the EV_KEY
releases on suspend or inhibition either. Is this sufficient, or
should we track the held keys in the kernel?

I tested the press and release paths, modifier events and the HID
single-entry ranges using uinput and UHID on UML.

I used OpenAI Codex to help generate and revise the code,
documentation and changelogs.

[1] https://docs.qmk.fm/features/unicode
[2] https://www.usb.org/sites/default/files/hut1_7.pdf (section 19)
[3] https://lkml.indiana.edu/hypermail/linux/kernel/1408.1/04313.html
    https://lkml.iu.edu/1408.2/00989.html

---
Changes in v2:
- Report Unicode press/release events instead of character submissions
  (Qingyan Li).
- Allow singleton array ranges and skip surrogate usages (Sashiko).
- Add missing Signed-off-by and Suggested-by tags.
- Link to v1: https://patch.msgid.link/20261211-input-v1-0-f241b15db982@linux.dev

To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Jiri Kosina <jikos@kernel.org>
To: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: linux-doc@vger.kernel.org

---
Cryolitia PukNgae (2):
      Input: introduce MSC_UNICODE character key events
      HID: report key events from the Unicode usage page

 Documentation/input/event-codes.rst    | 25 ++++++++++++++++
 drivers/hid/hid-debug.c                |  1 +
 drivers/hid/hid-input.c                | 53 ++++++++++++++++++++++++++++++++++
 drivers/input/input.c                  | 12 +++++++-
 include/linux/hid.h                    |  1 +
 include/uapi/linux/input-event-codes.h |  1 +
 6 files changed, 92 insertions(+), 1 deletion(-)
---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-input-b0be09369fe0

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


