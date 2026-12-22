Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941237;
	b=zjUp6eZRA2xKKfH7FLI2lAFWYy3q+2J99YYQ+D3f1IeF09ilg4yyG9pIgnSAtss/WHb4
	 kFcSMNY5KygST23tgBpgTY8QSn/vnkB6itbu2Wi9DqIfCMy603bBPNNfk7AS6G3SnAcco
	 2b/+cnm/StOF7SNst3key9CTkvTSrSDUKb0KmLTsUEq9s4SF67M7puVI0HX1M/jE2sjL2
	 iike0E9kLCgAKmA5cuHFttTm63hbIn/9cp6nKcmTrSnCk5cQ2D58sLs5368DTRCNYn2iw
	 F4t6/VwNIU+Iw3ls44rHEER67ZXtjl7vjJd3pDib7U0kpNZr1aCnEARcltKBvVl9LCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QmXeyOEp0DvUTRCTecSZi8dp4Z8ro/obET+M0fbjiiQ=;
	b=MQLnhCacyK3GOw23kH/0yp5c3OXTlhzzH6a8i0qH0c9QA8YrqO192pSymeOTW5Bbmppe
	 P7MwSU80nlIuO71FEePzr1799UzTnee1njw8mDEl7rMbqCfN/b+Dn/U8XEFQqMSf3q9uh
	 N7Ww2ZMkPGow7Y5s8HdMGlkH/+2oUrk2LYDTUIelnw3BneJj/LFdM9TYmoKa0injtzvXc
	 ru7jhyzg4+mnMg5C/IQlyOrHJNJGs079DkyFZmcI/ponOP0xVg/aZ8LuX+kK+Xcso2YEK
	 SlyLxp9bZCh1qD/al1lzSIyia3zwXvRFEjAgWT6xZ7kscfROKfHc2ctdRQQtOrN53yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwlPpTcl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C639C606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C639C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwlPpTcl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso6782965e9.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 04:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941235; x=1798546035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QmXeyOEp0DvUTRCTecSZi8dp4Z8ro/obET+M0fbjiiQ=;
        b=cwlPpTclk2cNhSuOW6QD37qRtVnlhOkHvdasyuAD2pbxynyTi1PKWPjf6sy9Z0C8Ff
         tAwadDCDYOmUVdq1P+wfOnrGfogkHPx28/IsWZJr2EO2ly92c3A+nnktpbbhHb/v8dj7
         M9FteGnwTO8Bt+s14hZpyAlbxtuPpRA31r9Odl4AeQTcAC60+SC2Ag6J/k60mAsjd8m3
         RbKa8rVOU73q1NUh76Bm+nHE5C0kWRdZKXeW4PBH789DaYRrYRTteljI8OudGiKswDLm
         k5ORqyrxJYKsEjKrHrIdtVfIZH1su9E/gpHykFaCJgNjDn3hxKbe75h3oYBEZ8BUjd6F
         QeTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941235; x=1798546035;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QmXeyOEp0DvUTRCTecSZi8dp4Z8ro/obET+M0fbjiiQ=;
        b=KKJsLPJwBiev91RfJ01wVAC8jxdqfF7HWtuz2FcEF1l4VM2rPyQdPLPGLVij/Map4U
         RrpNUn771Cz0JcK1PRrgjOyqIGFj0KHgee82ZfSW/74mhA7pduToE7J+6wFsBUdmKWru
         3k57NT8VNrm7b45l9bwO1wLVAqG4RkOQgKkqigcEq41tDkUe6LX2gO8GbPB4996/gUt7
         GD3iU+vknYlRj+xOtwxQbl1l6DG1dj+G4WJWOg/p9I79ak22n2nLtpuU3q0jNTlFpIRZ
         FfSHtUEZ2F/Bg/MDa14okwz38Z75/agj4Rfw+FP9l1gx7rnYVP4Dd+MHDQo1ZQdAsURs
         qdyw==
X-Forwarded-Encrypted: i=1; AL+hErGrz4eeV9/ZlIQmh/Fk6d99dIEjtMgkbtCmCExUoNrKs+i5ryLLyVZK2Vkw2fEYPKWV0JlmHhUNQ/ShQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKOK8mA/WoiYRPxNgCeO8GYFSxyBkVd/2HJ1Mgsdq97uxI+3jl
	XLqpIRi+sKXqxL6vU2F1opRb9x+nNXNFMPt31pshlKBkzQvnkEqjvoTs
X-Gm-Gg: AZFdTZfMZb/2mLuVdevSPHV9a0stMU6CKLRjbbTADpxvyxDhvBjg+xPHzSLdOZazz3+
	in7uoG4w56S9ftMgyQJf0twkQCHBDVnBxmu/wMVRZgRJtn/Qm3MAekd766KAwfu6JeGRi9ah/44
	OnYS98Xh5Uxbuoza17afuEX1bZ432OmYeEu0Q+Pkt8hHaZO92zNDOenSla/yKi0Gi7r6ZbXerAp
	XPGA35AZt3n62SR9RVeS0B8s/UhrtVc9IU9NZ5D7YHF2rdb7Xy94DPj+DWCVjCFUKs8eR136JIz
	wpg51dhCDvYj9Q36Pk9ClzLp7VEWl6x4TM0vKngdNFimNbp/8rl8u+DZRx+nxhSNS0g5/4IBgFO
	38ICAToFZh7ZNt2PmRUjxDHjR79Oqo3xKx1fnkb+1CM77YDYQik4HHdCjwcl0jWtyEu40OyN82P
	+5i3LhqXR/1yWlZRtQmhXASc8eMPptYpW7XJJsxKllFbRkd9JgjFPKA2mXFUohZLCGxVg9fgbeP
	w4uh5gsjjIcB0zEZroXHfzJDe+IPpq5Bl20xAmApot80nP1Kbqcifsrcb57CxvcC/KJncTq9CkX
	NYtRWEnqW7ZmXAcZwWtNseGovYsnBxoIhLgiBMu2jmYHpSBb6OaA/W1cm2kUr7ByAFN0UnyKkCH
	Vnz2hkCk=
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr32257045e9.20.1797941234978;
        Tue, 22 Dec 2026 04:07:14 -0800 (PST)
Received: from mantas-hp.netbird.selfhosted ([78.57.10.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm2613617f8f.55.2026.12.22.04.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:07:14 -0800 (PST)
From: =?UTF-8?q?Mantas=20Misi=C5=ABnas?= <mantas.misiunas1212@gmail.com>
To: basavaraj.natikar@amd.com
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	linux-input@vger.kernel.org,
	mantas.misiunas1212@gmail.com
Subject: [PATCH 0/2] HID: amd_sfh: Enable sensors on HP ENVY x360 13-ay0xxx
Date: Tue, 22 Dec 2026 14:07:10 +0200
Message-ID: <20261222120712.39442-1-mantas.misiunas1212@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

These two patches make the accelerometer and the tablet mode switch usable
on the HP ENVY x360 Convertible 13-ay0xxx (Ryzen 7 4700U, sensor hub
1022:15e4, board 876E, BIOS F.28).

Testing: I ran the same two quirks, together with the 32-bit DMA mask that
mainline already has, on Ubuntu's 7.3.0-23 kernel. My build also contained
a local hinge angle workaround, described below. The patches as posted are
build tested on mainline (W=1, no warnings) but not boot tested there.

I have two questions.

1. Sensor mask

Patch 1 starts only the accelerometer and the operating mode sensor,
because that is the set I tested. The gyroscope did work when the sensors
were started in reverse order, so the magnetometer may be the only problem.
I have not tried accel + gyro + op. Would you prefer that set, if it works?

2. False tablet mode

This is not addressed by the series. The operating mode register (C2P3)
reports mode 3 (tablet) when the open laptop is tilted onto its side.
amd_sfh_tabletmode passes that on, so the desktop enters tablet mode and
rotates the screen. Values, decoded with struct sfh_op_mode:

  position                         raw         mode  angle
  laptop on a table                0x00200741  1     116
  open laptop, on its side         0x5025f4c3  3     844
  open laptop, while tilting       0x60260773  3     119
  folded, landscape                0x60261653  3     357
  folded, portrait                 0x5025f4c3  3     844
  folded flat, upside down         0x60260003  3     0

So the open laptop on its side and the folded one in portrait look the
same (844 is presumably "unknown", as the hinge is vertical), and the angle
wraps from 359 to 0 when folded flat.

Locally I enter tablet mode for mode 3 with an angle of 200 to 360, leave
it for mode 1 with an angle up to 180, and otherwise keep the previous
state. A change needs three polls in a row. That works well here. Is this
something the driver should do, or is there a better source for the
posture? I can send a patch if the approach is acceptable.

The HP WMI tablet switch is no alternative on this model. It stays at 0
when the laptop is folded.

Tool use: I used an AI coding assistant (Claude Code, Claude Opus 5.6) in
an interactive session. I asked it to get screen rotation and tablet mode
working. It wrote the diagnostic builds, the patches and the first draft of
this text. I ran the tests on the hardware.
I am not a kernel developer, so detailed questions about the code may take
me a while, but I can test changes on this laptop.

Mantas Misiūnas (2):
  HID: amd_sfh: Limit sensors on HP ENVY x360 13-ay0xxx
  HID: amd_sfh: Add interrupt quirk for HP ENVY x360 13-ay0xxx

 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.55.0

