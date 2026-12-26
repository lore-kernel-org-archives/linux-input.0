Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298280;
	b=bkys4FtKK9bsBLf9iErnxX0HXZUjf9n2lKJsNCuIFmm3erR/0yU3IwlPfCv9c9zVkzcT
	 uTknlzdDOF+DoDNEWdhZMWpP8vx/s1NpQEvwTHGv0FvnijtAfvoGapJA/QIuWgwg/h3HD
	 v57UgxqCJQe01wHuck7sOtnOrSjM0J8vUKTrHOFdr3ZCg79vIrOHNvafJIQzbpmOsTMaR
	 a/d6PyEjq4zZuV7sr2o8tHVWkaARjRulEWLtOfHRvVD/q+76K30fpve3E5/Co5xoMOkdr
	 2B1RGHkh3jtlqut/TAN83dpL/cT9eb3GiCYkGtWnnGTEIUtqEB+xsR9kEt8KwywNu3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S1ruACgydwAgGwpXnzYaIdXio0veNTnoxyYPiLS3Wk0=;
	b=IxGRLxTa69LY5yTEZe0h/y2U+rIRbA/RbpagWaaTeOohinvS2AIJs1geSqSFH4ys+pWq
	 OZ6Z6E85ZnV1MgT18scBCnm3p1a0dWBcMGVTWWtkmXiiN7RpBrWZz9Fq42p3jNZcyiMKD
	 cHz1iOoEfxADFtINhuupbRZw1KyIJqtqEee6Fn48V5k7ZNno2y6aHekS+Do2sTaXU2sO4
	 ClF3YfnUXR9OIoVM4J9AdMzGTb8SdUE3p0pRifJP6gk6GmuqiMuz+MeJESd+ZN+Y2YRXV
	 Q7pqnX4JVUUzYZ9IKv6eXdoWQIEP/LH6x5ZE8DSay6d8GB/zGI0x8Zxh8H2MDWBYDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJQapylm;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C592606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C592606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJQapylm
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f717c96531so24725135ad.3
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 07:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298278; x=1798903078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S1ruACgydwAgGwpXnzYaIdXio0veNTnoxyYPiLS3Wk0=;
        b=YJQapylmIfAkq46ZbQOI1mK1o8Rb4ig8Xu18ZybVD41NEin1NJO7sufkWSVj0uulbu
         O74IQYuEVxQU0knTg0phHY6FQhwWpZoTlHJGaVRLvvQuukI/bQPadfMDwtp8m8SRISzW
         0SrBO4mfhQLoa/4VEvAM7oh0WREFjqmqo8AuAkUn0RoNL9yRsgkQX2P/y0OEopcnygRT
         HvTv8Tn/uNSErPk0FTIEs0AeWmZuhHp35gB2X3RkR3EvsZ/tJ+aDlAuBiwUP5u9iJXTg
         yJA7gHgUNGkBBefjuaO4PJPVj5s7qMEQc9gafwV8H0BMADD62u75z3KarYygzvGbPoeP
         BDyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298278; x=1798903078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S1ruACgydwAgGwpXnzYaIdXio0veNTnoxyYPiLS3Wk0=;
        b=b8z0Qprkh/aa/Ze7K76cqfPck/uEVs4nn59butRSXoNibwa8fE054lX3R1PJnSfyyc
         o/gSnZ/b6v2uzL5/ph+UvNxR7EiWaGwLVSSSM0hNmaX0zH+zzuAbFk/mnHwJwFlV2Q1e
         DCiBsaRChf2u5DbW/PZ73zE5PeoogpqYLJ+S6tRcJLhFLUQvzItEc8tSdSKKg5QaFLXv
         zUvotbO9QQnr5hxZ0Wcurr1c8IeBVNoQOFw6iII/+r/bOMcmUcSiAtcMxXiwFqpwm7DI
         w45mMXZ+kyJkJ4faeGIoIGaN8vKVJmzh/cdU6uidUeu3vfwc14k211KR+CgLm7JdbmvT
         VFkQ==
X-Gm-Message-State: AB4q+uHsnZuHO/D/THGMrxq9DPCWd0WkpXowWwodbqHVVmfRdBLt9YGv
	ZNc7SlH28b7HxVKX1SLXZx0EjVfJ5F8WwCqTqd20EgBEpp9e1JBdwrkr
X-Gm-Gg: AZFdTZcsYnQ/CjS/0wXUnJFpilXpe8lcZ7EI3OdpMxSEM3tZ+oRFgxpC5fRUEc6xctR
	cvROVexVDZE1sbtM+hDt8MqdTRPddAqxptIhwe/NtVnn5JlZurU+m4rZDoHe6NofugHhGzp9lb1
	NotR6f/lmByTAIoBb932biECt8PBCMreDvTdyQ2rQlEPBj6lNzyOVgxe1dbT0k4K9XmF9SWFmeP
	eJrvLJf5oaRbh7ARTGKWz7kGZbu9JcRi/xIfpzfgMRJXR485s9HB6KFdRhET8KSEKKAB7KM3bW9
	S2Y/G+vjcDIw9t7hw+Q16tXTVWPbuM1ds3JEGNN/bE4Xv3QczbS18tE4f6/4QTFsVsinOGU7NFX
	OSsN/fVvBUdhkzgyeWoHNWe59YscNlFh3FRwK8irjkOpSerVZaYh/K+yYn2thm92dQrMGbBcy67
	NaMD4HpbjsH6t8NyXP4dLaw46a8J46AiVqlNOiJJiPt0uQx1k+k4N1vrRRmpJ46PhDRjfe6Zq3E
	2g7ektVBKqa53/wdVxhxsIVD77NqTWMxtDVWinmERebaysGFZqoq9yWQfog0/kGhmWKkcAyXODl
	r7GCl/SFNfKbuuhFIVeVk7l2vnGxh0Z5q73Yf3wpjkfqTQ==
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr150427265ad.58.1798298278412;
        Sat, 26 Dec 2026 07:17:58 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm45439855ad.65.2026.12.26.07.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:17:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: hid-oxp: validate raw event report size and collection count
Date: Sat, 26 Dec 2026 22:17:52 +0700
Message-Id: <20261226151752.1098692-1-congnt264@gmail.com>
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

oxp_hid_raw_event_gen_1() and oxp_hid_raw_event_gen_2() index data[]
and cast it to struct oxp_gen_1_rgb_report / struct oxp_gen_2_rgb_report
without checking size, causing a slab out-of-bounds read on short HID
reports. oxp_hid_raw_event() also passes a fixed OXP_PACKET_SIZE to
dev_dbg("%*ph") regardless of size.

Additionally, get_usage_page() dereferences hdev->collection[0] without
checking hdev->maxcollection, and raw events arriving before
oxp_cfg_probe() finishes can dereference a NULL drvdata.led_mc.

Validate report size against the required offsets and struct sizes,
clamp the dev_dbg() dump length to min(size, OXP_PACKET_SIZE), and
guard hdev->maxcollection and drvdata.led_mc.

Fixes: 84910c459d65 ("HID: hid-oxp: Add OneXPlayer configuration driver")
Fixes: 252c4bf1d931 ("HID: hid-oxp: Add Second Generation RGB Control")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-oxp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-oxp.c b/drivers/hid/hid-oxp.c
index 2b6432fec1ea..440a163eee1c 100644
--- a/drivers/hid/hid-oxp.c
+++ b/drivers/hid/hid-oxp.c
@@ -308,6 +308,8 @@ struct oxp_attr {
 
 static u16 get_usage_page(struct hid_device *hdev)
 {
+	if (!hdev->maxcollection)
+		return 0;
 	return hdev->collection[0].usage >> 16;
 }
 
@@ -318,6 +320,9 @@ static int oxp_hid_raw_event_gen_1(struct hid_device *hdev,
 	struct led_classdev_mc *led_mc = drvdata.led_mc;
 	struct oxp_gen_1_rgb_report *rgb_rep;
 
+	if (!led_mc || size < sizeof(*rgb_rep))
+		return 0;
+
 	if (data[1] != OXP_FID_GEN1_RGB_REPLY)
 		return 0;
 
@@ -391,7 +396,7 @@ static int oxp_hid_raw_event_gen_2(struct hid_device *hdev,
 	struct led_classdev_mc *led_mc = drvdata.led_mc;
 	struct oxp_gen_2_rgb_report *rgb_rep;
 
-	if (data[0] != OXP_FID_GEN2_STATUS_EVENT)
+	if (size < 4 || data[0] != OXP_FID_GEN2_STATUS_EVENT)
 		return 0;
 
 	/* Sent ~6s after resume event, indicating the MCU has fully reset.
@@ -402,7 +407,7 @@ static int oxp_hid_raw_event_gen_2(struct hid_device *hdev,
 		return 0;
 	}
 
-	if (data[3] != OXP_GET_PROPERTY)
+	if (!led_mc || size < sizeof(*rgb_rep) || data[3] != OXP_GET_PROPERTY)
 		return 0;
 
 	rgb_rep = (struct oxp_gen_2_rgb_report *)data;
@@ -435,7 +440,11 @@ static int oxp_hid_raw_event(struct hid_device *hdev, struct hid_report *report,
 {
 	u16 up = get_usage_page(hdev);
 
-	dev_dbg(&hdev->dev, "raw event data: [%*ph]\n", OXP_PACKET_SIZE, data);
+	if (size <= 0)
+		return 0;
+
+	dev_dbg(&hdev->dev, "raw event data: [%*ph]\n",
+		min(size, OXP_PACKET_SIZE), data);
 
 	switch (up) {
 	case GEN1_USAGE_PAGE:
-- 
2.25.1

