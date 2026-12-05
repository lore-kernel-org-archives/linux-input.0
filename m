Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496305;
	b=3Xbb0trhrykkMwrGOtTNB1YrLJBMzP10nU98R1XvB36X1gLhpWPGBhMqvz4IOBiSVy3F
	 K/PcdJmzNuDZfXJ7dBLkbCuscNJtWvPxVjvGSfVVHGoG5EHBcW2nI2iZ3vFmcE2kFLjt8
	 hJIEMGRbnqlJ5kpW8OjWgjx6dbY4otWkfqJnS7hvJamRmCppoNIY3YuxRO8ASX+ePwCUV
	 i4tfWcJEyQV5U5wSf5efsRJ0aapW3RCSHU0osFMkAZ2YRsQGEir5ufe+4etka8V6dgbDG
	 0J21kB3Rw16/8jPb8T3Ymmogz40M94cZk/XBT6NrrB6XrwI7Qm+qz1nlLBwBgteUw0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496305;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=PKVc+kxMBkFCIv46JSULacjofuViWXCxzHCBp4NbWYg=;
	b=uf2ooGmej1g+T0b88Pju5cbPdd8cL7MuNsb08DyNxeVEIL6up6OZjHSAQZrMgbgTbwvW
	 RnwgwioUmY2IY1oEXqFNIg9aFXoU/knQosxlYHTwCiRXll/8SFJ4AFlypbQvatTlvAleh
	 liOM80UyrNIEVKycQjAO8TMDZvsD3tKbeJmCdA6R2Nd19KiMDyOAKEMptKSwPrqH3NIDj
	 128FaNLLZ2FC4ffkbemPUhfH8pJttxuma2wPoQAwb1/Jjm/680caVbWsmn4+xYXgzFKsE
	 l7DOhMgIBGMBhtbkyzgsni0XRKc5vA9JuCqcBZKAzMtw7a4IJgmX769dJIDFRPavS7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=TfDB7ZBJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AC5606A698;
	Sat,  5 Dec 2026 18:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AC5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=TfDB7ZBJ
ARC-Seal: i=1; a=rsa-sha256; t=1796496157; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YEBuu3wD1JKIIauUpfLnfC7fp+zsQpI44eKIlWV0BoIp28nTeGPiT6g+TBfReEhpN0AGANj3uEnv6IG58Kbxlxn9Tm9bYY3XUy0UStDv09PtYsU4NlXK2BTdF/Wb0uIZS+T9wJDDkQXngyH2L8SR1xC0f9pTsGHvCUMoutFCNmE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496157; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PKVc+kxMBkFCIv46JSULacjofuViWXCxzHCBp4NbWYg=; 
	b=eEw0yvdg3ps0FWdkR5YWVDb4//cuQgfeZdMfWmTdLT2n+71cH2w9g4wamwWHnOtEIJ7n+uhlUrKRpHniE4TL4bUl+mIpehhd1/JCYPEpx911/QpgJH9cYlGLs/3qV2IlkolQCV+Tu07xHU+rDrJahQ8H9ctC21jFmkJqh1lSSNM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=TfDB7ZBJPHT7LjbNkf96AXDJIfLvM41YLlsMjfBvYZX+GfniIRROoV3nrflQV6X55y/8/EZzudN1hY/5qrdavPOWBIBhDt/vryQSlvwkETzC4BTi/p3RO7T3iQIwrUR7HR4U/oaIFdyYap8Sp4ATYRGjtccA2P8Fb3lqinCwjj54sShw7xUiMyxPQCAw5SNB3OwKzWUBlo8uWD9JQUBMwKfXySouRBBLCnYa2Zt+pTK7vxnqYMVJhIQ/OE/RhfIr1YSnqIlfos+Lu5QgTF6iyVaDW5Kd/l0BHfnW2a+awUn1Fq0s4W05Z22ixPvLdEz0mO1ByxRu5+C+Qz6Tb3MrpA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=PKVc+kxMBkFCIv46JSULacjofuViWXCxzHCBp4NbWYg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496154036167.56832381948618;
	Sat, 5 Dec 2026 10:42:34 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:42:01 +0800
Subject: [PATCH v7 12/13] HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to
 disable retriggering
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
Message-Id: <20261206-hid-haptic-kmod-v7-12-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Some devices do not support retriggering. If the relevant fields are
set, they do not trigger at all, as if no FF effect is played.

Add a new quirk flag HID_HAPTIC_QUIRK_NO_RETRIGGER to zero the relevant
fields before filling the effect buf, so that faulty devices is always
triggered normally.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 8 ++++++++
 drivers/hid/hid-haptic.h | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index f3118876d1b2..0b75dff9fcc7 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -28,6 +28,9 @@ static u32 hid_haptic_match_quirks(struct hid_device *hdev)
 
 	quirks = id ? id->driver_data : 0;
 
+	if (quirks & HID_HAPTIC_QUIRK_NO_RETRIGGER)
+		hid_notice(hdev, "Device does not support retriggering\n");
+
 	return quirks;
 }
 
@@ -287,6 +290,11 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
 	if (ordinal < 1)
 		return -EINVAL;
 
+	if (haptic->quirks & HID_HAPTIC_QUIRK_NO_RETRIGGER) {
+		effect->u.haptic.repeat_count = 0;
+		effect->u.haptic.retrigger_period = 0;
+	}
+
 	/* Fill the buffer for the effect id */
 	fill_effect_buf(haptic, &effect->u.haptic, &haptic->effect[effect->id],
 			ordinal);
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index 1a5aeffe7f37..739b6f43fa7a 100644
--- a/drivers/hid/hid-haptic.h
+++ b/drivers/hid/hid-haptic.h
@@ -19,6 +19,8 @@
 #define HID_HAPTIC_MODE_DEVICE 0
 #define HID_HAPTIC_MODE_HOST 1
 
+#define HID_HAPTIC_QUIRK_NO_RETRIGGER	BIT(0)
+
 struct hid_haptic_effect {
 	u8 *report_buf;
 	struct input_dev *input_dev;

-- 
2.55.0

