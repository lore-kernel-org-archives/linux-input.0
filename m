Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057146;
	b=Uw0XHrz3w2T2MrZi3wzhHNXywkrEQEuowXk4sSFNcuUimycASNi7dyaeeGcMn/HD3Diz
	 qjcB/rNkhy+EfEkSB5Tkjx4/b3Pn1SjIJsWTgGq6470cNXN0ZKygz2U7YspXliW+XmX6L
	 I1S0EPI0N3XA6hw6+C+/CVdJ00JSW0mIyz7jicQRJqG/8TGrXz2RQZ9rZTzdE3x42LPwG
	 I3vo/86h70yQUE7UNskqjLxf9v+5cFYemBIftSZJAJWv5XPL3/W/gUSOIFa09c6F/oD8S
	 uoci7W2rdr5LcBU7WwwwN2v9oKaWD4ALOl0QD/DSAol6aEYGFnsUURMkRa5rAmXMgwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057146;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=y6XEyQVR9xvtbPBJWkuvYb1wDArbSDuK1ZbY9tMpjrU=;
	b=PIhw3cBKsbftCVITWqfsHiNIEffXzJkxWsar1O8yrIlrkD5W98Y7OPi4avGCu432fbES
	 6G3aTaqjnhMQNDPzvvf2mjOWEKO0SjKZPPikm+do2aqZYggwlbvhokuobMpnws5GsayQL
	 4J4a4ZNYtQW8xQ93lkZTXM6e8bJTJctJqZECWr5JimParqksatkWEy0wjqAImIO5LEWMw
	 /UaHKb8F/tJVgRjPCdekMv6/xFiaSxrNrgo7RiKWq5bhIRk5D/1R2eArLx30LhvuM/EmL
	 ofOKdX8jYwozkwWEuPexdOUbBBHonSroD9YOhekTMZCJEkHpnd/zevlMfrfqb2MFGbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QIR9kpbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83AE606A31A;
	Wed, 23 Dec 2026 20:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QIR9kpbd
ARC-Seal: i=1; a=rsa-sha256; t=1798057134; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fOrxAHHDXC+0WSVL4yTViu8VDXj3K5+2MvThbzXaG9UZdyxHOMx5yHWET9kagsGTzdryF5ke/HdrNh7IzuSSJM6HsvAdhyn1kFpxj1UKkAIktwhCFAz/7b0Kgk35evE0yxvviwxuMET1veSzTPGdJrFD1t07Yv/dLRtoK9NJDXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057134; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=y6XEyQVR9xvtbPBJWkuvYb1wDArbSDuK1ZbY9tMpjrU=; 
	b=EwrzwdpVhp8NXsqm1WQgLVDRWYGGOTkR6592B9khqHfeGL/PgbqMghgC31eL5vnOKi8FXBjjV83OQF+u1ronXxTNhshsBhydaPjan6qPfaW2d4BR6Frw9fEa/ofi21pImI8HqkEQbXkK8rxFSrl25hj1YxkoeWf3mdiTwXZTA9k=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=QIR9kpbdx420PVlIpn+dKmSIZ0iBsM9DgprZIj5ymcYpVHD1SdnEmpBMDg7yH+Fil3wf+7IQIlb6ikaiAkaqR7AjnfJRQ8LtsKsee6PGHAGZocTk8wkgYlukEvJevwRPnBcNXcM7hj8vCCgwc3BBTYq4ZZO2tUbkR1ISIsv8iTo=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=y6XEyQVR9xvtbPBJWkuvYb1wDArbSDuK1ZbY9tMpjrU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798057132373725.3264925210215;
	Wed, 23 Dec 2026 12:18:52 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com
Cc: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hp: Do not report a battery level before the headset sends one
Date: Wed, 23 Dec 2026 12:17:44 -0800
Message-ID: <20261223201743.1956850-2-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223114215.2112485-1-stefan.ghetu@nxp.com>
References: <20261223114215.2112485-1-stefan.ghetu@nxp.com>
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

On Wed, 23 Dec 2026 13:42:15 +0200, Stefan Ghetu wrote:
> Mark the level as unknown in probe and on disconnect, and return -ENODATA
> for the capacity and "Unknown" for the status until the headset reports
> its level. Clear the charging state on disconnect too.

Hi Stefan,

I tested this with a HyperX Cloud Alpha Wireless, with patches on top that
add support for it, which I have not posted yet. The kernel reports the
right level, but the headset does not show up in UPower.

UPower checks if a peripheral has a readable capacity when it is added. If
not, it ignores the device until it is removed, so it does not notice when
the level becomes known. My headset takes about 0.2 seconds to report its
level.

The diff below, on top of your patch, registers the battery only once the
level is known. With it, UPower picks up the headset. Can you fold this
into your patch?

Thanks,
Brian

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index af0ca30bd080..5a99aa919e79 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -169,16 +169,17 @@ static void hp_headset_battery_work(struct work_struct *work)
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
@@ -194,7 +195,7 @@ static void hp_headset_battery_work(struct work_struct *work)
 		spin_unlock_irqrestore(&drvdata->lock, flags);
 
 		power_supply_changed(ps);
-	} else if (!connected && ps) {
+	} else if (!known && ps) {
 		spin_lock_irqsave(&drvdata->lock, flags);
 		drvdata->battery = NULL;
 		spin_unlock_irqrestore(&drvdata->lock, flags);
@@ -221,6 +222,10 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
 	spin_lock_irqsave(&drvdata->lock, flags);
 
 	if (drvdata->battery_level != level) {
+		/* The battery is only registered once its level is known */
+		if (drvdata->battery_level < 0)
+			schedule_work(&drvdata->battery_work);
+
 		drvdata->battery_level = level;
 
 		if (drvdata->battery)
