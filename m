Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285245;
	b=27kcj9cHHE5e+Yg+Y4TTACZBrie7VFPNcC64wpLRAAcT7Ma6fsFuG7G3c2ilUNXhqipJ
	 mvgiwBFS0tCjkSYHxy18xdZwC/ll0HE8NOT/JKDrOO+Tz/FTlKyEkdOSW3enUcewNlqnG
	 2SXE53Y6Yn/yaii4tkHnWwrLrRQcFjbj6OSBS1FnW6hNyKGCiQUO/k+oKK4j5K7fGo+zc
	 /3emIviANXRpnFRDmdbvFGASsClnw+5/duFUch+Upe8ZHIO1ScssAOtGzN1ED0GUBs0bA
	 QunzpTPVoz/JMayZqOLREQ1S5Ba12vllHV3RJNKYDFDiB09ji3B7eaKCWjVGYaDtO+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285245;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gUmoMRMrATLmS9rV7b9asvM1ME4uUmS8+jfuv0lg7+g=;
	b=BnCY+heQ+VrgUvAV3MS4dynjOZ6XSGZdDsSIBYJp6TXynaIxfYRQZWxt77O+kKUR38iq
	 Lt/yx4r8JdB8IZedcrvBbg4Ym0ELtsspLqqRnnexAoNUFRBiTLuzICD41L/lf7aIYtu+c
	 WcLnrf5ezAoE6wdIXgsTje79s9abbJnq8RDzEXJpf7LAHKZb7PTaApa0uuYj8OFtOYAPE
	 3mWFNP4/FKG2HFV8nnbxuWeLQspNUEXknYYbGwjpc4z1xpSrKhuNte+pEATtWVmLGLW1U
	 k+bdr2xVYVRZYFTW77cLZfRZSBIkkZQXRYY5eQpzWZ3WQWcyNhCAkRCHVdnY0vIcmuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glPe0mhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295F7606A327
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 21:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glPe0mhU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285244;
	b=A2cUxeG/3ligcHNlkY9KQGMikx/M26+HLkBG++v5Brf2BXLuz3hyBLO0mcj/bxiP2iCE
	 US0u+6YmfF9cWFAPgc5QsH2cZuT6mumDfJ/Mkyjz1AG2Ujx3jgAI/s5X/rEZsQ4GJZioM
	 +RvudofnF4/XtC/TrgCQiOE0co3JosUkKSCniQZpHv4a0R9GX2s2J9tgr8ytZFuguYYSU
	 nhM8hu50IG0R+bs/8wu7PxvkqBas4e3B4LqinNOAMkod4lYZk5lTrHH214KpmW4jzBh/G
	 FoNaTn2ieBg8mD8fQOtTBZJRoA41NYKGjaAv90f6jrct6zYXfjhNBxHMwy+ll2TMwyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285244;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gUmoMRMrATLmS9rV7b9asvM1ME4uUmS8+jfuv0lg7+g=;
	b=XmY4lImHoqozG8X8yax87itfEVem/y9ZKAQFYZoOAM5QnzkMVP/KCZjy1xdDgpv8enr9
	 EuCGv4f7zp3hjBmJPuEJBJrIYqR9ppVYYVtm5xim8KnDfWkPyqR2MSoxvXZAhvPlGYXoP
	 sP/qSdP6B/BCTZdZhEMbmW6UfcVyFn/gNlTvESGiVYUM/NBSW3rg+ezECOrSnisPPrENn
	 8SB7pOvomT+roUH8ghURdpFa+ZN+l+/qatY6ibxsz+YrbPIN3C/k3FQ2DXCx6KQdaG+X/
	 aE4943sY+VkemQDZEwPDHUwpIFq16w281KRIlsNZbBECixdxDVSMRTT3Rt9AZe8LYAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 367871F00936;
	Mon, 14 Dec 2026 21:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285244;
	bh=gUmoMRMrATLmS9rV7b9asvM1ME4uUmS8+jfuv0lg7+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=glPe0mhU8WB07m+VlFNwC2FQigeBDaVDwvtFscwiagqV1IIiO6wnKr2GZwGvdxJR3
	 yAv7eBNUIFaDKm90TE7jHPJmhBg+JKsvKal+OvWIuxOPYuTnlTEDuZd3H8KQn7S/y7
	 kCg8pUHCZO+nsXFsRzYR9SKWWDOOu+phoFvD3dzdRYn6CtYshffCGx0tCGAf6IWD5n
	 ELPrL6zrnjP+cAFeTYipS/Fn84Fd1Q2p2tXAe1csua0YKnAZizAVynPq44TrMFxFmz
	 ewHx1E9o0hFv6V1Nz1F2qs3vsDaPyMjnoJ0V+WYmwvVBVr53UOqVJ6t3CQ6D17r7bV
	 YNqBRd5yWmrPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8DFE53D5E;
	Mon, 14 Dec 2026 21:54:03 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Mon, 14 Dec 2026 22:55:04 +0100
Subject: [PATCH v2 1/2] HID: asus: Add support for the Zenbook A14 keyboard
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
Message-Id: <20261214-b4-hid-asus-a14-v2-1-515a167c5295@yahoo.com>
References: <20261214-b4-hid-asus-a14-v2-0-515a167c5295@yahoo.com>
In-Reply-To: <20261214-b4-hid-asus-a14-v2-0-515a167c5295@yahoo.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-input@vger.kernel.org, Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285303; l=2970;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=DcPv/GKcte3qDEtA46Kc4dacYc/VKJmQzqYcnSuRCfQ=;
 b=vB98hsd8YiDHVUSiJMjtEK815uHwFGoPh0PW1QMUhh4l2hrfrsZLgpFBWS4JKFghe/LhBpZBB
 IUOBWBlaUvxDSYHJehxFdZYfuKMJGouvFLxiYtUrkLc3cLEPm9c+PWl
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

The Zenbook A14 (UX3407QA) is a Snapdragon laptop. Its keyboard is an
I2C HID device with the ID 0B05:0220 and sends the Fn keys with the Asus
vendor report 0x5a, like the Zenbook A16.

Add it in the same way as Konrad Dybcio did for the A16 in commit
206107536018 ("HID: asus: support the Zenbook A16 (UX3607OA) keyboard").
It needs the same filter for the camera key, every second press of it
would dim the screen without the filter.

Fn+F sends the code 0x9d which was not mapped yet, report it as
KEY_PERFORMANCE. Leave it unmapped for the Zenbook Duo, where the driver
changes the platform profile with this key.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
 drivers/hid/hid-asus.c | 9 +++++++++
 drivers/hid/hid-ids.h  | 1 +
 2 files changed, 10 insertions(+)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df540038b3c3daed04c9c605c1be9dc74e..6ee0f75cd531d70fb95c5554537779f3ed860ce3 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -1385,6 +1385,12 @@ static int asus_input_mapping(struct hid_device *hdev,
 		case 0xba: asus_map_key_clear(KEY_PROG2);	break; /* Fn+C ASUS Splendid */
 		case 0x5c: asus_map_key_clear(KEY_PROG3);	break; /* Fn+Space Power4Gear */
 		case 0x99: asus_map_key_clear(KEY_PROG4);	break; /* Fn+F5 "fan" symbol */
+		case 0x9d: /* Fn+F "fan" symbol */
+			/* asus_event() handles it on the Zenbook Duo */
+			if (drvdata->quirks & QUIRK_ZENBOOK_DUO_KEYBOARD)
+				return -1;
+			asus_map_key_clear(KEY_PERFORMANCE);
+			break;
 		case 0xae: asus_map_key_clear(KEY_PROG4);	break; /* Fn+F5 "fan" symbol */
 		case 0x92: asus_map_key_clear(KEY_CALC);	break; /* Fn+Ret "Calc" symbol */
 		case 0xb2: asus_map_key_clear(KEY_PROG2);	break; /* Fn+Left previous aura */
@@ -1907,6 +1913,9 @@ static const struct hid_device_id asus_devices[] = {
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD),
 	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD),
+	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef73e58df54c0b66a338ac1ca1d579bde5..cc508599a770e693ca0e5ab2eee3db107f4775c7 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -226,6 +226,7 @@
 #define USB_DEVICE_ID_ASUSTEK_T304_KEYBOARD	0x184a
 #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
 #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
+#define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD	0x0220
 #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837

-- 
2.51.0


