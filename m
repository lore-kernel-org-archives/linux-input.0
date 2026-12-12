Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797077070;
	b=pHKDNlTOwrSLNPDklFKZgw9nAxnxTcg6Mh3/Q3OyFycz1A2aiS042KPd/g49hCDy3B0O
	 T76SvLvvodxaP6KAASsTKjbSnwgcFUkSWwoU89EufqwfFiINyM7VbJc01rSQSsNGdEJHo
	 9kCX6RjQ/dR8SFGSiJkxCW5OHANZn9Os55stAMFd3ydQoksd/BYGO/vXJtI9EpXEGXnHX
	 EtVvShv8fmGlIHbCmcQCGKj8bsgcwtxWkSj4XXeL0lAuQWHRBae+CXWiyUHhDrJLiwLqa
	 NbLVdnBTU9R5hn+zB6p3Afg5xRZC28A52TvH5WgIoKGyPYvAaIs2NfMWysRj5g+1tIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077070;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RQ3hmUJs9aTQxrahwfs+kab4ve1Wlt91SljniH/ZMbU=;
	b=akWCQdW6TqYaFkeTHQsMS9fcSeULWqrv8lP1PzQwD511vH2PrQgNWZTmqxZFv5ifgNL4
	 PTt0CBk77DHEr+8gwmJlN/J0iiRwl3KzVD1Ll5PnpOPAvzLtJs5v4cSJdZA1aUUhzBFMY
	 zt08ra7FHWsIsMU766O67snXQaZ6O8vhwilpqNP8EDvWhR5DT6bziy3iL6XTsryWodIHA
	 tHlSI1l09ahIiARugbHLbsscETSDIqAw3LBg7mCUpuXJd/jwmOnYrcPzS9zxVbBZLFmGB
	 LKx+aiOKL0iibZqYOkASMvOOlRhkY16RLTTUpqU4M/JesJjjSveQtEQooKn2TF1blgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbrnuVWe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1845C606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 12:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbrnuVWe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797077069;
	b=vPE2BVasCOv3rpdf7RX8MPXzhJFpnolhkcOPSD90Mx+b1lK5yhaWqqwkRx1PCxJs6wvi
	 7yQgKdIxkwH5J6hA9qg03uEWxdFIUVVGdXZKy8DeSwFRLBUiX4uTwF3mB4ZBpV6laMSV3
	 zYNEA/mRYMzAjiF8A2l5brUYObmzEi1WAdfsuTMkDj4oO7WZGhrFtnI8m5MiYuHnWxLV8
	 jYPv/Uhnk+wPPbM8gBmRJD82AlxBbxKq5wZfRgzl3y2KM/m/CK2siba/WbtAdIOnCBV9P
	 3zykGhMXSwBJqUy2Jsjsaa6bps16VX2dr14I0/8nhk1j5JWtjpKohptgPgsOkhpEivg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797077069;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RQ3hmUJs9aTQxrahwfs+kab4ve1Wlt91SljniH/ZMbU=;
	b=imsZUpcMj4Qw/MYz/ozbW2FmOb5LoOTQfZ3x2rp3ZJ+VMXXJShYlA+xXZLrUoTOO0vei
	 mc+VMVK0DuKdhIzA5u8uL9QUCGh6Kc4gHS3xZMmzbqXKhP4KAxpczuTQDLK9qhUYuwzvO
	 fnW562WYm0bCAbEzA8BsPd/ocT9Eau6d4k34AhIYsqRHu+M974xcr0ygWuKBrDMUtALRf
	 y/kAIZrtsRK/52/kVytTnajl1j1W7tVx2sddXOwLg1IRvsVfTEG9sm1v4dSLtsdQDhrSB
	 Q8UNO8yZss7TmFAaMD+mXdNMLyuUKsIfbu417KhA/A5yFoTAFs4XwMQ31WXI2B3z8Cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1ECAD1F00936;
	Sat, 12 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077069;
	bh=RQ3hmUJs9aTQxrahwfs+kab4ve1Wlt91SljniH/ZMbU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DbrnuVWe3XMJbJGa1Ynq8SjxnxJ/gTfHMBct7ctIyvT9ONDpvROJRVtZz+f/Mhiyp
	 /y3tZOYtSLa2HAKsuAGUxqKBaLOvlg6LUF9Hwm28j0YUQa7XaGDiAxNxB0cMMkX8ea
	 c03HemJR5lGXOMgbAMWohLA5MNH5HRymRC+WB8K6ED3H6zH9QSzjoy8nXspQQBj1Ck
	 /xPpeUBh0bRJfcGvmM+h+XiP+p30sfxTWyRZqXZGLvIJOUtjlBs9GEMUop9GXlhpx4
	 s0+3hMbmvfuejfVB+92aA6nAHfBxUnGAqQ+zbcAXZpUCxOATtOCDRLzZghOWxwaiQU
	 I8+yMi6ai937g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B9D952E3F;
	Sat, 12 Dec 2026 12:04:28 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH 0/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless +
 7.1 support
Date: Sat, 12 Dec 2026 20:04:25 +0800
Message-Id: <20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAyF4atI1gaaUQrjVcSFjrGTLlQSWywyd
 3esyw/e+w8wVmGDpjhA+Ssmy5xBZQEh9vOLUcZscA/3JEcOo4wYfyvrjrZJHihSVdPgiX2oe8j
 HVXmS/R9tu9v2Gd4ctqsEKZ1wLcaKdgAAAA==
X-Change-ID: 20261212-hid-hyperx-stinger-1341b91e9c4a
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797077067; l=1698;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=qVOjNlpHZ5Hf2ehYP+OAibuzJ1aQ8wHSSwQI1I4ZVq4=;
 b=OyVKBmLdTopnAoWvfGohPHth0zQCAgN2wP9uR7Y2Hv67MlLnKL93plJK0MwLuQ+Gfx507H+xn
 0nqG0Q2WO8JCJMiZAtuMG/rEI1j7X+h9AgnM+646RKccAFgRu+O8u26
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me

This series adds support for the Kingston HyperX Cloud Stinger Core
Wireless + 7.1 headset (0951:170b) to hid-hyperx.

Patch 1/3 prepares hid-hyperx for multiple device types by factoring out
the shared KEY_MICMUTE emission helper and adding device-type dispatch
with no functional change for the existing QuadCast 2 microphone.

Patch 2/3 adds basic support for 0951:170b: vendor flip-to-mute reports
(Report ID 0x65, bit 2) mapped to KEY_MICMUTE, asynchronous wireless
link reports (Report ID 0x64) wired to usb_set_wireless_status(), and
filtering for firmware power-off mute and power-on Consumer Control
glitches.

Patch 3/3 adds POWER_SUPPLY_TYPE_BATTERY reporting via Report ID 0xff
feature polling while the headset is connected, along with CONFIG_PM
suspend/resume support.

Tested on live 0951:170b hardware (Linux 7.3, x86_64): verified sysfs
power_supply reporting (capacity, voltage_now, online/offline
transitions), UPower integration, and PipeWire KEY_MICMUTE toggling.

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
Veltos-Core (3):
      HID: hyperx: prepare driver for additional HyperX audio devices
      HID: hyperx: add HyperX Cloud Stinger Core Wireless + 7.1 mute and link status
      HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1

 drivers/hid/Kconfig      |  12 +-
 drivers/hid/hid-hyperx.c | 666 ++++++++++++++++++++++++++++++++++++++++++++---
 drivers/hid/hid-ids.h    |   3 +
 3 files changed, 642 insertions(+), 39 deletions(-)
---
base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
change-id: 20261212-hid-hyperx-stinger-1341b91e9c4a

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


