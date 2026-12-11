Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958004;
	b=YYw93YWsXTbVFpSN+kcz6HAOewyY4NMqQuqRayh3PTwF0apOIB1d8bicKEqju2dDguH3
	 TJAlZasYOlsWE4ivlj4jUCPbrAbVvv/9o1P1096cBuNEKSUn46JHv/Ipmkk82h+17VUa8
	 6rKrlbq6+A6Lj1mkY8pzQZwd4hXKCkkk5+sT34IxXVZtcV4IvPczAodX6hFWGwA91q6mX
	 q5kApA9yiFkpj+6VbgWf7b7Dm+RRHe8HCw9qiyQ9g/d454rolBsNR8dFqJD17uBsGxTPA
	 ofjWo0+5GVBUgTvwUvTjSiw55dRLm1wqMif+VdEgfVFyssKAagptO0oUtfQ5QmLEDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZpVeysWY768o25uSXtQZhydx3A4lztco0LPW22/oCXw=;
	b=4PvXK7dzLO3TmpHeDCcfbQpKlqeMK+ElDGKMBlsLCOev1mMWdagnanp1eHr8aFEd9S7Z
	 7LFCkChPWpA15aMC63/Til/7g9i5xQQeHB/TEosG+xCsztSgYehs2tuyq67PSm3X1YeSx
	 xuWV+aNMVatAec9AndFE/NdCVUvFcYYAPbQl7I1wxawblT48vt+Mpzzc0/G9tPxqai4Zw
	 clS1VHusdMF8uzI4xAqFYXQdals7t/yRPtALWdmzH3wqudUyOo5+nOPE5nfra978WzaSJ
	 xSe5GtLyleyYKYRuac9uriquu+/r3QUyzfJfwCiEW3s8eK2w2JkjRS59vV6SC2d7wUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y12NxeSt;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC664606A68D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC664606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y12NxeSt
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50341a12.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958002; x=1797562802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZpVeysWY768o25uSXtQZhydx3A4lztco0LPW22/oCXw=;
        b=Y12NxeStzd6ybyxivKoxiF7MbcvrzL+t9QGlim92f5ogVf16OhtzYGLD7+qqrsj9R9
         +nuytTl+n5Ec5WZhTVP4Bzhi2fcA0pooP2EB6Ujm57evyBYYObOcmippHI3WFEAd0KPA
         7zkYk+JWKhTDPDo9wQ8HINuBlYJD6gmRsfoUSTSxAfG21kN62e8e9NBvJ66Pr8UkQF7w
         okdGhuiSett4g7cB9jpGBOtcX9doiRBd3c54R3wCD3TXvN2gj1/1duECVESQwzoKZEVu
         bm4XGa+s1P1JJSVNVyKmJflzXK9245bvcxJXvsK56BMmAsUuCg7XCXHtq4JXr1eIP2JS
         1HHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958002; x=1797562802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZpVeysWY768o25uSXtQZhydx3A4lztco0LPW22/oCXw=;
        b=uOorfsGqeDs+DSJa9gOusyYoQuHeVwLzwKSBPjEGbSX6d+GuzwLcQrmTWDT8CfseDj
         wREPzICAAC1F3EqQI2cIq4Xba5CB/uDVF1tv3f9ML5GVVZndVjEMCc+zep4nrz6wl9Xv
         AIDz8CIC2NCqdevkY5CBrYJFECf/iWOnSNU7hx+v3RmSw/F66BhEY296bvcnG7YG8U6v
         Gcs+vFS6XEAr3ayyTDxTCpiHraNNA4qwugUr3KXSDZjT5CLaUqKpOIZbip2Jt5VgzHOr
         t6621kv0AV9vpp6rZiBu639sEubt9Dg9gweL6xlfXKy19yrDIbLQ8F//CaaKEQLMn9XK
         npjg==
X-Forwarded-Encrypted: i=1; AL+hErFDtcx5MmtTBtcxE2LhbQLc8qSWrHUAGgUdaUXzj74UN/OSB7KcwXLYQbmgEoyISP+cINF6ahXaNREjiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYeRyRX6d7QuXRkFrDsmzN98SHV2U7meftiGgDRevpMVpvvVVC
	6rScAZbD8bw+GaCDmzOHyooQYqRpi4YwQNXoeZs3lFyN1hKuk4eX1NiT
X-Gm-Gg: AZFdTZckSlSXlJUEdSOPu/JfyXWyWV6CzEA7yT7QqBvnhmf4xmgXe8GhbBpplUzIDHh
	baUTg+z+syHzFxc/mIEJhghGZQXG7UlUb3XEih8wAoedSTtXTf3+NAjGWQjOlUPpGmbqR9ht3rM
	8qJF3lKYYmtKva2Mi1BcQbv7oRYcF+HcK/EgOMSCWSvnwHHGcd7a1suP+4QvvHqsgLhCKEUp0bN
	HONi7zMslZqtq1aWYJaJeu3/WjL5QL2bVAzlXEGz4/CxcjZiNL/BgnR7cww8ou/ERSdaFdpagX8
	i7OKiGu+cTNRZxfxMpbbDxU/vr5JkxoiMbOwenULbJUVW0qOoQzIu4kwj+zCvPYvVEHfhMa05dQ
	vaQhgDV4Qpgx/MukSb02eLipgwWagSwUNpfHmmidyOYFYiiuiWJm4zm/H0NnLJ3GOyzxnrXeOam
	MYUY4g1oFUHWemSzUn9oYHH3dVoYq5uCUKFlOB+hseNjaf83DixENYkfraHFV8AIm7jA6r3DZUw
	WFBIJTNx35ZcOxt298MNes21L3S54Frhsjg7yV5gkfm3w4nyolkidndRTFoLn91sXoAdkPPQPDp
	M4ffjuleGNOz4daNZ/jTT8S1E6DdczzdCsSNZNKryWhaVDtzRRvi734P1GG3zImcqSyVQ539+rG
	2ANmIwQ6R
X-Received: by 2002:a17:907:ec0e:b0:c51:f757:12ee with SMTP id a640c23a62f3a-c55d1121f73mr79910166b.3.1796958002285;
        Thu, 10 Dec 2026 19:00:02 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:02 -0800 (PST)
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
Subject: [PATCH 32/44] HID: pidff: Refactor request_effect_upload
Date: Fri, 11 Dec 2026 03:59:05 +0100
Message-ID: <20261211025917.2662277-33-tomasz.pakula.oficjalny@gmail.com>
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
 drivers/hid/usbhid/hid-pidff.c | 50 ++++++++++++++++++----------------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index c089e69ace12..0e892d4426a3 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -951,46 +951,48 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
  * Reset and enable actuators if no effects were present on the device
  *
  * Returns 0 if device reported success, -ENOSPC if the device reported memory
- * is full. Upon unknown response the function will retry for 60 times, if
- * still unsuccessful -EIO is returned.
+ * is full. Upon unknown response the function will retry for
+ * PIDFF_BLOCK_LOAD_RETRIES times. If still unsuccessful -EIO is returned.
  */
 static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 {
-	pidff->create_new_effect_type.field->value[0] = efnum;
-	hid_hw_request(pidff->hid, pidff->reports[PID_CREATE_NEW_EFFECT],
-		       HID_REQ_SET_REPORT);
+	struct pidff_usage *bl = pidff->block_load;
+	s32 status = 0;
+
+	pidff_set(&pidff->create_new_effect_type, efnum);
+	pidff_hw_set(pidff, PID_CREATE_NEW_EFFECT, false);
 	hid_dbg(pidff->hid, "create_new_effect sent, type: %d\n", efnum);
 
-	pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] = 0;
-	pidff->block_load_status.field->value[0] = 0;
+	pidff_set(&bl[PID_EFFECT_BLOCK_INDEX], 0);
+	pidff_set(&pidff->block_load_status, 0);
 	hid_hw_wait(pidff->hid);
 
-	for (int i = 0; i < 60; i++) {
-		hid_dbg(pidff->hid, "pid_block_load requested\n");
-		hid_hw_request(pidff->hid, pidff->reports[PID_BLOCK_LOAD],
-			       HID_REQ_GET_REPORT);
-		hid_hw_wait(pidff->hid);
-		if (pidff->block_load_status.field->value[0] ==
-		    pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
+	for (int i = 0; i < PIDFF_BLOCK_LOAD_RETRIES; i++) {
+		hid_dbg(pidff->hid, "pid_block_load requested %d/%u\n", i + 1,
+			PIDFF_BLOCK_LOAD_RETRIES);
+
+		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+		status = pidff_get(&pidff->block_load_status);
+
+		if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
 			hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
-				 pidff->block_load[PID_RAM_POOL_AVAILABLE].value ?
-				 pidff->block_load[PID_RAM_POOL_AVAILABLE].value[0] : -1);
+				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
 			return 0;
 		}
-		if (pidff->block_load_status.field->value[0] ==
-		    pidff->status_id[PID_BLOCK_LOAD_FULL]) {
-			hid_dbg(pidff->hid, "not enough memory free: %d bytes\n",
-				pidff->block_load[PID_RAM_POOL_AVAILABLE].value ?
-				pidff->block_load[PID_RAM_POOL_AVAILABLE].value[0] : -1);
+
+		if (status == pidff->status_id[PID_BLOCK_LOAD_FULL]) {
+			hid_dbg(pidff->hid, "not enough memory, free: %d bytes\n",
+				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
 			return -ENOSPC;
 		}
-		if (pidff->block_load_status.field->value[0] ==
-		    pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
+
+		if (status == pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
 			hid_dbg(pidff->hid, "device error during effect creation\n");
 			return -EREMOTEIO;
 		}
 	}
-	hid_err(pidff->hid, "pid_block_load failed 60 times\n");
+
+	hid_err(pidff->hid, "pid_block_load failed %u times\n", PIDFF_BLOCK_LOAD_RETRIES);
 	return -EIO;
 }
 
-- 
2.56.1

