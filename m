Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798073966;
	b=R3i52OGPpXLmK8Gxzab5/JAg6D5Lz6hqVieXOSSwxOqEeMAGZwx6AjBd4QW1htqcdjIP
	 jjd7UHtn20+ZfFqmBwMmuWx17rOpuCC/USF+aB3k9mXhfLxFWfpL4yozV06njmQ/OAtS7
	 BSCD4olV7+tfSyESEmClLKz4QsLOPBUpz+6RkYVWehga87gE4LWSM1OTP51h201IF7/qC
	 rx/cLKNB2Zyhtqg1UiO/nQoBmoxtQphVwVB9M5ZO21FUrR7l7e7iu0JfLBnTO6ER6KjpC
	 FJ7vq/po6IuwxqCAmc2a36Zs8oAXcm85p18Jw03/Mkmuw2Pa4EczeJnauZ//aaYZx+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=wq5kOVQWCBPrcuZaZK885+JHdGDcx9jaglsT/YRleDI=;
	b=ITkSJyq9gso7vPiBlIQvPQdsxa3Yqib6Pi/UuKi175vya4OTvGcn4GUhRYcLEL+lz6ys
	 ljfOrYiUiNCFBqRiqsH6aLurQQ8TtLDkkY20bzPhK5rFbFhU5YWIH/pP74XThXAhzw/Ui
	 FMMnfm7+n6DAPsUBMrO8d41GDFeNDUiRRc9pI9RT9DpcP52p22EfiXReH5kRFqZCbL0P1
	 IHejAfiYrSxpxL5TXFBN3KueCfVMMlb4AnBn2esveN5G7ZWnkFbqpEwGlpZoWGwL8KTSp
	 A9J/RJbRDMqfKIakCktb3090TlCsgRJEOj45Nicf+a5nOf131tzvyKHhiP995kL3bYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=WUmoXYJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA68606A333;
	Thu, 24 Dec 2026 00:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA68606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=WUmoXYJu
ARC-Seal: i=1; a=rsa-sha256; t=1798073939; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Mwki8zkq74tnRpSp5TL8vErXA+kXgqQMDvu+S9SV2k1XDhNxRWxjzOK23MU9Z/y5wby4/qv1RiRunEehvop2gs9X+u3wnJ9nAydc5rPAE/JgFsmtZ6itVsD04yiddIwFgv71O5nnSRp7EWrn5Va4+wWavGvfkw97NtZ8qjRw278=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798073939; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wq5kOVQWCBPrcuZaZK885+JHdGDcx9jaglsT/YRleDI=; 
	b=cp4SGmxNiBlghZHhUcnNJsTbuYlysD6v9ZkXh7cZQ3zGlwbqiwGyS/3TF7vamN1WGb6xE5nGBAtUWCgHMgjaxCZDfnieGLE64JtmdowxW2wJrqo2QYg5TbI27jyEVEnjfbVIQanJWPlrf1DcKDy867o/gXL68L2MnhXYorOlxII=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=WUmoXYJuAEX5jucmzhMDlB5Xy9kL6VW76dvkFHHvqN0FQp7Rq/Uhoi8CGu0bh2c6DUwsS3auHhlMTwtiqQGgBQP/kqtlVXAI1XGFP3Y07cOz4tUHtKHscejNQQvA+GSlb7cViMQTtN1Ses0oPMW9eWZt5gEQXzAfKHTV5EyxWeE=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=wq5kOVQWCBPrcuZaZK885+JHdGDcx9jaglsT/YRleDI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807393760769.1450814829235;
	Wed, 23 Dec 2026 16:58:57 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] HID: hp: Register the battery once its level is known
Date: Wed, 23 Dec 2026 16:58:23 -0800
Message-ID: <20261224005825.1716517-3-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224005825.1716517-1-brian@bmak.me>
References: <20261224005825.1716517-1-brian@bmak.me>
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

The battery is registered when the headset connects, but its level is
only known once the headset reports it. Until then, reading the capacity
returns -ENODATA.

UPower checks the capacity of a peripheral when it is added. If it
cannot be read, UPower ignores the device until it is removed, even if
the level becomes known later. The HyperX Cloud Alpha Wireless, support
for which is added in a later patch, takes about 0.2 seconds to report
its level, so it would never show up in UPower.

Register the battery when the first level is reported after the headset
connects. This also applies to the Cloud III Wireless, whose battery now
appears with its first valid level instead of as soon as it connects.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-hp.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 87f6ab9fd5c2..1551a92bb295 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -170,16 +170,17 @@ static void hp_headset_battery_work(struct work_struct *work)
 	struct power_supply_config battery_cfg = { .drv_data = drvdata };
 	struct power_supply *ps;
 	unsigned long flags;
-	bool connected;
+	bool connected, known;
 
 	spin_lock_irqsave(&drvdata->lock, flags);
 	connected = drvdata->is_connected;
+	known = connected && drvdata->battery_level >= 0;
 	ps = drvdata->battery;
 	spin_unlock_irqrestore(&drvdata->lock, flags);
 
 	hp_headset_set_wireless_status(drvdata->hdev, connected);
 
-	if (connected && !ps) {
+	if (known && !ps) {
 		ps = power_supply_register(&drvdata->hdev->dev,
 					   &drvdata->battery_desc,
 					   &battery_cfg);
@@ -195,7 +196,7 @@ static void hp_headset_battery_work(struct work_struct *work)
 		spin_unlock_irqrestore(&drvdata->lock, flags);
 
 		power_supply_changed(ps);
-	} else if (!connected && ps) {
+	} else if (!known && ps) {
 		spin_lock_irqsave(&drvdata->lock, flags);
 		drvdata->battery = NULL;
 		spin_unlock_irqrestore(&drvdata->lock, flags);
@@ -222,6 +223,10 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
 	spin_lock_irqsave(&drvdata->lock, flags);
 
 	if (drvdata->battery_level != level) {
+		/* The battery is only registered once its level is known */
+		if (drvdata->battery_level < 0)
+			schedule_work(&drvdata->battery_work);
+
 		drvdata->battery_level = level;
 
 		if (drvdata->battery)
-- 
2.56.1

