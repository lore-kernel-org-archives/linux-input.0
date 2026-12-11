Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958014;
	b=skQ/qOu+K0KWRhdhvAmWWqOikmfcVi8steLrcb9lcu+LiD9LVHI7gW+1fli0xMRZJEjQ
	 e6xxJTI341D5Z7VI9ojpIQrD5dypRpw3Sr591YNASWhfzYMid4/kAkBnguSNv+sjkp/KL
	 o1Xd3h+C/19QTexyrPXbvj8/d0pQopS5knwssKprK3EHyaegZZ4H39Yo2fum4EK0o637d
	 MJs5FoIkvm25hvzRGXYfR4qDWuMCQO/jlWuI47rHzjNqxyfAmOUvnAkP3WSF5Q+1wJiUW
	 xMPguHVeo219wsNf8RdVGXIXqqf7AFEWWOT0i3Ql/z7nioxyMu+2bOh900sewwefPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xW3TxE6Wzr5Y/HktGQkm+OJVpX3AeVZEYfidk4Nj0Lk=;
	b=cHsjzL5zIEuM4Bmfw4UbQKN72gIy0oJmtR9W9tAmMg4Qgc0ek+TTnXl8NVFrxvU97I4S
	 rsFksTg+F9x6jSXqIeGscM7Z0Z/DGN0+cu8AfUkHp7a06mKO+NeMQNJLilFCMF9ntugoH
	 CdnugmyNvireLLOZFyUUNQSGT3dX28Z9OKH89/6lnxZP2K00HpM7dBC1zyRyqLkyTi9Ng
	 nzrJUH0LTRWVe7n1JbaMh2TKAkIRjL1JKZdz3X6vGPHCqEMtH6rv7QaGROYt9wuykhRe5
	 d7xejhRfBbD6xB0ykHbBiEWdrQXn4Ueaneu1QjohT2DQLrpFQBEo1g7MM73DkXwMpuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJ97JdhR;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB9460A381B
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB9460A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJ97JdhR
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4261566b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958013; x=1797562813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xW3TxE6Wzr5Y/HktGQkm+OJVpX3AeVZEYfidk4Nj0Lk=;
        b=jJ97JdhRC9J7fGlWfwBKZ52dVAy0ZKACtbCpT9yipCnQc9ovUWrql+cGlffvXcxSwK
         UMzmm3ew+TkounKl1txZMJWGEM/nWfq80qoqCIabIjFR1yY5UNgFb61aPioTYA5aRmLR
         CJTd6HCXGvB0YkFf85D3RQtzdxdEz2iZdpXh8GfrufO9aCm+M9M1oPSy98jKxBluJPr6
         Rz8z8T2RLk8UFWrP2LZyqUekY/h5Ab4KKFFvg0TJ3p5xhXIuiidAXwpio4EtdS93x6mr
         8Y3/noOIOF+ru8V2gYGsYu/pvNiqNtr3DvKLjq1/V/65zkCLBPKqGLTWnSw0CNK0qInS
         GWqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958013; x=1797562813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xW3TxE6Wzr5Y/HktGQkm+OJVpX3AeVZEYfidk4Nj0Lk=;
        b=yjVIx0zvmsYuZf6ak+n4dPm+yBJTojqvp+FG/FrCiHiRdJukVd98XAfas+gXn/lxLz
         ACXys14QYt2D67bhturFRZV3gJ1Et8jvjdayoVHKVrnr0sm4kXu9vGg8p4EpidykM3pn
         5o4iwfiYEcyOOeLvFP+lbGntGUnc+F4U8Hn5WZF9uTKyW6QXBzmy8q5HzS5UdHqA3fJm
         GedVWlF/Thh5u1GWwy4PzsfmqcJ+n1o4560J7vPrx1EzZbNw62BvSHcPxuJ/nhmewkS6
         C/rKieeNrQPL2gqHcaSeAbIjWM1Rwst8dM0wStN+Agsu5YwlEDZpCk675pb/Xj5iUHmX
         5KWg==
X-Forwarded-Encrypted: i=1; AL+hErG7RUzCsd6X9aUesZxZgGL60zjOkD3iteqD4QrKbcftkpeE62vPvh2yWpU8cAFcAaCEK3ZunrOhU/zCPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFblVuV8HnNFIko5BCxScFXVZ3I9P+FpwuR2Ozmq4F3BoaAhkEY
	f9TU9/hTWD6IREYn4mIQ5un567lBi72XhfahknOoPT+LV5HjLloNijVy
X-Gm-Gg: AZFdTZfsmymyDNuMc4cL/qcMwlVOTk3dCbb5QXzXCURj7D06BJ1/GrcJjxpIuSYNAfC
	Yz9XoXDEM95+qWKPWM+1Gg4Qc2Xm2LLXgvjZPdEr/LnxIjGFUcuOA0Oqn+Hu2WKc1/alQkPXQR0
	+smLskMzfljPiITptwNTuSJeFB1dh2cV0tqomk/v8tcaS2o1HuTK49Twf9qha4ymvHJy+dZzC9a
	AR0AAQpFTIM+lbIGZoQouNWlTw9yVthAwtRYYQQ4pf/U0/HN79CjvIKsqQJjf+WL6KM8/AKSHTm
	72qZkHbROcTo9MOeiuht8ljZelhn0UN2UFFK2GfBbaeSnJSRcK9SBWn8cfhTj4FVriju1aEi3jp
	GX8QSH+BAoxVyzOyaByKCB0dARUV91+8EAZIS37MhddbMDCEYSP6NXS9Qiit1eR6STNcNjgN+Sv
	CwGfzLylbNWSe9bUqbrV6+obdb86bScmbyZlgfWFTdlH46wc6CvzFy7C5rVSkvm/SrE6hqsIFjv
	Ofoz18aDtc7pJWfY94xQtgFpzgx3fA/0Ki+qc0PP/lLJbKOLTAdUOvDVl/KTok29/qhZtVU6vmA
	Nzs3B6ABSZ3s9v5s9Ie1jivksxwK9c75FUUkTD+kkeWk+9Agze1q/0PfW8lEXLYlkVsjyGV0Q+r
	JRIluhY9KSBQQRDjD+6LxPoqeCrjt
X-Received: by 2002:a17:907:7852:b0:c55:9192:ebc9 with SMTP id a640c23a62f3a-c55d1075981mr68876866b.3.1796958012834;
        Thu, 10 Dec 2026 19:00:12 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:12 -0800 (PST)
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
Subject: [PATCH 41/44] HID: pidff: Add FIX_BLOCK_LOAD_ID quirk
Date: Fri, 11 Dec 2026 03:59:14 +0100
Message-ID: <20261211025917.2662277-42-tomasz.pakula.oficjalny@gmail.com>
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

From: William Valzelli <info@w-valzelli.dev>

Some devices answer the GET_REPORT for the PID Block Load feature
report with 0x00 in the report ID byte instead of the real report ID.
The rest of the reply is valid, but hid-core looks the report up by its
first byte, finds nothing and drops it. The block load status is never
updated, so every effect upload fails after 60 retries with -EIO and no
force feedback works at all.

Add HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID. With it, the Block Load
report is fetched with hid_hw_raw_request(), the report ID byte is
restored and the buffer is passed to hid_report_raw_event() for normal
parsing. Without the quirk the request path is unchanged.

Seen on a VNM Elite wheelbase, where usbmon shows the Block Load reply
as 00 02 01 70 02 (report ID 0x11 expected).

Signed-off-by: William Valzelli <info@w-valzelli.dev>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 44 +++++++++++++++++++++++++++++++++-
 drivers/hid/usbhid/hid-pidff.h |  3 +++
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 491dba00e162..e994563ea26b 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -946,6 +946,48 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
 		 pidff_get_safe(psm, 0));
 }
 
+/*
+ * Fetch the Block Load report from the device
+ *
+ * With HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_REPORT the report is read raw and
+ * its report ID byte restored before it is handed to hid-core for parsing
+ */
+static void pidff_fetch_block_load(struct pidff_device *pidff)
+{
+	struct hid_report *report = pidff->reports[PID_BLOCK_LOAD];
+
+	if (!PIDFF_QUIRK(FIX_BLOCK_LOAD_ID)) {
+		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+		return;
+	}
+
+	struct hid_device *hid = pidff->hid;
+	u32 len = hid_report_len(report);
+	u8 *buf = hid_alloc_report_buf(report, GFP_KERNEL);
+
+	if (!buf)
+		return;
+
+	int ret = hid_hw_raw_request(hid, report->id, buf, len,
+				     HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
+
+	if (ret <= 0) {
+		hid_dbg(hid, "raw block load request failed: %d\n", ret);
+		goto pidff_fetch_bl_finish;
+	}
+
+	if (buf[0] != report->id)
+		hid_dbg(hid, "block load report id: %u, fixing to %u\n", buf[0],
+			report->id);
+
+	buf[0] = report->id;
+	hid_report_raw_event(hid, HID_FEATURE_REPORT, buf, len,
+			     min_t(u32, ret, len), 0);
+
+pidff_fetch_bl_finish:
+	kfree(buf);
+}
+
 /*
  * Request BLOCK_LOAD and return status.
 
@@ -959,7 +1001,7 @@ static int pidff_request_block_load(struct pidff_device *pidff)
 	struct pidff_usage *bl = pidff->block_load;
 	s32 status;
 
-	pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+	pidff_fetch_block_load(pidff);
 	status = pidff_get(&pidff->block_load_status);
 
 	if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
diff --git a/drivers/hid/usbhid/hid-pidff.h b/drivers/hid/usbhid/hid-pidff.h
index 6da708c70b25..78afeb9a3e51 100644
--- a/drivers/hid/usbhid/hid-pidff.h
+++ b/drivers/hid/usbhid/hid-pidff.h
@@ -27,6 +27,9 @@
 /* Allow devices with missing deadband in the set condition usage */
 #define HID_PIDFF_QUIRK_MISSING_DEADBAND	BIT(7)
 
+/* Fix returned Block Load report ID */
+#define HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID	BIT(8)
+
 #ifdef CONFIG_HID_PID
 int hid_pidff_init(struct hid_device *hid);
 int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks);
-- 
2.56.1

