Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083294;
	b=Oo1R67IyoLweNdzqFKt0/mPQC/6tbQdgiO6PFqLG3VntBsykjEOdCkors3JD8Kp5VBac
	 5FlsQHwNtBh2kpOqEIXYbYBLYJk+LXGrlhaq7dAWsJ5zAcavrlqoVAzVPaZ268wNndgp6
	 bjBTNLfV9eh+tgALuSJ1ws8ariIZSZzXIoHe/PFRM4bdantreSc7AGD8xxXmiz4d7+jmr
	 pTfHNuAHF9bGq/7P92OLU9ot/qix8Us4cBIiGg6TcMUQHMZk24zEp7uLxf4pL6Sr4552X
	 6FBkTiqQc/Izft4E56Bl33p6j6pK8oAxlJJbydvdaFXsRj1ytbqraiAY+DiZmwaCtfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083294;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=4S6WDhqLYN+Q1UodwtvMbz5cWjO2GXU+mqVbPeZsUlo=;
	b=qHAEktlTzCjO2PePZWGc8CD3XSshs+1me6GYW3p2xvm4zSF8AFEIZG2RKwkg8UXB/mdn
	 Ao/QpniEtFPUH+E23YcETpG0kyw3wBFI9+kCOa+g4GqtOUFfjqcyAV4ayQN5b98Aa3FIf
	 pAaGjtjaWc0/FjDFIvXVKT9QXGA4Hvt2M5nSa9wdz7LKUiM0nIF39oE2ri7dq0N6QKbpk
	 SEohOkt7u/qTy4AY4ZPM2+rTcMR8g+M6Bwa9+bk9G9ODTMP5WzxIUvr5t2zj2NaLd3/F2
	 93YSJ2TP7w+H5mznb1/Ww6rBo0lF2NVJyosoOPEE3Acy9L3DM4H8DePD01i+i/DB4Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=KFurIeKg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
Received: from sender5-of-o50.zoho.com (sender5-of-o50.zoho.com [165.173.182.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C609606A31F;
	Thu, 24 Dec 2026 03:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C609606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=KFurIeKg
ARC-Seal: i=1; a=rsa-sha256; t=1798083275; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aXclmimq1rWPB42w0snKp8/MP/U4iNlc0cU5kZrNdmRHNq6271lYGxLeeDCdl+MbsN5C/JsjL/K0vyS488IHaLHBT5wsrxz3VSFL+MwVqpwMXPz8LQoAqQCaVUFKN8PqUR9sq8nDkQUts3r5H/gxI2hzow2Q2KNeXmEuBgPa6Zk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798083275; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4S6WDhqLYN+Q1UodwtvMbz5cWjO2GXU+mqVbPeZsUlo=; 
	b=HfBt2mUgmXVAqS7ZZ6UtulFp+0m76kcW8q4pf6aRACxNHjW/tFddSvi4BJErQ7W6b2af2JFHICmzK6llAO0KJTsCn+RwJiMu676sVwqqINoKnKRsKjaOOzPW7HZNk5mhLN6tGH9DQ3Z8mDD5/kauXnTZeos9GmfuxMbc8mR8eL8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=KFurIeKg4ZiJDxtE+D7fn2haZMn+heyBuXOawg79izD1tIjK80no0oZoR7Znt7SE8UAZZI4EhQBfaRsMAzRny5Og7xXfKEXEbw1THi03Q3zc5a02JBeQdcjy0FlpjcYGkn2IOuATgRHo6MaT/PSUgahj6rMDqrZzbRDj/MSnr9U=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=4S6WDhqLYN+Q1UodwtvMbz5cWjO2GXU+mqVbPeZsUlo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798083273774651.5944727046357;
	Wed, 23 Dec 2026 19:34:33 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] HID: hp: Add support for HyperX Cloud Alpha Wireless
Date: Wed, 23 Dec 2026 19:34:14 -0800
Message-ID: <20261224033418.3235929-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

This series adds support for the HyperX Cloud Alpha Wireless (03f0:098d)
to hid-hp. It reports the battery level, the charging status, and
whether the headset is connected.

The headset reports the same information as the Cloud III Wireless, but
with a different protocol. Patch 3 moves the protocol of the Cloud III
Wireless to a struct, with no functional change intended. Patch 4 adds
the protocol of the Cloud Alpha Wireless.

Patch 1 requests the charging status before the battery level, so that a
headset that is found while charging is not reported as discharging
first.

Patch 2 registers the battery only once its level is known. With a
pending fix [2], it is registered without a level first, and UPower then
ignores it. I've replied on Stefan's thread to ask him to fold that
change into his. I'll drop mine if that is folded in.

The series applies on top of these pending fixes for hid-hp:
- [1] HID: hp: Battery naming, validation, and suspend/resume fixes (v3)
- [2] HID: hp: Do not report a battery level before the headset sends
  one

Tested on a HyperX Cloud Alpha Wireless:
- Battery level, model name, and charging status
- Turning the headset off and on
- Turning the headset on while it is charging
- Plugging the charger in and out
- Unplugging the dongle, and plugging it in with the headset on and off
- Turning the headset off and on during suspend

Sofia, I would appreciate it if you could help test on a Cloud III
Wireless, as I do not have one.

Changes in v2:
- Patches 3 and 4: Use driver_data as an index into a table, and check
  its range in probe. It was a pointer, which new_id could set to any
  value. (found by Sashiko)
- Patch 4: Do not leave polling off for good if usbhid fails to reset
  the device on resume. (found by Sashiko)

v1: https://lore.kernel.org/all/20261224005825.1716517-1-brian@bmak.me/

[1] https://lore.kernel.org/all/20261217215752.707057-1-sofia@schn.dev/
[2] https://lore.kernel.org/all/20261223114215.2112485-1-stefan.ghetu@nxp.com/

Brian Mak (4):
  HID: hp: Request the charging status before the battery level
  HID: hp: Register the battery once its level is known
  HID: hp: Describe the Cloud III Wireless protocol in a struct
  HID: hp: Add support for HyperX Cloud Alpha Wireless

 drivers/hid/hid-hp.c  | 203 ++++++++++++++++++++++++++++++------------
 drivers/hid/hid-ids.h |   1 +
 2 files changed, 148 insertions(+), 56 deletions(-)


base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
prerequisite-patch-id: 2338956a0d2d7d4747ec724119feed6c77207c2c
prerequisite-patch-id: 332855adedc0bffa7209b2d14e883c81aad98329
prerequisite-patch-id: 54602ef82ddfd38ff260b394c2c17f8f092b025c
prerequisite-patch-id: ab51ef29b3029b0cd9e0d1feae2c84ce81e5f912
-- 
2.56.1

