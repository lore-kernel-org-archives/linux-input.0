Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236735;
	b=v9dwKpa83Q5zAoBlQZsxGvcUx96YyT7GHqG4CD9p118uVLoz2IDkDkZRDvwuYwXLCVt7
	 DaHbjjffTWfq0CoB3oWMP+uOlMyJAgKAZ8lpAJqkId98izbdaVc9pC6gOinbPBS9fjBAL
	 gSr93Xj0vzZIydUiN7KT0ZcouXclEObRkTRsR1mFUvgLN0+zirsd2mw1hn195X5sXUATj
	 KbOCSkqX+MOsamP34P8yqBMaZikuOvE1WhhvXDSQR4W5D7v9BynDdWyMeD7ZGwxuiHl/H
	 pyPv+hyJnh0ch5D395Dab8PdQY353/uuI9Nah5PsCXsszTlKTDCTUBDxEuSrJYQxLWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236735;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=D7Cstq9iZfvhh4feU544NcyZN0vSh0UINxtvV2+4Pqo=;
	b=EQ5FtXUWl5MTfCSvONp5LQth6IDGykWAQm9etB8P9i5quS7k5LLMQ+oMQ94XR67WsWEY
	 8ww5d60gSuO330o/DzXPe3qMmM2raQIEqXeCD7xv6OJeVDHSgLUsSBKs4za5Z0hgQXK8x
	 SeJf/4eabMR9f+zGxMjsx9W93XFqD1TVQnij5sd4jNA6UQN20tuylorqvHk/7NYvmJZsy
	 U8NwQFqXtsrM1+LT78gpEqR11w51KmuNnYzAQAinUvYnW7m1YDe8w4HKyY0LvvUR2cOW8
	 XRkpz+GxJMB8l4kMSBtiox8mP6xElnRbC6/TB8k4E1oItFveYLdW2ninigibKSQgGcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=U53PclOp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A401606A69D;
	Wed,  2 Dec 2026 18:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A401606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=U53PclOp
ARC-Seal: i=1; a=rsa-sha256; t=1796236455; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=gvFdaVmL8SD/lOgJ2zCUDrAvajC3y+5XoQ8CxITlG/fkDCDSnU3m+4WhSA9N8DMqrfhUTe/lxfEhZ58Y4maY41ZXXUCimlGBv5OrYiUeLCcQrXLqp3r4c4awdCYWjSeJnMNy58KhMH2gTpFw7cdCPKsjQa8i+f2OKA5tPDY7jOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236455; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=D7Cstq9iZfvhh4feU544NcyZN0vSh0UINxtvV2+4Pqo=; 
	b=CWvrFJVr8XKIBVdWQc0ItVwiZOWCII7/o4tt3BEvDx/w8Nstbv1jqr4y5fmQgwIa7HCcQ96LZjkjW5c1wG53UpTue2fO/8vm35/qkiYHxQavHSHgkreIIbjp9gDa1T6n0cWzw/RWObco8UbgUjxvixvXocfilRv+knxNUOa9Whs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=U53PclOpoqZ2IpKMvZoK13eSJH9b523yGVoiP0yLddaj+nLSVLASDmoLbiyP+pPTM9NiuYx5n/s/egSyInectwVWP7btQ+QUo3T2AYTeF0IzL/9cw6FQHFpD1N7rymPmMq1X2RCrdp8dHkj3DQ4fh15/dUgJk/Imh/fGftx5JEX+ccOq/Rh3VbSMF6vm0GF37Yrz9E3byuJv2QzxuuZH8soLYsCEeWTRj+Fz/gOyzSm6n570QPjHh1dHcfspxDbBNgeQlz8tRsviFO85G34XOHHOW3leA2yXYPcvrunnT6FAuqTFIbSsHCsASpq6JINqeRSa+W6E8FXTjh2B8lOIhg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=D7Cstq9iZfvhh4feU544NcyZN0vSh0UINxtvV2+4Pqo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236452825522.4980343837931;
	Wed, 2 Dec 2026 10:34:12 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:27 +0800
Subject: [PATCH v6 11/13] HID: haptic: Add quirk table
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
Message-Id: <20261203-hid-haptic-kmod-v6-11-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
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
index 009133ac50ba..3464766def08 100644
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

