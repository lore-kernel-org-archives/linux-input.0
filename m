Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344382;
	b=3XcXuqnQQ/dk2zghGzkttEmiorVbQLUVH/Jf9yqanGJGjho74yzHqeyhdCEDSyzFO7pT
	 J2iWq/yE4z57/R/PeH/9zmiEZqzW3LIVRqBEchsRqfbFkYvAPHpRP60hty50d47iqT0I8
	 pDzIFYm5g7SpiHpXxLrgX801qI3eYZKFnSX3B7sMd0RoEFhS8lxEaFmrkk5KXQHVk3RZq
	 zUozRoS/3WZJRkdl1297aIyycMgHa5eyLhiOEwnEi3Un9IKAbhXWC08YJzBrwumnNZZBi
	 sKGKZkpGY+2ad+hQRmy2KUOfV/dP7WirTnRoCQ97B968uET/qhxAqPPotfUXRIhSUGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344382;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4WbCU0/K6wGNIiFoEQ6R7/k26p3KHeIuGlOFEyfOHRk=;
	b=NhHNpRCFMsAO3U6ACNi19tYLyuGdwpW7ow+VrbrQ0lnbp6zOS7XSFpgevvVM8CG9W4oA
	 GDJz0mvEk3K920L4O5jvHWPN8PJG+fC1khX/HWCJj7h0tFqAU7lkV/a3HBk8B1jPFeC+q
	 VPQcJCCtK5ae3dlrQSuCvzhTTl4wsCL5gIcsPlmIsjWlMwgxarUriJnQFaJpNiPuz8xUq
	 WWWeNtKbIrfAZOMjvau6xumhIOmEoO8shXE3hx781chX8hXttnd/KZI2QJCmRmMZStAWh
	 pOw5Ugkv0lxDB8QgNKD4ZwgIjGZHXS8wUADkk42gkKUZ0i6t08O5kYEOpdkeFscgbsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUJWGtTB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BAF606A329
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 14:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUJWGtTB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797344382;
	b=V9kEgMCJti9bwelhAK5f4v1FjWnx+wIJc07NEqB0oGRLMWLEw6OMx7iuZpbXDyvhlA/Y
	 p5/JX2Qphc3InzctKXYChCqK3ARwRrCR+5mmieOI5VBVJVE4MRQqdfp03uGgdjKE5ibb2
	 KYBnuAq1FMYAuIq55VpJLnxVvV4YZBggHcz6WiFYiL1Wmc9AFVjRS2fL5thM+kU9d0uhM
	 R29kyCBFF2s/pqdcze/Xvt7BI73AHR5nyTUwoiBxFbfEdZMtWmTyUpMVuVB/f+BulT/BC
	 pp9Cd4UNQdM6ED6mftXJ2ZHDUR3DouyMEXvWe4D3Wuh2anDBbUCEdSZtvtrWc0KC7ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797344382;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4WbCU0/K6wGNIiFoEQ6R7/k26p3KHeIuGlOFEyfOHRk=;
	b=HwvC9sUGgwmq4bzwG5nI7E585aAlavD71kgzfueZ5QMgcQcNw4tSmB7Uv6xb/etoU4V+
	 HzKh7zDu/y6jN6FYj6rDIwIp6FH0ecIH6PwpcKInnicelf0weCQahSeH+Tdp9eGcBxT3z
	 sAc6QyEonhgKXgxEaiohvxnauFoW5JxR7Ncw6s09IrdFPQ4B8dsihQSfu6kXRbL6tUBzY
	 QMFGV3OeninDhHnp/60T4yYCet4kL8Gdp/nBn6OTDqi4wfvQ+3qVhZBNMptCoGWfgaYdx
	 BE0EnQxf6ADwzWUUGKHwHT4d2jeIqIRsyPq0y+YIEzGwKhVRiHzZtyTIJGzIRgJDtKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 785921F00936;
	Tue, 15 Dec 2026 14:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344382;
	bh=4WbCU0/K6wGNIiFoEQ6R7/k26p3KHeIuGlOFEyfOHRk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XUJWGtTBPoQOe2DrNvYSfV0lOfbxdwUxvdln+zCr8MSImJAygFoJBdgxLRPgPcmQf
	 ONUO2yX5Hi8vokKgXm3r3KJen3ZjwxjxIgDWHAm7qdRz3MU7xGVYyAf57lvTnrnf/4
	 XZpUyP7RanoSKf7bm1Y5Uo4caEUToj7ZD2KcpsgjBokGnzbydkXC0gnkioKu0eKre5
	 iWzsDLkHWTr0Ogk4HYcvEyYOYD5U/gFK964//0gKrpp+mSyGFeBMB8j3bnIf7TOL00
	 n7HafOTidl2iW1RmaNqdp8zpxxF6InMf6h0iZZXT+ZI7/61bxttGjXikSHAbzuvX5+
	 BvoSrkXTuOPUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA765541B0;
	Tue, 15 Dec 2026 14:19:40 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Tue, 15 Dec 2026 15:20:43 +0100
Subject: [PATCH v3] HID: asus: Add support for the Zenbook A14 keyboard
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
Message-Id: <20261215-b4-hid-asus-a14-v3-1-ed33a645a3c8@yahoo.com>
X-B4-Tracking: v=1; b=H4sIALpMIWsC/3XNwQ7CIBAE0F9p9uwalpbaevI/TA8IKHuwNKDEp
 uHfxd49vklmZoPkIrsE52aD6DInDnNFe2jAeD0/HLKtBilkT5I6vHXo2aJO74S6emgFjYNVloi
 gtpbo7vzZF69Ttef0CnHdD7L8pf+3skSBipSm/mSUHNVl1T6EowlPmEopXw94/TWuAAAA
X-Change-ID: 20261214-b4-hid-asus-a14-830198d5d111
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-input@vger.kernel.org, Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797344442; l=4511;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=0Ew2ZNisr+QC30HiTGZ8NjLmAK3O1tC3YrJm3fTpstk=;
 b=8o+aXkW3/PuYwx6dUuECIuMuzGJ20BTqvYjQ+gW4xwHnq+YuTCAgJ4nZrq4vj0bKqpsEH6KzF
 HYAS3vwSpmdCgvNU4l3CiWmfCdzJsgt1K/OAFFE0DLmEg04BhpxTQwN
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

The Zenbook A14 (UX3407QA) is a Snapdragon X1 laptop. Its keyboard is
an I2C HID device with the ID 0B05:0220 and sends the Fn keys with the
Asus vendor report 0x5a, like the Zenbook A16.

Add it in the same way as Konrad Dybcio did for the A16 in commit
206107536018 ("HID: asus: support the Zenbook A16 (UX3607OA) keyboard").
It needs the same filter for the camera key, every second press of it
would dim the screen without the filter.

Fn+F sends the code 0x9d which was not mapped yet, report it as
KEY_PERFORMANCE. Leave it unmapped for the Zenbook Duo, where the driver
changes the platform profile with this key.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
This adds the keyboard of the Asus Zenbook A14 (UX3407QA) to hid-asus,
with the Fn keys.

In v1 this was a separate driver, hid-asus-ec. Jiri asked to have it as
part of hid-asus, so this patch does that. Sorry that it took so long.

The keyboard part follows the Zenbook A16 support from Konrad Dybcio.

Tested on my UX3407QA (Snapdragon X1) with GNOME.

Fn lock does not work yet, the EC does not switch the F keys on this
laptop. Fn+Esc is only reported as a key.

Note that the airplane mode LED patch for the ExpertBook P5440FA uses
the same ID 0B05:0220 for a different device:
https://lore.kernel.org/r/20261212051522.83096-1-abu378072@gmail.com
Both patches add an entry for this ID, so the second one to be applied
will need a small rebase.

Changes in v3:
- Drop the keyboard backlight patch. As Konrad suggested, the backlight
  is set through the EC on this laptop. I will send that separately
- Link to v2: https://lore.kernel.org/r/20261214-b4-hid-asus-a14-v2-0-515a167c5295@yahoo.com

Changes in v2:
- Move the support into hid-asus, no new driver and no new Kconfig
  option
- Report the new backlight level to userspace, v1 was sending fake key
  presses for this
- Enable the backlight again after a suspend
- Link to v1: https://lore.kernel.org/r/20251221-add-support-for-the-asus-hid-ec-v1-1-35d7d70fbbfc@yahoo.com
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

---
base-commit: 8904c4efc91bbc1d80f86a095b3daa17079440d9
change-id: 20261214-b4-hid-asus-a14-830198d5d111

Best regards,
-- 
Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>


