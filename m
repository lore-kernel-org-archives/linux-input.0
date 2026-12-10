Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926022;
	b=rMiuAGAT3fRB/lZXgQVJJtm/nK4p/vLzQRa3L4HHu8ZcsFLN4l5i79HZviEBn/H/Cn67
	 aiFfTZQ6M9tiPTwBfAogBf1rW/NQ0dBeYOdy7tVpUnIySqq1xdGZW842UjKDGlXa7hsJ7
	 YvjFqVrsvgj2OkCfDTxtetRdEsKzfX0Sdon3ON9lL8RFRQWncT62B47Xe6t4y3r/aZmEG
	 yYZpYGaaML5mIswwsF4Mvr7OPPp+fZo/0IFcG/k7QBS26DBpQ0gJBRjuOXIPQMmThjuyG
	 kgdxdKiWg5gDHs83hs3RB4NtfUkyy35TyD7lWBaQmXTey3erRVwAjC30LP1hDS8x61Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926022;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=SAosRuHd2UjzFI6L0QzKmwdAyWF04wyT5Z+RzxvIv3s=;
	b=QJE5uneXvK2LenUhEn8pulVGvM5p+rORJeQyFIYIAXqZATJSXkG+pQyuRjeT11DVpB0K
	 X3NHOabr2zmNp1YqU8tXXAmngodiu9nRLv94rQwY2F+SwA1+5ih2Blc4ZFS7tk/spfzGu
	 dtwiqVsfrv8bAZmJU0YTXwV23t3mCYmpmT9Tk+qKr3N4SzhO+bt1ySBVmpffMBl6AxiYp
	 AoqQOtVvN2m4ddGda047q+rVqX2aUAEAH6KAiCvoPUZ4OaQR06D0QWi1h9qURhikOJlcq
	 JbNepS941THucikLJogQWrjnxpccnT/aqdLCmbh3PSdeffl7z+1t0Sy8sogZu5Hs9+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VAmC+EBe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44FC606A31A;
	Thu, 10 Dec 2026 18:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VAmC+EBe
ARC-Seal: i=1; a=rsa-sha256; t=1796925886; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lhevIIRibHED2D8Fplm1mgBjX1HPTtNZ/QZYxfW5zeRXRI1l/sEWdK1AYHXWaGuntOHl8+5piwyioJ1BKqvGfeK/sndRwYLYLMKr5CB83kbHI+G9+6krI31MzW7cmvc2NZWVsQZTwB8oHNvQBNxApA+O46gDBd0vIpPiN6+ZPY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925886; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SAosRuHd2UjzFI6L0QzKmwdAyWF04wyT5Z+RzxvIv3s=; 
	b=RGukhYjC0A6acs4vOYSWNUBEGh8u+2Plvo5r6BHi1e4By5P3XpIo2XyIKvkK+JA0gwI0bgjx0OK5DHVxxSpr1eWZMLipYQNX6dgxTJX22zC4zlTUBRqtPp1oxVAurL25VGQgFUQDdd1AtE/ZKI4MmiJvrp924xb/NdTnyoIutsQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=VAmC+EBevl78Fy9lFPDSHW4ELw1BuaQDUqQoDWBg+GHzuPWauMNnWdeNPmQr0/DeWciEkCdbjL3tP1ielI+afC02qO2xzkSfBpx+uWMXbIH36detj7MGN2MF6X+dItU7Dwpc9m2MfOEeZi+mVy93rMIHbwyxW9W7DqI80VbDr6NLIKNjGVffl55QGZpuq7NNzxjXR9nimV2gx2hSo7japyYXtzBtfrcELLnQCxUPnUFr3CMOIeTJr2og2N1hKIrOcgPAR2+NdjLIIQBmRJjqCA5idlWmduD3XnkjulbyFgLrPfla5kKDuL8MqLhEZOXAwLXuz+qtehp6Fi0lnN1yVQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=SAosRuHd2UjzFI6L0QzKmwdAyWF04wyT5Z+RzxvIv3s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17969258599091006.537177981446;
	Thu, 10 Dec 2026 10:04:19 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:23 +0800
Subject: [PATCH v8 13/15] HID: haptic: Add quirk table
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
Message-Id: <20261211-hid-haptic-kmod-v8-13-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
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
index 5d736d9a9c67..b88bc3d33f1e 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -39,6 +39,20 @@ static void hid_haptic_get_report(struct hid_device *hdev, struct hid_haptic_dev
 	hid_device_io_stop(hdev);
 }
 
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
@@ -434,6 +448,8 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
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

