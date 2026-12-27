Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798387067;
	b=Mkf6iefChpJQQTdWb5k5/RnLuJrTN8EeF6iXkmJM1fZz2I+JplkkZ6SART8KBrYLWayJ
	 u8DvXEPrzC4qgOiZgl7TOF7pBtpvNGkmTEsPF2/MwsQViPuuktctgpVVOLMnwGaAbpyNb
	 m15pOI/kdPNqLlGSzmDHrBnf49MwNtEy4ZglHxU/J7pugd2SC9P0ihVsS3U/lFOIL7iYe
	 yxlTfWLQN0OS/Pq51cqQXJbkmqwy4He5UgdpqS1ZfXh1ONpn9RFQ/CA3nFZ0Na0ZUiEGu
	 lfRwEy3HXD98xf7ApJhgcbJgReQNpa3QZ0zelXbEU8pWMwNB104x+FLnHZkeX+OwbDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387067;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QHr8qAdfRlkaxlTedfD3EM3dB/3aqG1Gpx/ccCB5dTc=;
	b=sdgAbpFLd5DaTjprDQf1R66VAaOZjcB9miHnXOKlEeJGvMyXmhBZKnzmsbPI6OVrGASm
	 m0WsXUlg0+8nqaloo+Amc0Pr5V/ItsKifIjVW6/LyxI5WISEvVouES17uhcTDBHRU52qz
	 qQ2MneoxACQ81PZHk4HJZol5KJiM7oLJa8pQaCrPpqNw6A93lnbjZVGtmcEqdr07jsDJ4
	 Lfx9f7t1AYDBrlbBkLRVkEvV8gGAicp3tpfqG8g1urea6xK/ffQ9PMtYgnXkka0t32izK
	 cgFGwQffm7jFlrKPtOI4gTLmYJ2ebyYzJeB6is8Xw++Bp6JO9tUKsKZ5mS7liue6Qxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y601Ci5W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AA4606A31F;
	Sun, 27 Dec 2026 15:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y601Ci5W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798387067;
	b=X+rp8WIWNpRTFqukHy6ETCrxeOKbmDQx8w1wBMN02Zk0BCAryaGaFzpfZtyRKeJ8F7So
	 dpyJxixsjkemoLMt1vcesJi3LTCSyoREatCeJPhks7BLFsqoeyTMLDEZkslgN1SshEakW
	 IZnPDIr2hgzioTie6ki/tAbnmCDUuGkPtxSuy5L0F5XiFZc8k17iUljBErlzgOelHoy7Z
	 rONmEmJZiIRNMgRGHPTI4yeMv8Z3eG+z/oJDAgxoBUyqL1yTeqhald8Y3dYvTqWoTSwVq
	 1bs87ZEZFwMR6xSXwOngmAmWzGF65VIEcXvXKQPNaBfgXcxJHQ0JS3nV72O2+nTuSRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798387067;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QHr8qAdfRlkaxlTedfD3EM3dB/3aqG1Gpx/ccCB5dTc=;
	b=n/Q96XJqR5+VhlQifCQXY/NVrxR9++IiJgN/g0/OzMZOZ56mIXxx+ZvOvpRDVkr3KSIp
	 itmuyvspCU8KmhCnZugMTnWnVgsjQVNEcIP9tlWdyKai7UD5Pn8RcDosDrscwSrV5XQ1F
	 QEO6whBvrtF1jjo+dGKh+PDV2/y0Hs+vMM5KJJj7cziuYOnIyaRR+NEd7uMc2nj32O+qq
	 xw3CJKy/dYUQkeP/UvZlZh9YQboVT9ZNPWeESgmd1wDdIhKRLqmOunJwymOSvLlau0zE5
	 uxZwsJlVqkZqptboVVW2aejtbeHpR41M/ATtGYEetyMhkCawwE+aRibsm3+4DdwTkpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03D761F000D9;
	Sun, 27 Dec 2026 15:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798387067;
	bh=QHr8qAdfRlkaxlTedfD3EM3dB/3aqG1Gpx/ccCB5dTc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Y601Ci5WIZ4vvvorzPN5IMNQDvUvzuzbszv47B9PDkk5XJJs3uaexSsxu3yqNdneM
	 d7TwiiJb0fAfuperdKbCly7BEzOBi6lzIFWj0pN/+T/YjFBv2T9tk9J+IzkdEu1TiI
	 8hpfLgFdUTDnSPiJzxcQMHME50QLZMOBADIE5LlV8rMXcpaEL7URFIEpAQZTTH9eOL
	 he7MnL24l16qvM5HtYxIX4n4iuvu5H35CMDDMDbXNFrsB3NSrgfSMFgpxGIl83TDen
	 FpzujJQmIv+ZVCMtm+3MzNI3TyTklgCFmGqJtha5ymfdYQeZw0X4OE/Gvfpgx28K/u
	 ZNUUCAcUxaXxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D24858133;
	Sun, 27 Dec 2026 15:57:46 +0000 (UTC)
From: Jesse Guo via B4 Relay <devnull+jesseguocn.qq.com@kernel.org>
Subject: [PATCH 0/3] Input: xpad - add support for the Beitong BTP-KP20
 gamepad
Date: Sun, 27 Dec 2026 23:57:41 +0800
Message-Id: <20261227-xpad-kp20-v1-0-25261902da5a@outlook.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf52gsxDxKtHCcqwhKFGIILp70
 DvAe9ClqXREetDk0q7ngUhuICxbOlYxmhEJbNk7Zm/umrLZK1tj5+JDCSEtljEQapOi93+N0/t
 +y5s3IFsAAAA=
X-Change-ID: 20261226-xpad-kp20-0bf68f88ac02
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jesse Guo <JesseGuoTech@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2328; i=jesseguocn@qq.com;
 h=from:subject:message-id;
 bh=7uCs67XKvKemqiqgsdzV+LqbCWsByg8zkFgJrAhG7Vs=;
 b=owEBbQKS/ZANAwAKAdI5FmzbxivyAcsmYgBrMTV4BHiFr5x2xrQYinQM7G4+iuH8hBBY+gMKe
 D9ovYj3gZ+JAjMEAAEKAB0WIQQC4Tk8UXS6Y0KWYg3SORZs28Yr8gUCazE1eAAKCRDSORZs28Yr
 8uKmD/9w1op2zhjwkCN/Nu5XoOoon/BYlHeLZmg25fqV4bcYXNai+CsfMy2quZummzG7cx7+v/J
 2qsw7rbpqCkpH3Z5c/vs2SCp4OloQjLEonA+e4rBV0eL42EulgWcPU5/jTEsVISqqkbf4VCwWMD
 OFdU1yHGvL12mq6y0JGnt4X0yc/BYawThzHvLT1AiZ9wrFnu4TvkAOFTF0f4vHpyaeOYnIVE3vb
 a0r29GqcZAKRlL+zd/zkrjZlnDOhKRD94K6uQa62nc8V88tiQpIAeQBnIaIbNef8W6pbXKeBswN
 PLb7VnN+1P4Q0q4fwIBytnoTTvHzq3l3aZnNqbj2pbzNpzR6Ilq77b9meBlOyr9KkKaQOdAn0tN
 6yGd6+EDmKSXBzw/rkS6t/pia/YxyR7J1/NvxgIY3k95NBGDebtKMNAa2dk3RzpNsOQRrIgqH/N
 w27Pivh75rhHmv6QgCFVa2y6fkpB2lHOq8d9XJlEIR1Kf1NnQTsVPmrBEcnAkywHf6s+fVDXs7A
 qLR4Ri7dfmR4nnHaTwTqhNwxmLE9JE4t2uTCx9a2SwKPNXfYim/iOzIVVAb9itog2V9HAtB22rQ
 DxtMGkE09L5LTMUJDpYqRVRX86metqCKemVryEtDgcBobNvDXL+m0AnmK9TTyEJVcMkWX9+ahjz
 ABhPk/rIm/HwqvQ==
X-Developer-Key: i=jesseguocn@qq.com; a=openpgp;
 fpr=99FD0EC891CAE80A011478EB24068CA03442C4B1
X-Endpoint-Received: by B4 Relay for jesseguocn@qq.com/default with
 auth_id=2015
X-Original-From: Jesse Guo <jesseguocn@qq.com>
Reply-To: jesseguocn@qq.com

This series fixes an issue where the Beitong BTP-KP20 falls back
to Nintendo Switch mode shortly after connecting, both over USB
(20bc:5126) and via its 2.4 GHz wireless receiver (20bc:5128).

While investigating, I found two previous proposals: querying the
Microsoft OS 1.0 Extended Compatible ID descriptors by VegetablCat
[1], and sending a 7-packet interrupt OUT sequence by Zixing Liu [2].
Only [2] worked on my hardware. Further testing showed that sending
just the Xbox 360 steady player one LED command (01 03 06) during
initialization is enough to keep the controller in XInput mode.

The first two patches prepare the driver for this quirk by storing
device-specific flags as a bitmask and factoring out the existing
command submission logic. Neither is intended to change existing
behavior.

The third patch introduces the KP20-specific initialization quirk,
using the existing command slot (XPAD_OUT_CMD_IDX) independently
of LED support.

I've tested each of my patches incrementally on my hardware with both
connection methods. The original fallback behavior was reproducible
after each of the first two patches. With the full series applied,
both devices remained in XInput mode throughout the 30-second
observation period without re-enumerating.

I also build-tested each patch with all four combinations of
CONFIG_JOYSTICK_XPAD_LEDS and CONFIG_JOYSTICK_XPAD_FF Kconfig
options.

AI coding Agents including Codex and Antigravity assisted me with
test automation, log analysis, code refactoring, and submission
text.

[1] https://lore.kernel.org/linux-input/tencent_72D4D10513DFB685733F4F75EDA62F6EE107@qq.com/
[2] https://lore.kernel.org/linux-input/20260102030154.197749-3-liushuyu@aosc.io/

Signed-off-by: Jesse Guo <JesseGuoTech@outlook.com>
---
Jesse Guo (3):
      Input: xpad - replace the bool quirk flag with a bitmask in struct usb_xpad
      Input: xpad - factor out the xpad_send_command() helper
      Input: xpad - keep the Beitong BTP-KP20 in XInput mode

 drivers/input/joystick/xpad.c | 87 +++++++++++++++++++++----------------------
 1 file changed, 43 insertions(+), 44 deletions(-)
---
base-commit: 3bfda387372dbf0fb6aca8d59d1dc16eab36c874
change-id: 20261226-xpad-kp20-0bf68f88ac02

Best regards,
-- 
Jesse Guo <JesseGuoTech@outlook.com>


