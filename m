Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.84.188.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986576;
	b=Y5bb3oLINfn4CTcNVJWIDmxYuW1ZZMpBzJiaAd5zu1qLYMyq+jGdc3c/k1fBmgdBxpTa
	 mX09UJPY88dTnkwWZPnf+YBxv04sc5EWF9aA9hqJkBekc16IKOn23frUm+F6GIUTwre3v
	 MA7yTZVjXXrFU8PeKGsMzIOsr43bPm3siyS7QqYF0Nw80cW+9I40wbpDpVpDKeKp5nMCR
	 eN+VeKpIluL6lEQxoUDrWaP2enifvFQtXaPpVUsOX/dsoHGCeaDJdQcLvdvGMZSI93Pge
	 Zz4bmABQGM1gNMYsGzbZj06MRC9BD9hbN/d+JWsxB4XCRxxrIGYgFTRXgXt3HZIo8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986576;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKSg6iMbX0u3bfGqa5Z0k5RxvnJmW2kFiGjoqIDqnaw=;
	b=b6urEuaik27g9ItXJ8U4JLUlzgqQnMIEAAAhTZ8eT342L4PU/vNdZz5HCleuRJH2V9hC
	 jynbiuyA6nQoRhMC6i4xzgCANPbWAbPvacHgBWMr2bjzsF1ONDmMgazsmUC8WFohpybut
	 VB+9OJ8ggOhVYBwGYvyDpciSPlwanTr2+qlMQCsc9qHlSCEjdMemvHGMTRD/BoeaHIxNL
	 QbMgnpgJ4uuquPXLvwrtlqiqJlvdjB008+MLQ3k39IxB2ntNekyJneI6/6OxWcqe4KYTr
	 fIDoUqzqvONNgTmYyBHrPIo5YEaP2C0EHkUwVeqaRWMU6B+ySv/F15dKrDHUqY5B09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=badrani.xyz;
	spf=pass smtp.mailfrom=badrani.xyz;
	dkim=fail reason="signature verification failed" header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=RY5+U8f7;
	arc=none smtp.remote-ip=62.84.188.63
Received: from smtp.secbytech.com (smtp.secbytech.com [62.84.188.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5B3606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=RY5+U8f7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=badrani.xyz;
	s=smtpsecbytechcom; t=1797986573;
	bh=YmjoYEf+qqE8ONsaTkMSvo5NLngrglaR0D2zXrJG8qI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:From;
	b=RY5+U8f7wIM5dcEKRRzEeIBa3qoB3ama9Y6mvPIjuHiTPsSlMPgMvRCma3lOpC+xN
	 dtrkaTreTmpB3heDDi5XjNHn2OjlC0cFtfgqUh7njNMgBaXtocAiztM7SHK1Ma6xFs
	 Lp5kildbuq4Sw69MKKVIBcGZLHiU2pM3LHHb7EuNzjCDk+zmyXWqcTkGcXt1AaLqrx
	 8U6Cx9i9V3ZPsMukdDRuPexiw4/hp03AjgLa3Hflu25P+yPZzizc/JNv2Yh5mz9D4s
	 goCxvrHol6iMaulOYVryThgDDCR4pSGt0hIUcqsmTVZzKx/2+FPYyYccZdvFzFoiFo
	 tHJJKtzxKM/Tg==
Received: from fedora (ipservice-092-209-169-233.092.209.pools.vodafone-ip.de [92.209.169.233])
	by smtp.secbytech.com (Postfix) with ESMTPSA id 4jvCrs3y1Jz3x25;
	Wed, 23 Dec 2026 01:42:53 +0100 (CET)
From: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
Subject: [PATCH 3/4] HID: multitouch: add support for Lenovo Yoga Pro 7a Force Pad (04F3:3355)
Date: Wed, 23 Dec 2026 01:42:30 +0100
Message-ID: <20261223004231.74857-4-ihebeddine@badrani.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223004231.74857-1-ihebeddine@badrani.xyz>
References: <20261223004231.74857-1-ihebeddine@badrani.xyz>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The Lenovo Yoga Pro 7a Gen 11 (15ASH11) features an Elan Force Pad with
integrated support for the bundled Lenovo Yoga Pen Gen 2. The device has
ACPI companion ID WACF2205:00 and device ID 04F3:3355 (vendor Elan,
product 0x3355) on the I2C bus.

Its Win8 certification feature report (Report ID 0x06) omits the vendor
usage page declaration (0xff00), leaving usage 0xc5 under the Digitizers
page (0x0d). Because hid-core expects 0xff0000c5, it fails to set
HID_SCAN_FLAG_MT_WIN_8 and assigns HID_GROUP_MULTITOUCH instead, which
falls back to MT_CLS_DEFAULT. Usage 0x000d00c5 is non-standard in the
HID Digitizer specification, so rather than altering the global report
descriptor scanner in hid-core, handle this defect via a device quirk.

Add an entry for 04F3:3355 with MT_CLS_WIN_8 in mt_devices[] under
HID_GROUP_MULTITOUCH. This enables Win8 Precision Touchpad features
(contact count, clickpad buttons, hovering).

Using MT_CLS_WIN_8 here also preserves HID_QUIRK_INPUT_PER_APP (which
MT_CLS_WIN_8_FORCE_MULTI_INPUT would clear), allowing hidinput_allocate()
to assign distinct "Mouse", "Touchpad", and "Stylus" suffixes to the
separate input devices created for each report ID.

Reported-by: Matteo Guenci <110395587+matteo-guenci@users.noreply.github.=
com>
Closes: https://github.com/linuxwacom/input-wacom/issues/519
Signed-off-by: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
---
 drivers/hid/hid-multitouch.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 29659c939..04aa589c1 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -2440,6 +2440,10 @@ static const struct hid_device_id mt_devices[] =3D=
 {
 		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
 			USB_VENDOR_ID_ELAN, 0x32ae) },
=20
+	{ .driver_data =3D MT_CLS_WIN_8,
+		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH,
+			USB_VENDOR_ID_ELAN, 0x3355) },
+
 	/* Elitegroup panel */
 	{ .driver_data =3D MT_CLS_SERIAL,
 		MT_USB_DEVICE(USB_VENDOR_ID_ELITEGROUP,
--=20
2.56.1

