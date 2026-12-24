Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083301;
	b=SEm1jOGBSGntklZGyuoOopLVhWAjwlbRn+JldHDD9g576a9+aQ4jIANVGpx3VrcjZizL
	 6FoGs0bzH3j0/BcQvd77HMApU92QgOh3S571Nq9Vo935buAtit+Lkru1g6TVO2PWi62Kw
	 Yd2PaaVFHzzsJkKPipX5aa+2a19LbrXm5VqECR5SMHFqQ8wSIVwkdTlVUczFIn3QAGG8p
	 YmYsMZMnIeHyz1ZGaUDNEb6mnIcWGitotVpm4w6jrFNYw1zsyPFi/ZFccCod0Lx0i8Lir
	 F86B0rew+UnEFcTCVriHtKvn1UV2ZNsIr6Q6nWoZGHyTavM/0OI2pPisjaibHH5/EPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083301;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=wq5kOVQWCBPrcuZaZK885+JHdGDcx9jaglsT/YRleDI=;
	b=wmFHFMWf0HUEb7qpxHG3LkDijd/WOpSlNyn8lfY8ai2x1ULo0V/7QOf8WavpPYRSnkfp
	 WkQpYUh30s/QmVFl+I2sQbCrgo6VjtTChR2nwaxe3kjZMTzDKWiu8T0V0rCws8tdDbb8f
	 9yY2pfsSTxeqQ9Qp4Aat30lx28wYiGyHQUMWJ2dhR9ZLPHycDNsp3wVvXR7+79tspQNdS
	 zAtsJwQK+6+5teznkIQFcgwOMAIuw1EwvyaVFNEbKOKKoL+MLw6lezIoOnhm/MWlX6mRN
	 WbQCMwUWfzd1uhJjKBSN2SnFMGjduqCVN0nca94h6DdhesoWWz93nXzyeS8hcc+tDxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ORyPbUQy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72305606A31A;
	Thu, 24 Dec 2026 03:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72305606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ORyPbUQy
ARC-Seal: i=1; a=rsa-sha256; t=1798083277; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dlTHYx5petJWhpnD/gsnA0jqD662Mq1JrPrg4IgBouR0LMMhA2Cf0JnxS65y7YJZq5SBvtfO4rrgkU1YrnOYNSUoTjVfX5VqknwheYIC5cwyyGzcaUpH1chk3Hu5rLBcrBHHAIeDDRD1ZtCBFDmObENUB8E7IvtzQt2IJrQDBFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798083277; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wq5kOVQWCBPrcuZaZK885+JHdGDcx9jaglsT/YRleDI=; 
	b=aeMGaElpNLjB2V9co+k8j6ZD3kaufPbbTQtlmHaQpkq1NEI5hLfVw3p0LUZTcKylBF+ErXGAMMmCkGl0fs3M8i70cv9ZjZU3kZI9fZX4jjPKrEOP08jQWHen685SwBEj5mB2lDX4Dzk5dsoC0falxbr1y/1G8o4T3CGlDFf0/+w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=ORyPbUQyW5fiGr//vgcu3Cv6bQCctzwQ40+wBM5pW5xfrukIpONrxyi7J0732YPL13eIiIl6/8N2zI6plYR00zevTY3C1n1DhrBXxOBzEqqS7Fe9UxeoKndl2CarVRlBdJxAo7U0WmcWiE4BDZbFg4WxodWpabuC4LkzSf4560A=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=wq5kOVQWCBPrcuZaZK885+JHdGDcx9jaglsT/YRleDI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179808327514146.76041086286398;
	Wed, 23 Dec 2026 19:34:35 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] HID: hp: Register the battery once its level is known
Date: Wed, 23 Dec 2026 19:34:16 -0800
Message-ID: <20261224033418.3235929-3-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224033418.3235929-1-brian@bmak.me>
References: <20261224033418.3235929-1-brian@bmak.me>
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

