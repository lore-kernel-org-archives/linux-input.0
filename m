Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134918;
	b=kBpBx+Q9anLN7xFBRXpv45vq/0h/SaeQJ3ZjKowvCAE2qE6TGvseap9IuLrewqKmAetw
	 FTIGdBY/X7ftX+OX8eNc9Lbds1hEBvvp86EH6UdVXm6HxIHVxb870/lsl9Ym469Ij1m8m
	 kDehBd0QKRlkhvCT4J+M90Dp5isdvTv/3QEkPllOkKMZDf6qn8dXDHzwbeLIDiytlzdaO
	 GZIeLylHPcTl8o4+2M7Ewj1eTgsvwFnRZlMPqtGnVUO7oJAD3cxcV3oMkct7Z0BD/+vhI
	 PTAlcdK+Td1eRHQjbXhcY/yRa12i0RwjyUy8yB7sClroujRd3PFyV4vGOsWvKI+fMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134918;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kq/rTXkS6aiRi84CNlqY8FtLFXSZirBICfhVDs6PpWE=;
	b=tUJmUnFb0DxOWTZKNDBcuUqaPNHfIsc9cxL7b3TfJOmmeknIpz6L8vKsDgRycKReFAmc
	 O2F4rYXMGTDdo/EHY7aW596hvHaf3rhS7ABIJXnjvuS1KKSdIVEHSDwAXCI6gEbmHi4k8
	 XYG1L5Xz0ypxAG6jLdmm3+eRkPeRyXKGIbyu6XqLFbihVU8IBKURsDV7iG4mLClPeZy9X
	 G7/2n2f9Yj//QTYWxWlGbzGSAAuZ1MoHLrj+mcRAaEZfIr6WTsz2su1OmZKLDUbJTALhS
	 xGetXry6DQyCkXXsmXTeBZJDtiyioLCvJwBBzlW2IaHR2aH0SgEDrg6++3ItS6C3r+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msh.ge;
	spf=pass smtp.mailfrom=msh.ge;
	dkim=pass header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b=P1yIWK5J;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18BD606A32D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 04:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msh.ge
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msh.ge
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b=P1yIWK5J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=msh.ge;
	s=protonmail3; t=1797134913; x=1797394113;
	bh=kq/rTXkS6aiRi84CNlqY8FtLFXSZirBICfhVDs6PpWE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=P1yIWK5JNzYMPyqf9vsCPEr1cqhQzfq2nEmIX+Qzo2kbryl5HGi6Vyf0AyG41CTio
	 dh+A1GriPQ8NBqWOCf9PfR71wEreawfeuCmXwIywolyJsA7AJ/sV7Qf2pmlfqD21uG
	 znuYPjDChFiNPoPu/917qNYzS+gteBXvqb/yVYxCr3g92p/RwlSsHD9QcJpbc/UmDZ
	 FCBMTHegxcocFloVVu5MeXZZNbv+eV7Z1HSfsBnjLFZf4TqzwrHjH/LoVeykAd+HkL
	 ibWCOvxuV/iAv7PyY1QmZGit8OOleFS/4PODdl+BdXYIhX643yMYu3ojcz2SvPjAa7
	 gRw6OuVLObHSA==
Date: Sun, 13 Dec 2026 04:08:24 +0000
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
From: Mirian Shilakadze <mirian@msh.ge>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, Denis Benato <denis.benato@linux.dev>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Adolfo Rodrigues <adolfotregosa@gmail.com>, Wankey Cheng <chengwq@flydigi.com>, Mirian Shilakadze <mirian@msh.ge>
Subject: [PATCH 0/2] HID: flydigi: add driver for Apex 5 and Apex 6
Message-ID: <20261213040946.80995-1-mirian@msh.ge>
Feedback-ID: 170041685:user:proton
X-Pm-Message-ID: e0fc5ef2ce28ec97da425adb2c9bc2bf9624c29b
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Flydigi Apex 5 and Apex 6 controllers report their battery only through
a vendor HID interface. Their gamepad input is handled by xpad. This
series adds a small HID driver that reads the battery from that
interface and exposes it as a power supply. It does not acquire the
device or change any setting, so Steam/SDL keep working over hidraw and
through xpad.

Patch 1 adds the driver for the Apex 5. Patch 2 adds the Apex 6, which
uses the same protocol with unnumbered reports.

This replaces Denis Benato's "HID: flydigi: add support for vader 5 pro"
series [1]. Denis handed the work over to me in that thread. I wrote a
new driver from scratch and none of the earlier code is used, so it
does not carry his Signed-off-by. He agreed to this off-list.

The Vader 5 Pro is left out for now. When SDL drives it over hidraw,
SDL's rumble stop is sometimes lost if the driver's battery request
arrives close to it, which leaves the pad rumbling. Other vendor
commands sent close to it can cause the same. This was reported to
Flydigi. The Vader will follow once it is clear how it gets fixed.

Testing:
- Apex 5 (firmware 7.0.4.5) over the dongle and the cable, by me
- Apex 6 Pro (firmware 9.0.7.6) over the dongle and the cable, by
  Adolfo Rodrigues
- Steam running through xpad and over hidraw at the same time as the
  driver, with rumble on and off, no lost commands
- bind/unbind stress and the unnumbered path with uhid

The driver code is written entirely by me, by hand. An AI assistant
(Claude) was used to correct the grammar and wording of the commit
messages and to help write this cover letter. I reviewed all of that
text several times.

[1] https://lore.kernel.org/linux-input/20260915171425.11058-1-denis.benato=
@linux.dev/

Mirian Shilakadze (2):
  HID: flydigi: add driver for Apex 5
  HID: flydigi: add Apex 6

 MAINTAINERS               |   6 +
 drivers/hid/Kconfig       |  12 +
 drivers/hid/Makefile      |   1 +
 drivers/hid/hid-flydigi.c | 554 ++++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-ids.h     |   4 +
 5 files changed, 577 insertions(+)
 create mode 100644 drivers/hid/hid-flydigi.c


base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
--=20
2.56.1


