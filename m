Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975020;
	b=AryruzNqaT9W0AT0Cjbv/oZAjHTTutlFwGgMolD8kOcxcOTGiKRcB+/+dJBhc5BOADi2
	 GE9GJk3rT1rJ+jnARhy0PlqcNZse9fY2M9lApxENYw0GRO7Hc1DMH+u3Vpg7Rrgu7y1yN
	 SZAGYIdUApxKJR78hn8RY7vHc/AaQEz1ZHVfl8J9Bst8gW46Ktz/mh9veuZwJmHjdF2kF
	 BhzYMel3nHTDgXcRs0xa+H2g04xJAdHQXoHw5uiiJ6uET95v1ShD1X8PnzTe/k1yQi1Xa
	 Ph5JYDY4Sp/8ehk0nSCKhuD9JcevEAv2NYyAI7xJTpbbTlXd1+CcfpNpFe2MmqZqPuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975020;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=gt7PXi7jhIHeCamIOI+nesyH81iLTkzleQK5aVogdsM=;
	b=fTlUlEEGW4MK8ZUqvrphIDlm3PuaTV4vVX9K62u73mpmHuc4rAWKB25DpYr/De+9geBk
	 PIABOHLLGEYJUl5whnyAp2PmH3JU0AT1DJxe2zFRsIoIipZAW9HaruM5RdveuNmoYkLEM
	 R/7Ec9V1qOx59WJRO+brj9o6sOEOU2t1mkEIeMdLhaPEkn2kQ4T2tNIJiJo/fKmZ5xosR
	 L+cN8z+758uR5/8kgbjHBH4asZ69YLAb1RQYYKsjd3y8D8CXk8BpdWLeaTh5GHps0Fb2O
	 GQhL4HlBPdueiYtKg8cNfk1RucEMecQxZwsii1T3Fktu8B+0Uwr2NKCPm6kqMKHj8+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bCBvNwQ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702F9606A688;
	Sun, 29 Nov 2026 17:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702F9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bCBvNwQ6
ARC-Seal: i=1; a=rsa-sha256; t=1795974886; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=atFRBRFGYoWag3U22Np+PNP/eLCrZG3xByFLEMoLaoFvERbdWxYjfSvyH0h72Vvjk5piescJkojTPHDvENf6wul7TmeqvmZroR17oqNOw8sqQsqVMJz6cK4YcDOHL6c1NSAH8ImEqIyaouYejWSvQn3ZR0ALc76oj3sjSYAAk5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974886; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gt7PXi7jhIHeCamIOI+nesyH81iLTkzleQK5aVogdsM=; 
	b=emcQ2BmTdA1/oX5l5yPTMwjOuQxnNhsS97RUX7BTZ+5c3s51YkFNIewnLeiyndPJsevNyi+ESUv29DsxyolBbregEz0o79Q9fFl43/Beg9KfRZ+Cvre2+ckqNQi+BxwNmnIwJjgVb654MWjG9ypHDYcdTtKbzxaiJu1bgCyeeqE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=bCBvNwQ6331kKxe2Z9joTPcd32vq1Iw/qg27B81j9c8WANNPIRstpZy2cilr06tD4ABeTKPX8mIvpYCb0u2YLfcxWiZGQmcQY2iyc/b6Z08gm00JelmLt2eEYCdz91egjzlLe5yVWB0xfhkquTl6WHbLKHNY1yQudgvG0AbwKAdp2PYNQSUIWOZliOtTpLCz1OJ90Ga1gcAlXkCLhC+923UTa6gnnn+Cu00U4inwhMjRXwTDTctre8MhSd8pXQQGbwLJqZYYNuzJ/bJcnI7TH1Z/rMPNhMM+kU8noWolIuVFOOGLyRdSTbrvCPVWIItYD4IfZCYDTmI096TJshN8Gg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=gt7PXi7jhIHeCamIOI+nesyH81iLTkzleQK5aVogdsM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974884231811.5243609397302;
	Sun, 29 Nov 2026 09:54:44 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:31 +0800
Subject: [PATCH v5 07/13] HID: haptic: Adopt pr_fmt, dev_fmt and hid_*()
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
Message-Id: <20261130-hid-haptic-kmod-v5-7-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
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
index c8c1c7fddaa6..3edda5d6018b 100644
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

