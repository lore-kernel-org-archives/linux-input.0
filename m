Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.84.188.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986579;
	b=HxudXLhVMKQI7SHtkOm0MyEVW0oIzlsWOtz2xJJV8Pfo7DIclJtePtSDAq/Ze11d5YmV
	 JUzvC/lr+QWjreY7MXAOxCU9qa1dLoCSEf5bGef8Vflhw/pp7GSGWaaVUnubLvoJFK4I9
	 t3UzgI95/xX8AFuDaYVfp5IksC62yeKeZBuOhI8mef8F3u4NVxt/33o5w8xmWzNYfTva2
	 Vzn/kUQy+DvX04OhE3NRPzaJuPWIwRdY6GGVOwJVjmrIdqZR976W9jHmHAUAYdFJ65FYS
	 RZXN4mKijhC99KNoejZlAuTHXnzEygaX38tI3XW34JPL6GHfpVBsLwWJdVGO9BCvvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986579;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BW5uFmXd13wJZ81RbOhOXHcowyMNRc4Tenif+hIxBA0=;
	b=1cykzhC2hcOhUFhUjuW2e08igQ8y47NwWj6p7uRPV7wvPWz22Xa9q87kVobWNg/VY9dV
	 efcGbhB5KhlwSW7mZbGI+4RxlBgR6gnJgetBGZWxIZJgnWuAKOD4lHLtOgC4Es1n9MmOz
	 nhSQP9/yY1eqMcZiYd6zFGdl6aQ7YGJ0Y/sN0oqGyLvMLWJJqswh+TyN9dazr3T/xsmtt
	 pa35bj/7qXOStuDQ3KQh3O6A4FXp7YNV9YOFoI2JgSq1whYu05GROwTVPJYKUPL1r3cMs
	 J2nMv1XixP914NhzHUrtWg7fJlEQiMJWrzeTIm1gegBuihef/jv9qukxphsnA+kYzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=badrani.xyz;
	spf=pass smtp.mailfrom=badrani.xyz;
	dkim=fail reason="signature verification failed" header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=b7O+Qo9S;
	arc=none smtp.remote-ip=62.84.188.63
Received: from smtp.secbytech.com (smtp.secbytech.com [62.84.188.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B111606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=b7O+Qo9S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=badrani.xyz;
	s=smtpsecbytechcom; t=1797986570;
	bh=tQkc3Xp4XIQUTtXNVWnskN/1AOw7wF7hfSTXUDW3bXo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:From;
	b=b7O+Qo9SsSucyqaWwHM0d6oAAiRilGbBYOWExpDxX1La1XfvdlTJnxIDpFVAbh5in
	 rnRQwApbs7614hcRU5GHMKsUwbukBAQby1GWKIG4VDIJKUcz9R3urAwbmHPtznyOjK
	 UqVJ1AoT/wj+S0Ej8KZPKce6FlIOamqCAVlhFNBZ3o86dP0ltc9nSAyGYUiEUBr4p8
	 w2RYJbshRynyAu6F+OxuUV4D3v2AbjWIkAEwemk0GmUo3RXmeVe+aux3H4zP5GwYek
	 LyJPf0bjYGkdhyRsgab2WhHSV5ugHIyMAOVWjslfPborjxm1Bbhp0NZwknqTEnLIRg
	 5c/MQDJXTCzsQ==
Received: from fedora (ipservice-092-209-169-233.092.209.pools.vodafone-ip.de [92.209.169.233])
	by smtp.secbytech.com (Postfix) with ESMTPSA id 4jvCrp2h4zz3x25;
	Wed, 23 Dec 2026 01:42:50 +0100 (CET)
From: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
Subject: [PATCH 1/4] HID: input: assign 'Stylus' suffix for HID_DG_DIGITIZER application
Date: Wed, 23 Dec 2026 01:42:28 +0100
Message-ID: <20261223004231.74857-2-ihebeddine@badrani.xyz>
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

On multi-application devices using HID_QUIRK_INPUT_PER_APP,
hidinput_allocate() appends a descriptive suffix (e.g. "Mouse",
"Touchpad", "Stylus") to each allocated input device.

Currently, hidinput_allocate() handles HID_DG_PEN and HID_DG_STYLUS, but
omits HID_DG_DIGITIZER (0x000d0001). When a device exposes a digitizer
or active pen collection using HID_DG_DIGITIZER, the allocated input
device gets no suffix and shares the bare device name with siblings.

Map HID_DG_DIGITIZER alongside HID_DG_PEN to the "Stylus" suffix. While
the HID specification defines usage 0x01 as "Digitizer", userspace tools
(libinput, udev) and hid-input convention match pen nodes on "* Stylus".

Signed-off-by: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
---
 drivers/hid/hid-input.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index 20d4cd8a6..36b524a41 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -2088,6 +2088,7 @@ static struct hid_input *hidinput_allocate(struct h=
id_device *hid,
 		case HID_GD_MOUSE:
 			suffix =3D "Mouse";
 			break;
+		case HID_DG_DIGITIZER:
 		case HID_DG_PEN:
 			/*
 			 * yes, there is an issue here:
--=20
2.56.1

