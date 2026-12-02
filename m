Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236633;
	b=H3pUAzqrSSSVIinvGHgQyBGeOOwWmshdLhrrNxPOuFPiFJvklickrSKIHH1Kl0+mkiqN
	 FJSFgSmMBOP87uo+L7TyThdhVAFvW++ewe0ojVXm9msip9ya4kRKw1K4cnJ/+SrD/WV+K
	 L3wfzsIkY5ThRTk0QKMz7Z8FCxnRzJCX3NyU1CiWDOSWTl3dh6i/rWY3eSpSckiTDC7Al
	 gzz3Lu30OjKWJQQmSmtLvBRpDx1MmNHLpNv6gz8UXaS8ixu13apkI+BLRC6tQLE5HA46u
	 nv1gLOOHCpRSg9JsRIdrxcEHsNDNq6eEOuUB5d9HBsE4tZlw7PbSSBTu4+ErcKTtrtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236633;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=u1JGNzh+DWtcOxRJ69IHpBEIthWt0mVttVXWj8PbPiY=;
	b=nwWSUip6CVzUGluFLVPUnNfaZpUEKPyyWqNJKeDFC3RTHT7SvhJbo9yEuszqQh7PNnoP
	 9U21KJkVg+JDABbroPWuNDDWSADzvzOKrwlpM7yvjbz0aMRkw3aP0ZjIrTVTjOL+PXc9b
	 59tMKgBE1zBtdtc2p5NbUru3bpq7ppR/wS15tVbkJzRePBOi2uFbk/9tnAy+gzYnyTNpi
	 u9k1FHacmQ2lP1eWgSEw+i+glYYTQVVeXbNvdLHy1JXh1xPQ0lQbUQlYeJS/8qj0FCUNm
	 NQ33ZIDtETiMJ5a3Ead2pZzb7Buh/mj0P/QjlHOksJQyU2wK3iQgGWsVuDsuNy03tFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=A98RQi6Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAF3606A695;
	Wed,  2 Dec 2026 18:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDAF3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=A98RQi6Q
ARC-Seal: i=1; a=rsa-sha256; t=1796236445; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Nb3DhKBnnJ7v+n1i2st5fBnFG6yLijbc0TF48k42HVcrNqQ/XwyhHuvNuSUSKq9GYaZJu7Vg+ySu9KvXPF0cOnAV+KtU/uaKDiY0VEk8aOuowTpy6+FZiex/NznreQ8RvOPqFZdEEOC8aCiRXPeG7LWdqC+W52BA/5WnU+bN7aU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236445; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=u1JGNzh+DWtcOxRJ69IHpBEIthWt0mVttVXWj8PbPiY=; 
	b=O+JjMI92HdTZMG3/k+SXy52pJVwT8GIFM5XCVY8FptmlETfMxWYam9gBCkPP3PrN3RJHzKh2R5Q6VULRlii3Ox+wv9+GA9/Ph3pBrmYYT7KYR9nm7WLcAoSxkoPNQ+r8htP1A9xBwqkg9aF1rcJ0s+oxhOPcVN7K/bX6UMfX/h0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=A98RQi6QF56NpCHZir59aIi9oe8WdflmaG5Jug/0IlWRs7y5He6UEp6QAE2442SNDMeVoWFXX7Im0qAoDL5PN9JEYTGYeqfMZq/NGBFI90XJY9SoRb/y6+dO3aGtUqlwQ4/q30fgJcxyu/500Gu9TOYyFGrUscofcQlJsDpXaYbbT45YVdrjoscrMJG5JxhAEUrdW4QV5IamhW7HK4EcleiWbZVKVzw5v/M2dKaW9hocBgiUM0Af0fy4kwoaVJhgIKBY7dOYmnsnzp6GfqsdSk+B+wKFHu6uMK+YqbdxkX9xrg1q30S61fHYkk1qzWBN/ZeS6A5jIcaaE4sQJCrqsQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=u1JGNzh+DWtcOxRJ69IHpBEIthWt0mVttVXWj8PbPiY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236443216760.7642176745271;
	Wed, 2 Dec 2026 10:34:03 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:23 +0800
Subject: [PATCH v6 07/13] HID: haptic: Adopt pr_fmt, dev_fmt and hid_*()
 printk helpers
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
Message-Id: <20261203-hid-haptic-kmod-v6-7-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Now that hid-haptic has been converted into a plugin and will support
all sorts of devices in the following changes, printing messages under
other HID driver's hood may be confusing.

Add pr_fmt and dev_fmt to help identify the source of printk messages.

Meanwhile, migrate from the tedious dev_*() printk helpers to tidier
hid_*() ones.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index ab2366a58de4..bd2f72e94b12 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -5,6 +5,9 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#define pr_fmt(fmt) "hid-haptic: " fmt
+#define dev_fmt pr_fmt
+
 #include <linux/err.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
@@ -18,8 +21,7 @@ static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_hap
 
 	if (usage->hid == HID_HP_AUTOTRIGGER) {
 		if (usage->usage_index >= field->report_count) {
-			dev_err(&hdev->dev,
-				"HID_HP_AUTOTRIGGER out of range\n");
+			hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
 		haptic->auto_trigger_report = field->report;
@@ -418,7 +420,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 	}
 
 	if (haptic->max_waveform_id != haptic->max_duration_id)
-		dev_warn(&hdev->dev,
+		hid_warn(hdev,
 			 "Haptic duration and waveform lists have different max id (%u and %u).\n",
 			 haptic->max_duration_id, haptic->max_waveform_id);
 
@@ -449,8 +451,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 			hid_alloc_report_buf(haptic->manual_trigger_report,
 					     GFP_KERNEL);
 		if (!haptic->effect[r].report_buf) {
-			dev_err(&hdev->dev,
-				"Failed to allocate a buffer for an effect.\n");
+			hid_err(hdev, "Failed to allocate a buffer for an effect.\n");
 			ret = -ENOMEM;
 			goto buffer_free;
 		}
@@ -461,8 +462,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 		hid_alloc_report_buf(haptic->manual_trigger_report,
 				     GFP_KERNEL);
 	if (!haptic->stop_effect.report_buf) {
-		dev_err(&hdev->dev,
-			"Failed to allocate a buffer for stop effect.\n");
+		hid_err(hdev, "Failed to allocate a buffer for stop effect.\n");
 		ret = -ENOMEM;
 		goto buffer_free;
 	}
@@ -481,7 +481,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
-		dev_err(&hdev->dev, "Failed to create ff device.\n");
+		hid_err(hdev, "Failed to create ff device.\n");
 		goto reset_evbit;
 	}
 

-- 
2.55.0

