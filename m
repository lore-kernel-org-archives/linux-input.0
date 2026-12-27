Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798387068;
	b=CSibvlUsHHm4Y1LtKEkamwsBXvYQ4iZ6IeYs0/sWj6OQS+ngdTP3C5uYel8baq/RxJYe
	 J5OhfnxpjrBikfV2cZRF3KC2kBDf7Y5sZZI5z9fANODPuKwnHYLwQOy5eZnmrNTp01ENw
	 P1uLTRSMUtc6iKL9DDuFfasdfNYMxFM9984Eqj+jNK9fMpBl+YDhhUm8R4WP8gQoCS+uE
	 YcZWdWqWVHw7REPTG8rG/7j5mQ2BPHnm+vBSN2soguV3DaLqr52J/5uZNuOe7RQoysHUW
	 aAp83fG/OkncrMCuyLfBSNaDSFILeM7zueAhVWvyp5rI/OohIu3g8y1hBf8o7lhP9pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SwelPlTKVFgRJNqseh00BVDuH6HzJHnTsQTKSXOtmLo=;
	b=z+GuBfemqBMgMdpn27us5JDDm7EkPZCu+cRkGCaqbbo7CUI6g2EkhLu7kbqTHSNktrDh
	 8VFYSNdz75cTPY3wXPPgA5eEFVVouHIPZCSj2j4XKeIS+3AhzwTqTFjk3WOlyKtjAxj3D
	 UourmjmHRRiYFzgQguE/ML45NlIgCWfzSx61RTdPWOugLlNxST3K3wLEzzZHrCGYGc//1
	 sJ5ejMiJkxx3ZUq7eA7uemp3VrsZZna6+v/ShPOy7JyJiTNvgJPMLy63r5raDAnVA93Md
	 UTslea77HGn0SDql5s5d4FWB+Ueuqskd52oITxGqMSIbQjKq7g4UovpUvV5yR+vRGgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGRy5qmM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BB2606A32A;
	Sun, 27 Dec 2026 15:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGRy5qmM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798387068;
	b=H09ARL6OZzyZuo2w6kREnCP31cbgOusH6/bx1wMU0D00Vf10D9aLoddtXzaajpQTJ7IC
	 esFOP3NWGRctHNpFANgyQMqsRleX3d896rRsK7ScG/j6Pl2eZQKVq61S3zz8WjfuMiyAL
	 oGalJ4G8SxJqpeosbqcJV+a6eZS1oMXQplI1ZQ4jtmLWmA+lGPmCh6qmBYdxnSKMShMFC
	 I/S768nxkh6c7qlDVBcP3RyPTUNFDzdriVWPnsdaqerwYIfkAgiTrqzBquMyrCi0V6Fa/
	 hevwPS5bCgOjCnc0akPqHGfnU32J9AIBWtVezgaWV+k8bTJtglxnDJv8wxznW4Ajxtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798387068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SwelPlTKVFgRJNqseh00BVDuH6HzJHnTsQTKSXOtmLo=;
	b=FA4quT//rDLdSEuUscszRv4wcEK6QvIWE3y9DwJHXEQP9L7UvEo+DKi3pgTAeJDa48Y+
	 3NqOQ70ZcAsbh2ziH3Vrf+cMJvIvMurqksi24SWkYMNmpN3OG6HGttPNx/mNmgt7bjr1r
	 ndDh/z0khMcO9WMtwWqFmCxAf++XSxC7JZk9BonfsXHF9NnzvBlRipiRqRtA8yYPdM7EA
	 /sP1f0wLEOBGiBI1PpUeijjIbBulaTbr3bAO+jFekMjxR80a0s4QWzClCpSBi65UFpoNI
	 zlstNkIxKgfElaADYsUq6lXbn5mvW6Mn4Si0aZifhTCpbedNYpGxwVuY1Xklb1Nix2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CEF71F000DC;
	Sun, 27 Dec 2026 15:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798387068;
	bh=SwelPlTKVFgRJNqseh00BVDuH6HzJHnTsQTKSXOtmLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hGRy5qmM4cIeBB6Ht9utR5j5VO/+zmW5/LlAJ8v1CSc8h7DOBxwpIViZ0p5fD8M6J
	 kbkkLUvrwVyVylMa5cvEjyYHAweuuupPDeiT32VlDR0AKaELaMPxI9k0LVQFlv2+4J
	 AGhnoqnbkASZX/WLJIfHh1AOEl3GV51KyVtyyzX0SipoRebK/NHcSv+JXvFT5ebQeA
	 L/v238R1BF47DkazKuf0lvDo9zzzmGJUbTcRxEZ1sVOjlkn3TLO7w1OnSrH3yH7lZU
	 hKNaTlnHkQ+kAVdaDDh9+wczCYRfvU5UA/yTLEazMp9fX0vq41mnz4NqgJis4qnBmc
	 5jIXLj5xGEgsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E120B58137;
	Sun, 27 Dec 2026 15:57:46 +0000 (UTC)
From: Jesse Guo via B4 Relay <devnull+jesseguocn.qq.com@kernel.org>
Date: Sun, 27 Dec 2026 23:57:43 +0800
Subject: [PATCH 2/3] Input: xpad - factor out the xpad_send_command()
 helper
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
Message-Id: <20261227-xpad-kp20-v1-2-25261902da5a@outlook.com>
References: <20261227-xpad-kp20-v1-0-25261902da5a@outlook.com>
In-Reply-To: <20261227-xpad-kp20-v1-0-25261902da5a@outlook.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jesse Guo <JesseGuoTech@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3320; i=jesseguocn@qq.com;
 h=from:subject:message-id;
 bh=SYC8nr9UjspdwlZyfgjD9GVl6JeIfGPIRN7/nGdzY+A=;
 b=owEBbQKS/ZANAwAKAdI5FmzbxivyAcsmYgBrMTV4+EqLOCa+a6GD7AGHVz9zyzYztplpq7HR6
 9wVj+N/kAaJAjMEAAEKAB0WIQQC4Tk8UXS6Y0KWYg3SORZs28Yr8gUCazE1eAAKCRDSORZs28Yr
 8iXoEACKN0HLDhea90urmvwjSmTiX78IfQVY/8bIJulMvwf89mSknNs5gMR6GbbM5uOGAU4RUdH
 aU5U3wo8aJv6Oa7/R5BAEGrWTBX3Oy07pR85B0hq9tlL1vyq7mf5YTQ5z2SRdGrkhB9o2I/RKOA
 EKvdh8qBZHVAAqpr8Grf/rNj1YToWt13U5JGVDLIJsxPArAHfdcM9ZrUlFQ+aSvingKmVIEduNB
 MKOvYWEB2SErj3z+KlN8GmOO93cfOciQsGFl6ciWmAUIejFuv8XkKI5jjNFX29TqMqS3f+shpJt
 NFmyBHEOUuXCYZlri6IrPMuO+0GBIeJEB9i632XzBVyomo2NwVGm5g0G33I7jYvKGVOddloDbKo
 Z+BTIrruSNH8y7FTcjnJAnC7rM+raSZtxhw40wa04tsG/eVRCJMopct/9KxG8kdSv6MxFehGaO8
 HrF4m+MYtgkdtXoJ6zgvlbWOS/kxNXDdw18E8djIU2WEk79aFNxUtmkMd4yZw7vm1BUKWLWRKx6
 8NSFVt4EOSoFXwVUi6ouMIDfn2nYLmSyc6UQeWIRm5rA4q9O2rYj3Rd7PD54wGif4ovdtJTO+uH
 3bv9j5v7pHrLcvIf4hsUgYUAB1bAgqQUnxewQZ8+hW9b5RWbDCwZ8qdtR85IYXjPIJZIEbhhqDC
 Ziju+JiT5HMNfWg==
X-Developer-Key: i=jesseguocn@qq.com; a=openpgp;
 fpr=99FD0EC891CAE80A011478EB24068CA03442C4B1
X-Endpoint-Received: by B4 Relay for jesseguocn@qq.com/default with
 auth_id=2015
X-Original-From: Jesse Guo <jesseguocn@qq.com>
Reply-To: jesseguocn@qq.com

From: Jesse Guo <JesseGuoTech@outlook.com>

xpad_inquiry_pad_presence() and xpad360w_poweroff_controller() both
populate the command slot byte-by-byte under xpad->odata_lock and
reset last_out_packet to prioritize the command.

Factor this common logic into xpad_send_command() so device-specific
initialization quirks can also queue packets through XPAD_OUT_CMD_IDX.

Define the command packets as static const arrays with implicit
zero initialization of the trailing bytes. All accesses to the
shared output packet remain protected by the same lock.

No functional change intended.

Signed-off-by: Jesse Guo <JesseGuoTech@outlook.com>
---
 drivers/input/joystick/xpad.c | 56 ++++++++++++++-----------------------------
 1 file changed, 18 insertions(+), 38 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 2281f4ef0ad3..753b4fba7e2f 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1466,33 +1466,33 @@ static void xpad_deinit_output(struct usb_xpad *xpad)
 	}
 }
 
-static int xpad_inquiry_pad_presence(struct usb_xpad *xpad)
+static int xpad_send_command(struct usb_xpad *xpad, const u8 *data, size_t len)
 {
 	struct xpad_output_packet *packet =
-			&xpad->out_packets[XPAD_OUT_CMD_IDX];
+		&xpad->out_packets[XPAD_OUT_CMD_IDX];
+
+	if (!len || len > sizeof(packet->data))
+		return -EINVAL;
 
 	guard(spinlock_irqsave)(&xpad->odata_lock);
 
-	packet->data[0] = 0x08;
-	packet->data[1] = 0x00;
-	packet->data[2] = 0x0F;
-	packet->data[3] = 0xC0;
-	packet->data[4] = 0x00;
-	packet->data[5] = 0x00;
-	packet->data[6] = 0x00;
-	packet->data[7] = 0x00;
-	packet->data[8] = 0x00;
-	packet->data[9] = 0x00;
-	packet->data[10] = 0x00;
-	packet->data[11] = 0x00;
-	packet->len = 12;
+	memcpy(packet->data, data, len);
+	packet->len = len;
 	packet->pending = true;
 
-	/* Reset the sequence so we send out presence first */
+	/* Reset the sequence so we send the command first */
 	xpad->last_out_packet = -1;
+
 	return xpad_try_sending_next_out_packet(xpad);
 }
 
+static int xpad_inquiry_pad_presence(struct usb_xpad *xpad)
+{
+	static const u8 inquiry[12] = { 0x08, 0x00, 0x0f, 0xc0 };
+
+	return xpad_send_command(xpad, inquiry, sizeof(inquiry));
+}
+
 static int xpad_start_xbox_one(struct usb_xpad *xpad)
 {
 	int error;
@@ -1837,29 +1837,9 @@ static void xpad_stop_input(struct usb_xpad *xpad)
 
 static void xpad360w_poweroff_controller(struct usb_xpad *xpad)
 {
-	struct xpad_output_packet *packet =
-			&xpad->out_packets[XPAD_OUT_CMD_IDX];
-
-	guard(spinlock_irqsave)(&xpad->odata_lock);
+	static const u8 poweroff[12] = { 0x00, 0x00, 0x08, 0xc0 };
 
-	packet->data[0] = 0x00;
-	packet->data[1] = 0x00;
-	packet->data[2] = 0x08;
-	packet->data[3] = 0xC0;
-	packet->data[4] = 0x00;
-	packet->data[5] = 0x00;
-	packet->data[6] = 0x00;
-	packet->data[7] = 0x00;
-	packet->data[8] = 0x00;
-	packet->data[9] = 0x00;
-	packet->data[10] = 0x00;
-	packet->data[11] = 0x00;
-	packet->len = 12;
-	packet->pending = true;
-
-	/* Reset the sequence so we send out poweroff now */
-	xpad->last_out_packet = -1;
-	xpad_try_sending_next_out_packet(xpad);
+	xpad_send_command(xpad, poweroff, sizeof(poweroff));
 }
 
 static int xpad360w_start_input(struct usb_xpad *xpad)

-- 
2.98.0


