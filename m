Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496293;
	b=BPzmzd82ZX50EwGq3Rzlg+roCA7GTVzSrDPkG0S3ZLOXqCeOhoU6Vdyz2cVQN+H6Kl+F
	 qUKFc1GzFHV8oNyPYBGY8zvRQA1+h+Ff9I6l5QQcXFoL70V/uAQNMXnmKb+cjlSZVHfke
	 ocud4IwjYzhdsOPoLUumAohuafte/mvl3vfChgOn7yNE59bUAVY8b2UCEqoho/f3+avRv
	 PoMzMdwfJhZwaQtjwcupUdahBTsV9AOL+TVGmmQO25zY+CcnC5Q9IfwIN4KlHVv7Hqawz
	 CuBZ6WSpncQffapUEbsMWV7NgHAcm//+R4raVK7LB3XszZ2CaSwngVk/zQFpa/LS9xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496293;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=GV6NOsNynZuC3ieCVJRwc65sMQJRrz3SOQ9zzoDgzIc=;
	b=vydQNo759+eh8TQkDeRzASd3SMilr7zZ0+4kLdyUnUgPh5eD6H3vvkyeY25C47Er7NZd
	 xDQlff3ZBb6btrX8qwe3ijzCeirjN2FqPuEeRAcucKitbPKsha3/nJDepgFdc7OuQ9zcU
	 2Xk8FmFhJRVRUqnBD0IiSmuE4ixwMBqF15iEM1KFYRx2ib92LsGho0C1FPwgA59sYylSj
	 /0/5EGuPgL1p/R/UYfjaAz+GRHTksm4IoYupqOL72ytVhGCj08bVgmHDBgDfsN9kF1gnj
	 Aj4feaCtJt0CS4AQ3JQfPJfOyq0kird/SD2AjIvKroWNdxJeGTN3dfL1DwCBQQC+gDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bACw5UCy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2AF606A69F;
	Sat,  5 Dec 2026 18:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2AF606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bACw5UCy
ARC-Seal: i=1; a=rsa-sha256; t=1796496152; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Jq+ApxD6Sc5tsyfYrgoo2VNHVtnpTWe3bFx3D1wpU4OhHN20nK281joBgOHUDxRFqj1kosHoq3Y9/VvGRrXh5PJ4OFTJYnRqiNf1hOLKym6F5+x8EgGlcvT+SeyGWMEEw6KAFU5KHdV/LNAAyWj5k+fiLDOZk9Dd3TXU5piPW40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496152; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GV6NOsNynZuC3ieCVJRwc65sMQJRrz3SOQ9zzoDgzIc=; 
	b=D8ihSelIf94uSkLTlrrvcMgejwRxGDasfGNzmZRtrseujH8TQXZxlcolkgg3q+hNMbp2nnXRznrlNxudcPVpEpBCXQOZG0xaT8GjbpDzogTbAK1LP3/HR887iupu9GRc1ztCM+a0dN3qjVNfL9t7amIAaAB9eTGi8Mu0KBP9ZoQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=bACw5UCy6fj1Vx91C4N2EV0AjJ3TC4KavAUkEDtFKa8nG10OqqI2+aUULW6NjMQCx/3d36kzIpjbev6RMR1D3yydBreYvxGrUXVtq0yuDNGi2Hai/zWx57CVB+tfgUhbtREVPj1ODNtJwDgMKcBgXl7SEuivU0Pip7P8wZ2vZT+cy3XNreXodbjoVGbxf3w7tIZX0sBBKkEPu8dGF4hlzNl/BgBCMVKo0BCyeTPZfGjOdZSb+xVKxJLuXvAh//9Rm8xMNOm5Dfu7bpff7X9MrRM24qYQqPs6CPFiSz+OGgIkEsTyRgkbbBeWEBqcciMyydMHiXuYGH0vl6djlZB9FA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=GV6NOsNynZuC3ieCVJRwc65sMQJRrz3SOQ9zzoDgzIc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179649615138152.36487170398141;
	Sat, 5 Dec 2026 10:42:31 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:42:00 +0800
Subject: [PATCH v7 11/13] HID: haptic: Add quirk table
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
Message-Id: <20261206-hid-haptic-kmod-v7-11-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

In the following changes, per-device quirk flags are needed to handle
faulty devices.

Add a quirk table and match it on init.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 16 ++++++++++++++++
 drivers/hid/hid-haptic.h |  4 ++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index aae4ff1f0cca..f3118876d1b2 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -17,6 +17,20 @@
 
 #include "hid-haptic.h"
 
+static const struct hid_device_id hid_haptic_quirks[] = {
+	{ }
+};
+
+static u32 hid_haptic_match_quirks(struct hid_device *hdev)
+{
+	const struct hid_device_id *id = hid_match_id(hdev, hid_haptic_quirks);
+	u32 quirks;
+
+	quirks = id ? id->driver_data : 0;
+
+	return quirks;
+}
+
 static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_haptic_device *haptic,
 					 struct hid_field *field, struct hid_usage *usage)
 {
@@ -448,6 +462,8 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
 
+	haptic->quirks = hid_haptic_match_quirks(hdev);
+
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
 	haptic->max_duration_id = max(2u, haptic->max_duration_id);
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index e6b0b1fbfbf5..1a5aeffe7f37 100644
--- a/drivers/hid/hid-haptic.h
+++ b/drivers/hid/hid-haptic.h
@@ -5,6 +5,7 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#include <linux/bits.h>
 #include <linux/compiler.h>
 #include <linux/container_of.h>
 #include <linux/err.h>
@@ -56,6 +57,9 @@ struct hid_haptic_device {
 	u32 *duration_map;
 	u16 press_ordinal;
 	u16 release_ordinal;
+
+	u32 quirks;
+
 	struct hid_haptic_effect *effect;
 	struct hid_haptic_effect stop_effect;
 

-- 
2.55.0

