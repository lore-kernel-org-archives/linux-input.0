Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895168;
	b=cYeJq3s5sGsIedn3e1SRCZmhkVi8/lDJJzTbPLAw4DmBdQH2W2SNwFbCSaLSyc6BrNKg
	 6STj0HAiFwf6RDN8QoYwf3xIeKGlZIYwyL72OHoeUnX6uJEOnbTUkrmCVtMRDFS/YKoSd
	 VApd0mWw0srS9PrHDzSuTZPtu8ykBSVcaJUKIKuhkeTVuVO+hocBcBt8CWPOmHmjGwaSj
	 bP7NR1Ikeyb0vX/+KYNEJpCR2NwZkQsantBJQXQFswUykemEQURW/IHNOrDdSvdImsutG
	 gfK4FhbiWkfeENiv2JvCi5mJIq9td/GmSck6bz01TwKwMLpjv9OTA8YiMUe4S8/PXUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DHSLMOMpzPSESCvBguZUYkbQhXF8xT/7n89M3XhE1Lo=;
	b=27rzDP8ko6TuywlRo/Ufn0D2u6hSOf7ZAv2usASp2tv2xY0KoJ7pd1bHHRgSXbccECRZ
	 7yzdgKO1hUdXK5lc+ZwpAJtNes9NTTyJ9z0glhOsKWcvFPDdFAI4OnYKgrZIbDEHBSFEg
	 G9Jto3OgIQYrKAqgC+WRLfpaX0CxlZg++n5dB+0IPISnxln52nES6zRLh2OWIVOUh07vK
	 8aakKZimn7EkHcAbdBXysxS2t/aaGtkR1WQNbfOhshaRDQ0KAaQEDsgPGkdgBEmstb/G0
	 0pU5d81CNUi/3uJi4V/sJFsN4Xz+sZjg1OF2fYxvOXpqKOQUuwYY04VgNSAHXeF4Xyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWlTDQVD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FA4606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 23:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWlTDQVD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797895167;
	b=L48deoaXsRH3SYwQ4ZFAq1U0BDiVxNFimvIPaDHm6zPDNarMFqxkZK2KH5mKsokzBfuP
	 UAAYwmHThQJ5raSjRL7RQ1m+sqhJ4MDqSiCvNmAG/sXNuwDJvWIDLciog1FMeBpPxiR9r
	 Xx1s7FTZGBGuFEvp3IppsZSSD99CCIx/uo4fuvP8/tbDQkaaZIPqheNzGYMWU9msuZa4A
	 CVKkUnDx3TLIJWAWIgXOAPdSTJzzrYrQ4VWsJQAjC5jPOufAFwXZ0Qsk0es/TkT+miex6
	 A6iSd29WcYrbmZ+21sMa8XIrCWeLgorQFlHKOHDA1VoaNIZKYsUOPR7UE2UAaevHvZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797895167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DHSLMOMpzPSESCvBguZUYkbQhXF8xT/7n89M3XhE1Lo=;
	b=usgFgLRstCnaRp5kILcd9/JxEhxFlrEQlHlg/18Jplsy8/k6pgYaCn3cZybFJyNjDmfG
	 9al8rRdn6pqfgTBUWSWx/xJKvcbhuAFmLBKduwLm+0BePZQjDH3T18xdm6GT+eNGc3w3m
	 O9J2f4ILyJOY4eC1i+YUw2laAi43yAmq/A8/HdbeXA6+mZkKggyKA39Xyh0N4wOZ8RXNQ
	 apPGYQ34Arf4HO9Io3NrJtqlj44THL9WThtqS5Ky5YNNW1xI8S+yQZsg7ZilAh8tTU/nf
	 GOPNyIWwmlPicZm2XujwVFvKSKiJYda9bZ0Y8F54IlXKZvztZDcyzjM/CGB+ni3T7UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D0ED1F000D9;
	Mon, 21 Dec 2026 23:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895167;
	bh=DHSLMOMpzPSESCvBguZUYkbQhXF8xT/7n89M3XhE1Lo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kWlTDQVDkhR8nr+OqL4sxK7x1XfGgaEGFuSAX9+47J/RrrFy5BBzBO5kQSCGONFDN
	 Pl0zELDgnA+zGGVTGhyAxBbm04zLP7owd/KOaGLerCJvPu1v+3w6rRxjpOvNKfNrqR
	 lq98kdMVxOMl3cqP704EOdt2dIX0ai7mlLpFWiPBYP/8ne86sLhTWehr4izsiZQ2jD
	 DxIcrm7yX3tIGX1egZVUXcWeiroFeZl4tfFnaaCRGsuLeaYZVPde5ptvXZiNm/ETCR
	 BfLdV/zDSiJ+SEJoCk29x6dX6eW00UwkmnaUYBoBOqXaM26I/MiwQ+OHd6mkrL50Xr
	 TFmLvQ4g5o99g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4753564B7;
	Mon, 21 Dec 2026 23:19:26 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 23:19:27 +0000
Subject: [PATCH] HID: input: Update stale Elan battery quirk comment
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
Message-Id: <20261221-fix-elan-battery-comment-v1-1-5e73e227cc53@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPnfBhFLEq0gf4masKxpLkhZFv
 HvT9vGDmf+ghKhI1FYHRbw16RoKzKUiGV14gNUXk63tzVhreNCNMbvAvcsZcWdZlwUhs1y9NIO
 rPeCp3J8RZftLd/e/06ufIPnbo/P8ALEeS918AAAA
X-Change-ID: 20261221-fix-elan-battery-comment-c4dc8fa0deed
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
 Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797895166; l=1707;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=i4skLetFCzwmaF7IxEfenZXcgJNqNMFMg1NcxQlt7dg=;
 b=swHsQkeEznrjo0LBeenhpoJKzKLiSrDYWI62SH7AdV202RtX1hZBAgwS3Pg3NrZ5MNuNpgatL
 BkVgYPblF1RAYLygBlag8tiZ8DiCp9X3l4lnmWNvVN1TRlY6trcfi1a
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com
Content-Transfer-Encoding: 7bit

From: Artur Serhieiev <as211303@gmail.com>

Commit 227312b4a65c ("HID: input: Add HID_BATTERY_QUIRK_DYNAMIC for
Elan touchscreens") switched the generic Elan I2C and USB entries in
hid_battery_quirks[] from HID_BATTERY_QUIRK_IGNORE to
HID_BATTERY_QUIRK_DYNAMIC, but left the comment directly above them
saying they set HID_BATTERY_QUIRK_IGNORE.

Update the comment to state that Elan touchscreens use
HID_BATTERY_QUIRK_DYNAMIC and only mark the stylus battery present
once a valid battery report or charge status is received.

Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 drivers/hid/hid-input.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index 20d4cd8a6..9e34760e2 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -403,8 +403,9 @@ static const struct hid_device_id hid_battery_quirks[] = {
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_SURFACE_PRO_12IN),
 	  HID_BATTERY_QUIRK_IGNORE },
 	/*
-	 * Elan HID touchscreens seem to all report a non present battery,
-	 * set HID_BATTERY_QUIRK_IGNORE for all Elan I2C and USB HID devices.
+	 * Elan HID touchscreens expose a stylus battery even when no stylus
+	 * is in range; use HID_BATTERY_QUIRK_DYNAMIC so it is only reported
+	 * as present once a valid battery report or charge status is received.
 	 */
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID), HID_BATTERY_QUIRK_DYNAMIC },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID), HID_BATTERY_QUIRK_DYNAMIC },

---
base-commit: 05d8c8475bbbe25471dce23ae7198321c11dc6fc
change-id: 20261221-fix-elan-battery-comment-c4dc8fa0deed

Best regards,
--  
Artur Serhieiev <as211303@gmail.com>


