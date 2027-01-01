Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771511;
	b=yRAMLMfljaad3EY9cTCD6nNmWpEoJIWftlOFwQlrGUqXS2mcRr+KHctJCvI7VuOMp1Pe
	 LoC9EqFHJk4aGlkJDL4tWLo+WXW2UC7JjSZfWHb0G9zM1p6evO4U/J7QbCJIJZtAg2br1
	 OykDwAorZCME5f2pIDXtiqREDB1/9pPr+5uj7v7ypTpu7omPjGzEGeNAHKDK64KXREC5X
	 r0WH3Yk2kBpwTMMSXM2ve89L0c6mhkYrneGt1HLHZqUn9xB+8ZSV95TZzlV4mEtRAUIVe
	 qEs7HsMrluC2tshpT9Na6vCE+zH/xqjQy0FvEF4esI2/PS7QsAATeDZjf1mtQ9ceePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771511;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=I2axA3+ckvVnayf48YnN2dzTb3XvYn44BXsAWWPk6bM=;
	b=scCCk9aU1h/V/L8dr3hsZej3bSIUppgeAOEHdsl1GhoxZPSgHCR/iCr6ZwHLcODJNnTM
	 eicwQOZWLi9lsAtmOE7LFlUl2FON1NsXBg5ZNbFf7jVPtBlkUTCAh6RqxynzXz8juvI5l
	 +BmFlCC2MKSfdiogKLXtxHmFUFFOFFEM34VI6pQy7mQLYHu5T3HIFVzEdE562fztvnR5L
	 PllEKYXuQHFXgin+NWx5hHZ9ln4CTlbmIOKGP6ddQ1VY6qggtzxW5aoStwhkiSgpet3/x
	 /g146XP3nFvHHT6DSGhhweopSPxpzIqsrcO0gVKdK9lVclISLg2yrVjaCeG71kV5Buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=flO6mT3C;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB93B606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 02:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB93B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=flO6mT3C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=I2
	axA3+ckvVnayf48YnN2dzTb3XvYn44BXsAWWPk6bM=; b=flO6mT3C35KYWfNz8e
	RTj9Afi1ExWsa/bLHcMWkXaH6ooLaxQgeluOU6IMU6RwcR2a3noZNLlk/QDYSEXC
	+691z2u7bpK2IfLPJbu1I8OlE4ow/SOuocJZ1N5Da2THNgU3uD5QyOtmwRPpOnv2
	OpbN4EEI7vhw0c6WkdAztKvg0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD333vxEjdrPaY1Ng--.42338S2;
	Fri, 01 Jan 2027 10:44:03 +0800 (CST)
From: Miao Li <limiao870622@163.com>
To: lains@riseup.net,
	hadess@hadess.net,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	limiao870622@163.com,
	Miao Li <limiao@kylinos.cn>
Subject: [PATCH] HID: logitech-hidpp: Add USB ID for the Logitech G304 Wireless Mouse
Date: Fri,  1 Jan 2027 10:43:58 +0800
Message-Id: <20270101024358.31174-1-limiao870622@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PCgvCgD333vxEjdrPaY1Ng--.42338S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrykAr47XFWfKFW7uFW3Wrg_yoWfGwcEkw
	40g397Z3WxGrnFqr42yFyYvryjya18XF93uwn2qrW3WasrZ34kWF9IqF1xJFy5uw4UtF1f
	ArZFkr1vyFsYgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sREv31tUUUUU==
X-CM-SenderInfo: 5olpxtbryxiliss6il2tof0z/xtbC8BNpN2s3EvPTRgAA3V

From: Miao Li <limiao@kylinos.cn>

Adds the USB ID for the Logitech G304 LIGHTSPEED Wireless Gaming Mouse.

Signed-off-by: Miao Li <limiao@kylinos.cn>
---
 drivers/hid/hid-logitech-hidpp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 573ba7055a0c..04402615ab5c 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -4931,6 +4931,8 @@ static const struct hid_device_id hidpp_devices[] = {
 
 	{ L27MHZ_DEVICE(HID_ANY_ID) },
 
+	{ /* Logitech G304 Wireless Gaming Mouse over USB */
+	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, 0x4074) },
 	{ /* Logitech G403 Wireless Gaming Mouse over USB */
 	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, 0xC082) },
 	{ /* Logitech G502 Lightspeed Wireless Gaming Mouse over USB */
-- 
2.25.1

