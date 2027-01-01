Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831370;
	b=Q+se+4seGLOANrJODz6MAFTNfEc4qdALz5oIVYLq1FcaLqgJM1uUCSFfh+CS1AstA56d
	 dNRDKvukCo2sOZ+jsWFsoTjF59tH1Ai/QtT2LfQ8y7KE8BFMr6Hv4jPqKhX7jiGGgRHHs
	 4nyYyKkMVJxQM73caqkIhZRgH15APtUeNTNX9mQVUADMohdSzwZFhqNCiR5aLbcTyZCtG
	 bbuqwg5YKhAteGgsCDejdj6ZHZkyq/DGMBBDhVbziJkhttwf19BdZOLpVHCvpXtcsvSgo
	 o1RDn5IH/pQR81tSVkieyBWq7IhycwHpbuLA71KgtF8XCTAHj6UldnSc+jZ+Rx3/1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
	b=KHo5lx+cziq8KtWowy5pZoYhOj1z+RA/ej70zWZjmuyCId1J9/XgVTVq/vLJAQ8CeQcp
	 pIEbcMIkrpTMPehV+Dp+WvNExTCHXPoXnfu7PDy4w+j7mQVMCJhgqtN2z6kpgfbnyfm4u
	 Arn5EAHr6G+gRCJTPfeFivfFaA8IZ0pUJ5suL5W3J+7EgQ8tmfClgi9taaT5JrzXyKqGM
	 nY/Xms2Mdvkr4kICDNHKLHhaNAuxg1o4DFxK2DGhX2Urz0pAkHrKkMi0tvIP5Q8QRcy+9
	 AXSPvslfLNM4fE3YEbZV1qoZyH6KeAGV/cbcHu2GsZppFMmJOTLnid7W6YftdO6l78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W9/dI7nO";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7EB606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 19:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7EB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9/dI7nO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso76337175e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 11:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831368; x=1799436168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=W9/dI7nO3t6efn9eRNqs9Kz4mH8msIgQJN/prrCZekCpZTqB2Rva/dlcO10J0kfg/r
         k+RG7NroFLYF4xcuT9E6dJAZBMhWAld7FWA3cXR++wz7iK+eeRqAsf5P0UgZeI+2HCBs
         ASeOYIM13kBA/bDHNugcJS/eOa0JUY9i4wb5J8/jemzp2h2uhSW5Sc8Mm1imY/Qwu1kg
         pXhPI9qfChmlGLqzS9DwbaozYg3jQ52eMiCeuV6WqD6KJMm25Pq9/GXRs/aN9JLMTosk
         xuCbW93agn4A3CwiCorAmUtPRHtaweDZlVcIIG99sQdtBk2hnRio2xG5vuJb9J90hFNw
         FEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831368; x=1799436168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=wmuuX77XE38ABExLXhXjkC/UBwQb4pu4IJJ36n0F6o0ZUnkuEtSLnIMtiW976pwHl2
         i6yXAZz3eT+OnAXRQS5Rqaix/RKLV1w6aKZViuyU6D4xIQj4swbjMkyi1eJAroTV8PuO
         gZLnDtM5Uq85QmX/HH+wtqwtiwW1hyjzTZ+HKZzzTfkcpF1qQFkl/sEvQuJhZnj2f3Xp
         NTgTje7IcPmIuQtooD8q8hjURLjj/EnYswTYPC44FXDEKJzZOkHZOQhVvoqFbf5r8Hwl
         wQDyrXnQKDq1BF3bEEetDkm5psyZ4vS5Ld9wOhd/vyQLF6Ri+oP91RQNdH4ko5kej9LR
         y0BQ==
X-Forwarded-Encrypted: i=1; AL+hErH+byk+SauxHwOGG+G9LrsTQbQYqK5g77h3V3TKoyCa3bfjaiWN/wkz/YVjxIBGZ0joy7dR/7zVt2krtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGj9Pnd4gnQSK5R6m11m8CCner63CwntK7NOnxa+BStLLkkBO9K
	KParOFdOrG90/W3zLzAl8WsQ5oQTkLLlepS3z5Z6Nzu7CbRSLXMQbHXY
X-Gm-Gg: AZFdTZcPTb9CxbAt0z9rPuEB3lmMBzWHhEIqK0Vu3IYj5jalTa/f/u7Y4SHww8Oa6Rc
	arRuXV+hQuyHxAuvHLTHCTXiWa6p4QfMGMfsHoHQk4+820nbaHJFXIscpPq6GRKax/4dbCKp3SC
	Crm/PQX+knGaylfrVo+d5oZzUfOgMLqzXxMpFPyBTzHonDOT1SRDptf/fObbMH1uqa7MH4sTlO4
	ntx89txeibPNWYquIjhPUan6Z3U8izJSMmm6x+1+kbHFOMuDnuNnQVwZXxeHOM26OoLta3/G4Aa
	m4mImlySTI36UJhlgR9K895LfqQbEiv8XmpNxm5E92Ev94ilw37aCcMGfbcrrxvcVDOzqfLzXM5
	SEu9QVHkcafNFHFnIeEUVlTGBj0KtlkTpuxeM3eHUcqIu1DbxNhUMJOE7F21/AMP3Z7+mZysJ+6
	MHnWaXgP2ONLOeVjwAusTb0i9yGfLElKek89voJ5akaqxassqL9jW2qE0jIJNTNfIAWUr1A2f1U
	suJKN9jq5mEoLt18pDVB1BIlLZ027wa9X9KOwwotUlIbbsa64tpopcRTb4HNPQ5eHXiFRNNuwkk
	Qu5o/glsOZOrIGOhYArIcMlv0VmBUbp8Bad9oUPjeFXuuC5EKUMDE5vFy+mAD0TkUJOVLy2lEY6
	U80ukcaFuwVpjLBy55L5z++OMoZk=
X-Received: by 2002:a05:600c:8714:b0:4bf:47ed:6fb3 with SMTP id 5b1f17b1804b1-4bf47ed7262mr84522845e9.16.1798831368576;
        Fri, 01 Jan 2027 11:22:48 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1062620485e9.5.2027.01.01.11.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:22:47 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v9 2/5] HID: logitech-hidpp: skip touch reports without an available MT slot
Date: Fri,  1 Jan 2027 20:22:39 +0100
Message-ID: <20270101192242.191405-3-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101192242.191405-1-dmitriy.geels@gmail.com>
References: <20270101192242.191405-1-dmitriy.geels@gmail.com>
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

If a new contact ID arrives while all slots are occupied, the slot
lookup returns -1. Selecting an invalid slot leaves the previous slot
selected, so further events could update an unrelated contact.

Skip this contact and let frame synchronization retire unused slots.

This is an AI-assisted patch.

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 545faf334bb3..d911f431b514 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2998,6 +2998,8 @@ static void wtp_touch_event(struct hidpp_device *hidpp,
 		return;
 
 	slot = input_mt_get_slot_by_key(hidpp->input, touch_report->finger_id);
+	if (slot < 0)
+		return;
 
 	input_mt_slot(hidpp->input, slot);
 	input_mt_report_slot_state(hidpp->input, MT_TOOL_FINGER,
-- 
2.98.0

