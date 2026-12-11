Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958002;
	b=jbkYOKLLa89Y0XMKygS7PbpRf9YjAPmeD1bwn2aV2+riJZUANuAE6cY7ZVAYtM2qzAsI
	 Uh2NRr+JBZcJOf4hNnDSqOfo2jmbcVYv8KGFBBh/94qd9yys6B+bC8/JUldABA628vEmF
	 ZUO8OiFbevBkP8nOHP4n/OUDSX4fbOZL1tgJSl7qcNV0z52o7HGvy8Lf7qe4Rl+y/D8Oq
	 KjamuBV2P3yuDsYvpW6A5iQZD++oG/2NNllw4wVackWaxOXeJLdymJfZrdvPeQS3/TE0C
	 ATf6zoFVhYSqYSe+mpyyjuk41WAcPmSsc8NzuD5OOds3gNZm8t5yFYxSHWc/wA2poFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SyjFtd9EAGsovS7nS6fKTmPknVY6nhfPwJliFKzdMOQ=;
	b=X33Ku7J/99xUH1qe0d1fnxJ3t6xC8jiHnITKIDb/4Mgj4P7iJk42tFMxO8i2+MOqvVke
	 RgmJAak1inW00NClHz+v5ZULUIEn0C0nl1BBM5Nmmkv2cWFaktoyGKoOTEnjtJ0Er+/Cz
	 nqW3pfHdGzpd86KrzS0WEfVItATZhc6GOKVm04Rln8pXdLViq7ljsYi6+6+1lp+JFPPn7
	 bxtiJuTKkuHtHYa6j62TiGK8vBl8L603yJN8sV0LaTjQ7ZHcl5ediRR4k8QApb3l92Zsk
	 d6Mhbeh7sTB+RefLpuTrqa+AFkeJwW6z1HfAgsm7iMaGuL7PcKdA91hqOGB3y3u+xSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHJ//z/A";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1E8606A682
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHJ//z/A
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so62152a12.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958000; x=1797562800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SyjFtd9EAGsovS7nS6fKTmPknVY6nhfPwJliFKzdMOQ=;
        b=KHJ//z/A2355PynXVwmj9CHAZblECgd81Lkdkv4f9E68O3lAHC7wNCgiAJ6roBR2ez
         lB29vT3LE6bUjqZAppXIEzhBD3jkfipNEYnXbI0q3gNa32J6hAcx1bbtjWgj55Gr44CA
         4psBhYeEbrhlNV2yOQDjCE1YLnsA/Y6c7kJq+LFxOl03KDSqQOa0Q7GahydGCVHuKBv9
         PQM8REfgNmM4P/iH8jQmrjB2fkyD1NcIpHdb2DvtfYhOGNPHM5qt1Np7XHpVVZm98guZ
         OGIRLD/MS8vgZnX2+bUdNsrhtnpAS+AZWN4DhvhF6+n20zBs3yt+uYdrvauBeJ3L2E78
         VOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958000; x=1797562800;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyjFtd9EAGsovS7nS6fKTmPknVY6nhfPwJliFKzdMOQ=;
        b=isoNbdSg9ItI9iDIH0Qy3fVMqqM9OiIqfKlPFTX7whLQo+9uVRXY/Q1zU8g8bqYNtg
         ygbZrgx6CmPuhghsBeqsSJxklK1mKqXxf2Xk0VEyMDYM6E2uIGVbrJAAbQLVvEdIt3bc
         Noekt87+Qp5u1b9Klt0PiFPzoe6RI/FFvqYtepuWUjI7E+W/6dg41q5pTxc5V6v7iu3G
         GVn4NjzJQV8nnzXn7ukVTodjR2aphylsTCq2cvpMOhzS5xYzGjXvx3/p8/4vXxpYrgz4
         RJke1EGWVMFm0J63pmrzKGtTC2qFN+Hvaet/bi725v8SsG7KLbmJwVRbgEA746ypa1JK
         GNUA==
X-Forwarded-Encrypted: i=1; AL+hErH5pFC24MzdtDz9OSpgLA0zOq0QCt1mZkSO9tu7o00AYYJaPv8pjeu6vPvaRJfA9rsMFqONNv4Uh5Pqwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/y8AAtP+tCkuDRoBurL+5t3kuwQljG005wBJgwzx2wfjGQQnbs
	TCT8s9ORq994YsFZ9xWchne6CfsswAF+xeStal63UdGmlfT3UK2eS0Hz
X-Gm-Gg: AZFdTZcgRbIOaYMTMl3jlQjiFLd2s4yb9qNwXOSaFSIB2QHIZN6yfjIj4WTaTotAWJk
	z9c7mjHzCNwaPEBVf0SJ/QHe2iGDo3HMy6hevUtVVyfT/6vSst6xakvHnxcd+tuamAu5/h/tG71
	4NvBFsJpTIue7vhRYFezYYS3J+uZfUr6cQTJ671SWpYgFeJyPVyLtOvoAuCB9CX1hdbPf1q/rO4
	sU8R8KJXc4nbZA6dG1NM/1UcxzCJyCtaEwsJfzSvKXZhtQf8IvoooVLGaZVPwuEcewh00ICHmv/
	H6/Go2237ijsFDl5tHHS/5ot6m7GmCSHcDNt4gLd8hiiEAxdYMla6SgERtmpPXdE0QCI80Z0Ibq
	XAjOoxD/0q0RgIQO2nxeFCAQQl7SlmUn/YOhfjtMjBImAbUHK2PJ5IKnf/6mRXt4hm8PuRFAd9G
	TSdsoOlplGv45tVGOKhMYgx9h930SNJ8nkwQFawoEIIPFsKoLmiEFSvc7Yc/HN4Aack0KCB4w72
	FYZM66I8Wifdgj2ReBIpLNN0lZ5DR5zoPZ27OILIwl335GoaQ2scHmabrJnoKse9hbtSO8F1hce
	KC4Z3W/sZGI9AHN63py7cKWxb8NJgtegPaXx+SyCa7mdAJPqElbe8EdOUpO2aGl/A8qdjr4zqrU
	sjq0fO4U8
X-Received: by 2002:a05:6938:a008:20b0:c55:7408:53db with SMTP id a640c23a62f3a-c55d0983d04mr69545366b.0.1796958000354;
        Thu, 10 Dec 2026 19:00:00 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:59 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 30/44] HID: pidff: Refactor set_device_control and reset
Date: Fri, 11 Dec 2026 03:59:03 +0100
Message-ID: <20261211025917.2662277-31-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 6c88a89863d6..ec6cb5cb7db0 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -882,33 +882,31 @@ static void pidff_set_gain_report(struct pidff_device *pidff, u16 gain)
  */
 static void pidff_set_device_control(struct pidff_device *pidff, int field)
 {
+	struct pidff_usage *dc = &pidff->device_control;
 	const int field_index = pidff->control_id[field];
+	/* Detect if the field is a bitmask variable or an array */
+	const bool bitmask = dc->field->flags & HID_MAIN_ITEM_VARIABLE;
+
+	hid_dbg(pidff->hid, "DEVICE_CONTROL is %s\n",
+		bitmask ? "a bitmask" : "an array");
 
 	if (field_index < 1)
 		return;
 
-	/* Detect if the field is a bitmask variable or an array */
-	if (pidff->device_control.field->flags & HID_MAIN_ITEM_VARIABLE) {
-		hid_dbg(pidff->hid, "DEVICE_CONTROL is a bitmask\n");
-
+	if (!bitmask)
+		pidff_set(dc, field_index);
+	else {
 		/* Clear current bitmask */
 		for (int i = 0; i < ARRAY_SIZE(pidff_device_control); i++) {
 			int index = pidff->control_id[i];
 
-			if (index < 1)
-				continue;
-
-			pidff->device_control.field->value[index - 1] = 0;
+			if (index > 0)
+				pidff_set_arr(dc, index - 1, 0);
 		}
-
-		pidff->device_control.field->value[field_index - 1] = 1;
-	} else {
-		hid_dbg(pidff->hid, "DEVICE_CONTROL is an array\n");
-		pidff->device_control.field->value[0] = field_index;
+		pidff_set_arr(dc, field_index - 1, 1);
 	}
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_DEVICE_CONTROL], HID_REQ_SET_REPORT);
-	hid_hw_wait(pidff->hid);
+	pidff_hw_set(pidff, PID_DEVICE_CONTROL, true);
 	hid_dbg(pidff->hid, "Device control command 0x%02x sent",
 		pidff_device_control[field]);
 }
@@ -921,7 +919,7 @@ static void pidff_reset(struct pidff_device *pidff)
 	/* We reset twice as sometimes hid_wait_io isn't waiting long enough */
 	pidff_set_device_control(pidff, PID_RESET);
 	pidff_set_device_control(pidff, PID_RESET);
-	pidff->effect_count = 0;
+	pidff_reset_effect_cnt(pidff);
 
 	pidff_set_device_control(pidff, PID_STOP_ALL_EFFECTS);
 	pidff_set_device_control(pidff, PID_ENABLE_ACTUATORS);
-- 
2.56.1

