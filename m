Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975116;
	b=af3tP40YvrK0FtqdmK+WD3+P5/Mx8F6yKhU9I7xNVP2Qc52Vwc+OuTRz+dDhJjeV0mXj
	 uwHaeZHwLmhD25hSn8vJ9eWLjQBJXLShe4jsyhHzgyTcxKWOKCrs3hRk1RHLqTEdSbaac
	 gexGjhF3RXqcgD+6+18Pk0Rx/Piqs2vkYFVyh61KyEtlsYv688tJdCpdxlt2gpcC42XvG
	 EXrtKMWCfaxLtque0CzG4wbSXOP8hgGmonRLHLgX4LYBSw03hNsmULrGv3xGyyLK7GlxW
	 NcHGU7ufCXAgktCNk6rlsIsUrXH0CDamp9kpCROmDTnaXvQxwULBsCX08e0DNOp9Y3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975116;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ufehF28q298D1hlwhpiNJK6wlQ3qWYbJLxCHPiV3wcY=;
	b=v3RnaOvK5kK0z43ZW7kwQXlWY1SOme3gjaE/UwyRrlY6DSe+mgq0/4N0Kclb2eJMGcNe
	 bLf2+9J2dyeaxsdNC8npM3moRC1CvflwlbNSkSQPXwQe58muii6e4iUOVLCC7DXh3ONYE
	 plNAiSVW2lKlWY6/Bt3137AsTC4Ry3LAoOnhk7m/GGSXI2dyakvX9SiYeDQIXa+bAaHyL
	 sXuVFt5exJSO5p0d8aAivuINAqqry25MRNqEsu5zKKSLRIcNZ6geaxnJm1ntmN4dmoWC8
	 n98wOAfo9gD/nEcxfnpCPkhyDGR3oBjoqcKdTFxdPBMW9y2+zwROWdDrG7+BzP4nb8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=i7PzXOyP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C73606A69C;
	Sun, 29 Nov 2026 17:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C73606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=i7PzXOyP
ARC-Seal: i=1; a=rsa-sha256; t=1795974896; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jdSs9MP2GL9ws4cm7IXBj78qb6dW7LhMX/gOSy6umIEMYZ3jlKd3yHcA9mWcMV2D7PDDH+1oWiDkg31TWW6y/Z3P8tWl3Kp/go5re3xyEzu0MH5v3k9WBc3+CXZ6LkizwjAK9yGj1aVPyDCgCR11KZ7ujvbzLUPm3YKb20Kn40E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974896; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ufehF28q298D1hlwhpiNJK6wlQ3qWYbJLxCHPiV3wcY=; 
	b=DWRf/8Yg3pFxGfgF79X7nEEBu1Nu3lX5wMw512m0/Su8x+970WrRIWUKMFsa88cjf5qHvGlEc/HiiFZEhZlrpzqj5cR+5UuPDB1eZa1qjuGDWyTW/j8BVn9Fim/gh00/zdA54Ki1JUO9i4nRP/NVcVr/2eynLc7mD1ncqhxK/6o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=i7PzXOyPh40W6osQhydzEPgmnGKnrgpPJ1c0wkzc5X6HAoExxss7Um+QkP0mjp8HXZdOAxuIDvHzXzKdnK2vV0hl09oN+P82l+w8MnuQ/6JIYgq3VFlMXkw0VhuX34XQjLg5Y6F2NlI4XzXIW4nHgpoxA/2+kjLKHW4zN85Kew8SDluO8jPyh1Us3rCWnp+/LzmTS7noQLbgHM3IEf4ptbQ12ggBFeiC/94VzwBjtY9kdel7jb1YlLc2pDO7/xorbN29TOgIDzBNg4zsj7ME2i95595Pbp3AKuqIqEmCxv5078gTi5M4DB5sw38lqXgsqaVvqOwboaZrIU6Jr+C49g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=ufehF28q298D1hlwhpiNJK6wlQ3qWYbJLxCHPiV3wcY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974894534106.78913011692225;
	Sun, 29 Nov 2026 09:54:54 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:35 +0800
Subject: [PATCH v5 11/13] HID: haptic: Add quirk table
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
Message-Id: <20261130-hid-haptic-kmod-v5-11-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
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
index eab7bbaaf504..1c314c273316 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -16,6 +16,20 @@
 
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
@@ -447,6 +461,8 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
 
+	haptic->quirks = hid_haptic_match_quirks(hdev);
+
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
 	haptic->max_duration_id = max(2u, haptic->max_duration_id);
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index ad2aa267677f..350948ae6866 100644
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

