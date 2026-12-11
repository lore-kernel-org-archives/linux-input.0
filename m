Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958005;
	b=qwDsUysfgko4E8wphIrYlsjSCWGqGO7kfVmOt7NNg4xRCY5JfHUEs7Zan/w1YIf2vpkB
	 9V2l4n95AggUZsYl3a2kbEbaPia+iZEPFEJga3i3QuvvoJ/wKDy8m+95eCH6vAEKMX9pP
	 gVd2KSdZcOvOlp8XD4ZgwW4w4RSS1219phfCsnBL2zjyk9w8DXhqySX5IBuCFmodbD1fh
	 iTJ3V6TI1bPE0xd6718MrbsNI1yUiq6ZXMj3Q8PxUN3pFt85FSokh240s4zn6rmk+Uhuv
	 gKS/Tk9tyjQKCZPVXlgyWQBXhsJLFpyFtPdiMlqIwonhref+XTQ/o2PSDCTk6AAm8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rs/HYdym0gy7uZQtc3CLi9R6zareHjCOfulRpsMRrKI=;
	b=m/KqRIqNRuxx2LcDhjdeWePt7Qsji/IzaswtCklG2Dt2AXAu/h2u6AqrW+QNZysKi7gI
	 hILfFVk0XPPcjC6cSOyQz1qMBXN4QR4MuBnRArnCR+DXm0O/BIcsjHHUQup1IMkUIfUe5
	 NPVfGBacCcun/WnV4eui+LimcExjG4E3a4bwbkUUhQs2sMO2IX2i3VPNiS4bqJJfvb0ok
	 i5o1lrGEl2bc6f21ZsLQEynkaX4SMH61u6EdTTuYAvkVEeGkHAZNwPAOGG99TVer/X41b
	 M0Fl5jTxlFMSP6joG+4IhIuE8rlAC/FlGypSkogaQkFZsxBN/WmQo0GhwYYanLqyY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5zqkOFc;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF1A606A68D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF1A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5zqkOFc
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50c2be615dso4219366b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958003; x=1797562803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rs/HYdym0gy7uZQtc3CLi9R6zareHjCOfulRpsMRrKI=;
        b=l5zqkOFcNXuU2/Yj5LyYI7lK1iBydopVPfhgJ8U0LrOLNc9GtA2b7iyil0mqV4Knkd
         RiAblS+4umevooCVRhDjO/PVDdM4Vss781Zo9X3OM9yF4hwAYtIuUeKfCfPj7dh5Qefz
         Mg4s5UiNbBghEMFmTWU8bYRUg8heCxmgWwFe6d0DPiIz7qYBhlKi/ToAVnVmeqej6rRY
         6KRrBvUTki0P/uwxRQv4CHD6gHfNYtAMvGs3Ur1HcvxAenV9tQctD+g1E+pKcY3h6RgK
         rsRHLWbH4feMulc2jZU2hMf2kaf67xJmgZHcY5ef7nG97lerrxZcTj7NLPu6uaRaS9+v
         w3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958003; x=1797562803;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rs/HYdym0gy7uZQtc3CLi9R6zareHjCOfulRpsMRrKI=;
        b=EYFhf7CgpcyqShUAEgoiZGuyZX3svqVzOAoB9La3+AF/xw6LsEHvBaZgFt2Y1k0zf1
         pOsjulzidOL5kkFtAvGSWKWS5k8q7j+GaKoRCMxdp6MuAcXtw0nPXnkDhR3x4MC/eue4
         u+2+k2hUkMfYgIR28bYtbtL2bUb97NcvO3k8eenF/GxVN169znDbmDU+XBA4od2FKp6L
         egfBnUmKGTfUJNScB0lAWKlSNbgrrfi18hcyjWyCid1frdwFbv6s8oEcr4oB70FRCBrs
         g4BSYEp+MmylWD3HsEQrnxIO/NKeXYUJgAbhIaah2fiWVcsT/ur4FmUq2OqtVtxTgUAI
         dnXA==
X-Forwarded-Encrypted: i=1; AL+hErFRXaTddA3cbTPFEBdkqJVWglu/1oLNj0AFY7StRPlm/0AV/tcjCpBNiIxcTr4lbMQ/NNUkQf49FZctIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHawNp3jB80FdcINO5O6VxV95COpc7FP40ckRz/K5O7QehJedFR
	k1H81OMvSvUUfwfqwAtUqOlp+HaGOXCnJMrokqeH0K2+8Pb2A9X8bXn0
X-Gm-Gg: AZFdTZd6kX3Nzlso8nDOsMfvhejDAkj3rvF+LXn0sHnOK/sHkBWO/nXuXiIdHyRvVbC
	BHiWHbCYhk9dsFY+E/pFtqcd2wDSbJlorvd/7MxSHmnufciKHfnYwQpkccAH+UMY7vrZxF0W4/D
	cqOa7BVsQVe8/0w22h/AZVpVhBfijhNqoitDeK/BuQdNPOidrQHz8lHOFWyEurSlMsLs2COssiL
	xbcGrZHbuN30KJKoW257zZyCTAY4eHGDt0EqSuCYxM1v9s9GsI+ogwnCKQc2brDXIBByHg23A/T
	ori39kDQri9Z2LcjoFmKme6rJ4epmNK105Ssl7cDjmCHAmvFQE04Ue4dd6r5mJG6QNuBSHtOMR3
	LxJSbWsfhx19X/9uzucbfb74cyWxLQtlep0rHPVfBnTHZFzNo1K79vNaELT4RWhU6Ky8o7P/SpE
	btWOmxvPo36ZscNHJ5Y22bDfA2A62kiJwL7ejivbKWvlw7SN3TgPqmyoFj8eH6U9G/A/rmf0eOa
	1mpgrx7gnzfbkYtpRrIFTDSlkjuydmt1Z2/w6FR6ol1UUQZP2Hslr8HQRglMr9OqSIuncg2SMPD
	PlXCR7HMzoKzxOBvLWrwj9ImKJGjMv7vjwiwBBO75cv+zZjsrOZM4QzVKu9kwG07IbzlzeznfLH
	2epBmzVg=
X-Received: by 2002:a17:906:85a:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55d0a9d050mr66035366b.0.1796958003159;
        Thu, 10 Dec 2026 19:00:03 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.02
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
Subject: [PATCH 33/44] HID: pidff: Factor out request_effect_upload status check
Date: Fri, 11 Dec 2026 03:59:06 +0100
Message-ID: <20261211025917.2662277-34-tomasz.pakula.oficjalny@gmail.com>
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

Move it to a separate pidff_request_block_load. This logically
separates effect upload request and checking it's status.

No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 72 +++++++++++++++++++++-------------
 1 file changed, 44 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 0e892d4426a3..1cb21bb3d7ff 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -945,51 +945,67 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
 		 pidff_get_safe(psm, 0));
 }
 
+/*
+ * Request BLOCK_LOAD and return status.
+
+ * Returns 0 if device reported success, -ENOSPC if the device
+ * reported memory is full.
+ *
+ * Returns -EIO for unknown response.
+ */
+static int pidff_request_block_load(struct pidff_device *pidff)
+{
+	struct pidff_usage *bl = pidff->block_load;
+	s32 status;
+
+	pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+	status = pidff_get(&pidff->block_load_status);
+
+	if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
+		hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
+			pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
+		return 0;
+	}
+
+	if (status == pidff->status_id[PID_BLOCK_LOAD_FULL]) {
+		hid_dbg(pidff->hid, "not enough memory, free: %d bytes\n",
+			pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
+		return -ENOSPC;
+	}
+
+	if (status == pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
+		hid_dbg(pidff->hid, "device error during effect creation\n");
+		return -EREMOTEIO;
+	}
+
+	return -EIO;
+}
+
 /*
  * Send a request for effect upload to the device
+ * Returns status from pidff_request_block_load()
  *
- * Reset and enable actuators if no effects were present on the device
- *
- * Returns 0 if device reported success, -ENOSPC if the device reported memory
- * is full. Upon unknown response the function will retry for
- * PIDFF_BLOCK_LOAD_RETRIES times. If still unsuccessful -EIO is returned.
+ * Upon unknown response the function will retry for PIDFF_BLOCK_LOAD_RETRIES
+ * times. If still unsuccessful -EIO is returned.
  */
 static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 {
-	struct pidff_usage *bl = pidff->block_load;
-	s32 status = 0;
-
 	pidff_set(&pidff->create_new_effect_type, efnum);
 	pidff_hw_set(pidff, PID_CREATE_NEW_EFFECT, false);
 	hid_dbg(pidff->hid, "create_new_effect sent, type: %d\n", efnum);
 
-	pidff_set(&bl[PID_EFFECT_BLOCK_INDEX], 0);
+	pidff_set(&pidff->block_load[PID_EFFECT_BLOCK_INDEX], 0);
 	pidff_set(&pidff->block_load_status, 0);
 	hid_hw_wait(pidff->hid);
 
 	for (int i = 0; i < PIDFF_BLOCK_LOAD_RETRIES; i++) {
-		hid_dbg(pidff->hid, "pid_block_load requested %d/%u\n", i + 1,
+		hid_dbg(pidff->hid, "pid_block_load request: %d/%u\n", i + 1,
 			PIDFF_BLOCK_LOAD_RETRIES);
 
-		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
-		status = pidff_get(&pidff->block_load_status);
+		s32 status = pidff_request_block_load(pidff);
 
-		if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
-			hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
-				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
-			return 0;
-		}
-
-		if (status == pidff->status_id[PID_BLOCK_LOAD_FULL]) {
-			hid_dbg(pidff->hid, "not enough memory, free: %d bytes\n",
-				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
-			return -ENOSPC;
-		}
-
-		if (status == pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
-			hid_dbg(pidff->hid, "device error during effect creation\n");
-			return -EREMOTEIO;
-		}
+		if (status != -EIO)
+			return status;
 	}
 
 	hid_err(pidff->hid, "pid_block_load failed %u times\n", PIDFF_BLOCK_LOAD_RETRIES);
-- 
2.56.1

