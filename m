Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925959;
	b=jIwe0kDKMb+Fvw0qtpse5nWsV4Ecb5yJf2+XWkAQmpaQcXgvTPrbyfDXj+XKLQnD4pat
	 fZx75EkSXrl8Y0v3+KBHs1+Lx9rYuGaxNgUhuhippQ+cxwJ2PjqTxn1HhW8NvifrV5cBY
	 a7e+pnlDa3mOzbR/hr9yz02QVcbyZVkozYUHEESeoxCCfncQFtTvKeUrBBUzFPk9urdab
	 SnLCA7K+oydNndyUDjhs1hXFoZO4XAZx3RK/21i0i0DDRPhio02vn1ijG5tqzyo589WeQ
	 xQLJh6Zl7nRoz5Vfyub7lBFNIu3ee4lBEmIVyf17BcAXnalF1lT6iwh6Aw8tM0teX0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925959;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=RxXXuJ+e3XtLg4L8iJ76D3kU6phwd7/zw7ICvhlwBNw=;
	b=R3XKJM92f9kNfwrFY5qMWTbP2lMMkOkmK2r1Ggo7x8LL0LCooAnkVcKMgWjMIcJMlNIg
	 VF02OPQrtcyjyTROSR9tczoTjQ8UHfQs1gibJaV2P84bhrop9bSSD4jIrdFgyIxjuzDQ/
	 mZUFuu6hWsnFDp0HnIlsIa1C+Ju5ANkIsqwV0kgMGU8Mr5Mh9h7ZIcDpGbIbqYngkcVpC
	 Wyeq2ZkFtxgD0RHrmQNtuVdawe1tQKNVba7xuNGyjR24malJb5ctVhEf/N0Z6hkITt2rj
	 rbwB+ggLOyYxdeD9pC0jMZ03C30RCP0cTZ9wrK+s033MLdLNQMWcDJkc00D8Igyuzfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="Df/s05GH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9666606A31A;
	Thu, 10 Dec 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9666606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Df/s05GH
ARC-Seal: i=1; a=rsa-sha256; t=1796925864; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=eejyGkJepntJZxZo7OJ4m98/FD81sRd9Gg2litwZYH6Qw2zP7h5BuxObpYTv+71UrtukyVXy9E9eUkADiLyyVRHquSxn5yyUtTxBxrcb2qwqkRbBdQxf+Tf6pSYs2DxNs1MT3aLpY7a9N94IhVIfNTTdEOt8YbNw9FNfL2RYARM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925864; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RxXXuJ+e3XtLg4L8iJ76D3kU6phwd7/zw7ICvhlwBNw=; 
	b=l+RgnkyUuVGPE0wuRI2cpapQetvTAdMCdncJm/xgrjdiTFRWD75PJAHd4Qxck82lfGPo1xbcgzh15+XlKVWErbjoZYxiweM0P136JCxtlXQxmwtzADWmcPN2jBs6VMFKd84ae5184zqHVWqjafDV6MXBknAc3n0Wj+VP1U3cW0s=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Df/s05GHvTSSfZ0/SzePivoQ7rLFkmrOwp6Wnc3EP9iVPXDT7NbPXQnt1URfLJn9SHC8HQVAybVJYQEF48yPtgbD8GZYkyKqA98VIfdFoZb7HZtPpcBXNJ34Vd43WR1ZWFIgEx3NN19TCZ0/xDfX4NaQmBAP4s8D/Df8TFI8DQGbVDUdq6xZ7iXEZz4ozoDCQ+rRnQDcbD2R7ZJWKLUzbvniwaCY6ReiapN1mnKnXudScKg5HDwKUKLBzzBqmk465oNO+2iXsqavZBxr3IjfFa3dkOfQ8+veeYC3oq4xqaBDfTzva0C7ubfyaca2lVddbQETxnMftr9eMBvtP80ZAw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=RxXXuJ+e3XtLg4L8iJ76D3kU6phwd7/zw7ICvhlwBNw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925844501382.8621139701753;
	Thu, 10 Dec 2026 10:04:04 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:18 +0800
Subject: [PATCH v8 08/15] HID: haptic: Adopt pr_fmt, dev_fmt and hid_*()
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
Message-Id: <20261211-hid-haptic-kmod-v8-8-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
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
index 9f8bc8078c6b..885c4e690baa 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -5,6 +5,9 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#define pr_fmt(fmt) "hid-haptic: " fmt
+#define dev_fmt pr_fmt
+
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/input/mt.h>
@@ -19,8 +22,7 @@ static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_hap
 
 	if (usage->hid == HID_HP_AUTOTRIGGER) {
 		if (usage->usage_index >= field->report_count) {
-			dev_err(&hdev->dev,
-				"HID_HP_AUTOTRIGGER out of range\n");
+			hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
 
@@ -413,7 +415,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 	}
 
 	if (haptic->max_waveform_id != haptic->max_duration_id)
-		dev_warn(&hdev->dev,
+		hid_warn(hdev,
 			 "Haptic duration and waveform lists have different max id (%u and %u).\n",
 			 haptic->max_duration_id, haptic->max_waveform_id);
 
@@ -441,8 +443,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 			hid_alloc_report_buf(haptic->manual_trigger_report,
 					     GFP_KERNEL);
 		if (!haptic->effect[r].report_buf) {
-			dev_err(&hdev->dev,
-				"Failed to allocate a buffer for an effect.\n");
+			hid_err(hdev, "Failed to allocate a buffer for an effect.\n");
 			ret = -ENOMEM;
 			goto buffer_free;
 		}
@@ -453,8 +454,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 		hid_alloc_report_buf(haptic->manual_trigger_report,
 				     GFP_KERNEL);
 	if (!haptic->stop_effect.report_buf) {
-		dev_err(&hdev->dev,
-			"Failed to allocate a buffer for stop effect.\n");
+		hid_err(hdev, "Failed to allocate a buffer for stop effect.\n");
 		ret = -ENOMEM;
 		goto buffer_free;
 	}
@@ -473,7 +473,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
-		dev_err(&hdev->dev, "Failed to create ff device.\n");
+		hid_err(hdev, "Failed to create ff device.\n");
 		goto reset_evbit;
 	}
 

-- 
2.55.0

