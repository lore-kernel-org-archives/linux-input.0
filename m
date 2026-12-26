Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328433;
	b=ruydHX4EfEIcwy0ZlyvgVlrrvgRu0t9+G/vzmI6FVASj8ZhblDafASiC6Nlii/6qEl5Y
	 Rjof0jPB1evF8yba6dK3xM5zjJurYvm+K4hiQ+8Bl1aJcHW3l3hgw/G0j+x6x8W6jvPkG
	 LQnEG5xhvx8WxDXNMvGObY8QPSTOzMsg0uw4P6cOn470ALwORw9nqMYeYl0q7cJK3/FVJ
	 ewfcj1HJWSfsmBNNKCHCixnsgPKmCw1ocmm/Qrg/UVON58ru0C1SHovB86gJDbKtl1+JN
	 W5NqzrEDiKVqzzzTZMBKVU75dkCzI3HgcpdA05kyEyIM8ADgPzlUGwyVQJfXFCQOIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cvnmeLbcFwlgqlF6HhjmerWJ/LkCcdElh81gsrh6jVc=;
	b=tEfy4srlc1TDiANIBpN1lNVUe1uNdxA/nB9N1Hvd3/Y3Xp1DOfDAl5VsQWuNGIRr0Vw/
	 EtbojsD0/jSXuGq+U9yeJMPXxjXpjS/TuoBLvhNwPmec6s7+h14ZXRSO/VTnP7BZFepiZ
	 vcLyDyQ+rJ+T4kjP9NegqH7MtO3ZVi90oRxkCayuwsKSCBYXp0J9sq2pEeLJ/NHRlz3AF
	 sbq7zqHzNWOAQDTyuHGJGiZwl3bSw/Zfaa2ufKbfvC/8xE7D5t+ER3uxHJONCNxFA2MMj
	 IXiNEk8QZHt4M3b5XQzD8lKfBn9kRsFrfkLJuyHITSvtwvNamZayvpLnQHzbvdgzmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HTNHz/YW";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F94606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTNHz/YW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f154008758so1398011f8f.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798328431; x=1798933231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvnmeLbcFwlgqlF6HhjmerWJ/LkCcdElh81gsrh6jVc=;
        b=HTNHz/YWYps5VezMqiKLIkxri15/WJfm3Pp2ZI4srJQx0JPKgXFl8qwLVwDDmfGt09
         HsjPhF8/BsOu2gzUogT2Wkn8mb2UhW11KEuncQz7gVz+pz4nU9T7595Hb0svfzWqc3TJ
         iRCTY64/08tK0qs6zLjkZIWjl7mUA5MNKSeSGd3C3Exu9BmhAGy2acvfgKC+vaCXe/V5
         UPVbxhjLfCWCBWrDbZPhBGPSo0KJTe/MIEe9s82TvDwrwq04QkUVMwxt2DVFCZP19mxY
         S6yABxtCb7uy127d3p0wN0ljJfwDjyF++sX2dn2DtOW8xpvUL2YC1r+4xIIUFyCVxv05
         dt7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798328431; x=1798933231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvnmeLbcFwlgqlF6HhjmerWJ/LkCcdElh81gsrh6jVc=;
        b=t5eS7QX3AW2RinGwB0iiaWG0OMv9iPFw4x/3gM9SBP7EPuZnwpP3qNftMScVQKxkcW
         jEKaGy9YvZCkRYwdsEqpBNhY3k30z8OtZ34HJjbSp4MC/wpYX0VGrbK5akFJ8YWfuj1A
         ws+lgZ6QT5AmaUF45q/6ZrFEcGFskRGSf3yCFXO47vfGxxI2rMtDRfytoP/6Oy1W8Pix
         xf8W+YUFwKoh1Rfa38REzANkM9yXhLVVQlisP3Rz993H8AFFlREKYBo98ryKoZSzaTiT
         3KYPVQmcCCAQD5kVJy5MEzYtlT4hvPczFj+/T70mEaWMrRO6sryBEgEtlfAUSlVK0ZU7
         rqcQ==
X-Gm-Message-State: AB4q+uG6MW3zikikpDMY/6b9kfMNmLDVVHTh6v7k5j7AfywFKgK+vqgf
	FeDF494ha8lbNTJtu5MNOjufLm6B4Yykj5x3KPiCInW8dcaaMG45ype7
X-Gm-Gg: AZFdTZf43TSv7y32/PwA4IkEIgGo/LC1hkX0nNczWMUjv1hibqlMAUFjPKQ3Re5wPO/
	eW4VrB5Qrs8BI1KO4qm8JkrU7GaWYXYquo+iebz1BKdzSRb1P1/CCpmUV9o3UNPAEZmNhg3gBDE
	pSWWZD+Dg1UN5tRwDjZMxk0ItyahCybzb82eetSs/Vube2c6prbOvVpLzHtsD4JXcc/uxFwAbU6
	wmSbrpAkCss7JigBFBucQ1Rv7KvesnEjXpWxdMiZ+a5D5PIfd2Kqy+RnEQvHIRplwwR3IfTHkKw
	J7UgNX+j3+WnSuCMPDiQEUrWC9L/kOWCzm/TzqIVbxPS1yvLqzsxgFcYVUqLdr2gMY4TnFiLy6z
	urgpslsNe/rVGJpfV9Ad3fjJympJ4T726jzo0mrTKN8S/dy9UirKau98C429d2326AgLvJIYnkh
	9YmdvWgYaQ3mQcjR7YGgMJj3TLvb1DNS8WczPju8Vhj7i+mOuSr7uHPeuu8lgp+g39A6j286DZL
	kw4lX160LY+Wh6WzRP65S7h2yibTtLq/DkVPu04AhsZdUFn0wbCg/uSM2Vk+Flivz4pu1b0CMJO
	0RfT6Nav/eVbbovFMLU1PouDye9lPM0f3jdCJXxevoc3/3e5JtfbhXaNyH9QSeFQgDILhSC+wU1
	z0UQkX44ZtA==
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr24552902f8f.39.1798328431204;
        Sat, 26 Dec 2026 15:40:31 -0800 (PST)
Received: from ubuntu (adsl-210.109.242.92.tellas.gr. [109.242.92.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm25652263f8f.36.2026.12.26.15.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:40:29 -0800 (PST)
From: Christos Komis <ckkomis@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	1971701189a@gmail.com,
	johncarlo.b.austria@gmail.com,
	doublej472@gmail.com,
	Christos Komis <ckkomis@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
Date: Sun, 27 Dec 2026 00:40:13 +0100
Message-ID: <20261226234013.11002-1-ckkomis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The GameSir T4 Kaleid and the 2.4 GHz receiver of the GameSir G7 Pro
share the USB ID 3537:1004. The T4 Kaleid is an Xbox 360 type pad
(interface ff/5d/01), while the receiver uses GIP (ff/47/d0). The table
entry for this ID hard-codes XTYPE_XBOX360, so xpad drops the input
reports of the receiver and sends it rumble commands in the Xbox 360
format.

Check the interface protocol in xpad_probe() and treat the receiver as
an Xbox One pad. The T4 Kaleid is still handled by its table entry.

Fixes: 854d2233de0a ("Input: xpad - add GameSir T4 Kaleid Controller support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Christos Komis <ckkomis@gmail.com>
---
v2:
 - Check the interface protocol for this ID only, instead of using
   XTYPE_UNKNOWN, which also applied the unknown-pad module parameters
   (Sashiko, John Carlo, Edward)
 - Mention in the commit message that input is dropped too, not only
   rumble
 - Add Fixes and stable tags

Tested with a G7 Pro receiver (bcdDevice 1.47) passed through to a VM,
with this patch applied to xpad.c from v7.0. Without the patch, the
receiver's GIP input reports arrive (0x20, 36 bytes), but xpad generates
no events. With it, button and axis events are reported and rumble works
with fftest.

I do not have a T4 Kaleid. With both devices emulated through dummy_hcd,
the T4 Kaleid works as before and each device gets rumble commands in its
own format. The unknown-pad module parameters (dpad_to_buttons,
triggers_to_buttons, sticks_to_null) no longer affect either device, as
they did with v1.

v1: https://lore.kernel.org/r/20261209003950.23093-1-ckkomis@gmail.com

 drivers/input/joystick/xpad.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 86f4e756a7fc..db11dd5d6ef5 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -2106,6 +2106,17 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
 
+	/*
+	 * The GameSir G7 Pro receiver shares its USB ID with the T4 Kaleid,
+	 * an Xbox 360 type pad, but uses the Xbox One protocol.
+	 */
+	if (le16_to_cpu(udev->descriptor.idVendor) == 0x3537 &&
+	    le16_to_cpu(udev->descriptor.idProduct) == 0x1004 &&
+	    intf->cur_altsetting->desc.bInterfaceProtocol == 208) {
+		xpad->xtype = XTYPE_XBOXONE;
+		xpad->name = "GameSir G7 Pro";
+	}
+
 	if (xpad->xtype == XTYPE_UNKNOWN) {
 		if (intf->cur_altsetting->desc.bInterfaceClass == USB_CLASS_VENDOR_SPEC) {
 			if (intf->cur_altsetting->desc.bInterfaceProtocol == 129)

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.1

