Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965290;
	b=1+0F7yrG7fwVmHoD5QQDAwEAz3oqyTtCupSGlIu0ol03gn2MTs7AEeY6i+UiTkcuFcOH
	 nuzPkeA8Rqsuj/pYMFT+Nw+fASKMZk6+osY9F+VG9GHSU5AhdSbQXf6K/Npw5VapmvxXx
	 gL2PRXA+T25HonnldQo2x2o0cssLwfVdXFOVq7Dj3Jj/eZn/E+dPZ+cjCdLi9vtVT5CB0
	 Q8ysepWzrbYvQNmFZrImXigFkGv9bWwubmZXW/vqvuImKUuhtldmohlQg0pfuJqJ5az0c
	 e2FnFnb6aQ6HO35AT+lB34qkIDzCdanSyd9mOk9KzIuxgBJN1Mj8oTw2l+OEhxAZ8WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965290;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=w2KvU5/ztCakEAI8QoVhjMQbcbrcQvwEv7xhRW1MO+4=;
	b=JiYA/3LSwTi3mGOlLg0oqNj6boLMOWIjoNrgZcUd/vd05fzsa2s6zZoduVUpk3+lGbnP
	 dM2mEnR4SBOKmIG2qYuRzSgpwn/w5Md4oOePG7Jyxy0hMqBGjxKG9iJebk6RzeQPrrlGd
	 49FvB//1IvAglbA0x8E2kFhIJx4fNc2u5BSE00A6X3q+ON+CmCJ1e0nbUFFIFyVj4//ta
	 G657QCa2ikMrXHirjwFX82fGNk2XZV0wDTo5Ma2wJiHeTKxEKFJ8VOVEb7tlkWuBOPBCP
	 vjNRUlpl2cexlOPuuW+M7r+kzIm3g637Wcx0Sr76duyiAJKFqNZy9WnmM1zKJFsA4qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=DWtYfQUZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DA0606A31A;
	Fri, 11 Dec 2026 05:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=DWtYfQUZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796965289;
	b=Fctl/aYJOrKLx0aO5y5BPBTKsjxzzbkfTbYCC5ulE8OLoQEOoomCu8KoeeJVRjJ2VrdK
	 YgqIxKY8H5nfEPYptE3OeLS894hb3bBWxuF+hPi9bsphLCEtW5szsfUcvGd5T4wULCiPi
	 p5YpcXjZ2la8Ezd3aVPQAvJP+xvGOYHs7kGMk/fly9pwGgEjLTVYrUMQ2Pe2dX9hA6s+A
	 zVVep1CycS43FKJFuC2P+FIhx9VeIWqJRmFXqy8QPTet9gTKYMEgbQ3kNNawnOo9viapr
	 EHXULGEg3H5vxbIC38Sird8dY9gaHITt3aaB5D/WLXl+WM3CdHKzBEWNjULgYHNK7Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796965289;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=w2KvU5/ztCakEAI8QoVhjMQbcbrcQvwEv7xhRW1MO+4=;
	b=Zjm4qzU01qwQytscHn+0Zw26kavjXesHfcyPqp14bv/5vAgDyN+W9BKVFmLuRS03SjJR
	 BN7jlQPmiv2vFDZ5Q+8yBt1r0YPlXiVvHMTbUxAxfuq4DmcY9xs7E/kH5kEWz+X8OnZSo
	 93DpC7lE/TXtqJaJoNvA8asjcp/STZvJOmUBWvyyTDfLAgoYyQ5YLfHj45xdNHruiQbx8
	 htE+KI1WZNwCTR2ueF+3tsPVt8KH1RSW0SHRF4zxGFEXEGH28J64DkwqO4cbVH2iK4yVm
	 JYb02MjVaTOB98btHp1XwwDAWo6JZKCrIAeO7eAzpma60nX4GACeg3a7yoRU1lacuQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 228EB1F00A04;
	Fri, 11 Dec 2026 05:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796965289; bh=w2KvU5/ztCakEAI8QoVhjMQbcbrcQvwEv7xhRW1MO+4=;
	h=From:Subject:Date:To:Cc;
	b=DWtYfQUZr95BCB+4EMiujKeakgTAI28SylSEDMOousHthmYL7CnWFnsTMFkkPGePw
	 FpJenwyY8sxcLAw/HCYCX2/+rS3Sa4yNzYyfybaFZbfWDJEL3tPPinohDul6fG9f4m
	 EjDBsRBQSc3BMoo7WH+SFAqzymV4qXtE9o/zk2RE=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75FA952505;
	Fri, 11 Dec 2026 05:01:28 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Subject: [PATCH RFC 0/2] Input: add native Unicode character input events
Date: Fri, 11 Dec 2026 13:01:25 +0800
Message-Id: <20261211-input-v1-0-f241b15db982@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQpAQBgGX0Xf2dbuKsVVeQBXOVh+/A5Lu0jJu
 1scZ5rmgifH5JFHFxwd7HmxAVQcoZtaO5LgPjC01KnSSgm2674JIw3JLEmzgSRCuzoa+Pw+Naq
 yQPNLv5uZuu094L4fRsND+m4AAAA=
X-Change-ID: 20261211-input-b0be09369fe0
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>, 
 Harry Cutts <hcutts@chromium.org>, 
 Peter Hutterer <peter.hutterer@who-t.net>, linux-input@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Qingyan Li <soragoto@soragoto.io>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796965287; l=2163;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=ZB+df5vzJXPPT/mYHT5v9Y+DscKxiTNUhdRV/GVroX0=;
 b=27W5eUVfzpwdqcMK67T3dvDFEoK+GJJveZL+Dt/vI3ox4w+Dy/aqx4WOltUkTaBSaFRO8oB8q
 ogD2q7z91aICOMpP4ehYHngG+P/kYbCwlOHF4oueJ0mFjix8tzvEP5p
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

The first patch adds an input-only MSC_UNICODE event. Each event is a
Unicode scalar value, and two events with the same value are two
character submissions. The HID page is limited to UCS-2, but I don't
think the input ABI should be.

For HID, I've only hooked up single-selector absolute arrays in
keyboard and keypad collections with ranges that fit the existing
usage table. A new selection generates a character, holding or
releasing it does not. This doesn't require any HID parser changes.

Does reporting characters at the input layer make sense? If so,
would EV_MSC be the right place for this?

I used OpenAI Codex to help generate the code, documentation and
changelogs for the proposed Unicode event and minimal HID mapping.

[1] https://docs.qmk.fm/features/unicode
[2] https://www.usb.org/sites/default/files/hut1_7.pdf (section 19)
[3] https://lkml.indiana.edu/hypermail/linux/kernel/1408.1/04313.html
    https://lkml.iu.edu/1408.2/00989.html

---
Cryolitia PukNgae (2):
      Input: introduce MSC_UNICODE character events
      HID: report characters from the Unicode usage page

 Documentation/input/event-codes.rst    | 17 +++++++++++
 drivers/hid/hid-debug.c                |  1 +
 drivers/hid/hid-input.c                | 52 ++++++++++++++++++++++++++++++++++
 drivers/input/input.c                  | 10 ++++++-
 include/linux/hid.h                    |  1 +
 include/uapi/linux/input-event-codes.h |  1 +
 6 files changed, 81 insertions(+), 1 deletion(-)
---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-input-b0be09369fe0

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


