Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299678;
	b=Yz7glmOX6u+p3aIoUiV7EzAfF3JCzbIHHFJM2tpFXIKLPWpCekM3UYNj9dN8s6kCZ/+Z
	 KgtQvwTkwOJwjO/ZHzuKRpP/CV07xQJALx2cvMFMFgUlkLijYcBO3do7bJxYXyijhveYR
	 Nus72tjoNM+8jRjdufMGt9SQ+kpkpKRVZ0r51Bu7NZHHk6y5hnfX3my/VT/2NxCX7cCfF
	 5GhjuiWDgjoIyxbqUwu3lDcKtjifHsUaBEtDWhxavCWBysN+8uxkT4iB/Orya1YTJyDck
	 hKIReROAUeU6brP7BqoIfCWT4ogyfWm/6NZTXuYjNwNvNARfo6FiuN49PHPHy0Z2n2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Mos+k1p4YMgGKiX+6EV7g0tbiHHpfCnx1Uq8eOpizCA=;
	b=kmAKH8O7W3Ph4GNU1y68tnVeW+z0yPHgTO/bbKz5PUdRSVzR8EjkWHyt1LdKxxTgURNJ
	 D/1QV7GEwEs26Rk9IGyeLLd/VQ3xcwY6DEGAn3mB+zkYOIXiZRalJcVeoZfnMGdWKw3zj
	 1/CujqLbpLUTXkk1WLk0MnwY9Cq/lyz1inupypZT2lr4Hbg9ohp+6D4I01Iis0Oc285w5
	 7Fi8u7abW5U1yNWx0YZayLJSDhiHcS6SAZ9YUPMnjWsGJiAVxcFZ+7ex0h7RVjLpp9v+P
	 DPsP4WFTpz7ou23qFN281y+R4ehJSLS3EQ8/SBT+r99AGAxCczI2yk59b31y33/2Ifw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vF/7Qu65";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814D2606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vF/7Qu65
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38acbc73b74so4081247eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798299676; x=1798904476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mos+k1p4YMgGKiX+6EV7g0tbiHHpfCnx1Uq8eOpizCA=;
        b=vF/7Qu65jk6N/lNArRiEONQQHeyECRfzpMscliYy69TfRYIB1jXeXDTJsSHxQtDkDQ
         LAJngU0vaZZ2UiAs7BAL5mJxsqIdS6pzufftkhq8QP2UCjmk/9PmxgBl8ZnK4DFqNNZy
         H52XFmAlHwuALfFJdnh8iPJCPbXmyRfVP5Vm8N+wUey1suuIEUTMq0f2D8LhjNk89KFT
         ir5Or61VfZsl7Md11jRnRFhdz+1P06UkyaXmAYYNuOqVLHjgr6lYZKzDpLJZWhqSq5W2
         XYgpPY6vKGQ9aoQhxdelJslfEBx8+JIZhBn8ZTAicGp6M5CCr3lsLtBH+UUWwrm2rDPK
         erbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798299676; x=1798904476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mos+k1p4YMgGKiX+6EV7g0tbiHHpfCnx1Uq8eOpizCA=;
        b=w/2qsRvCJ5OKR4CiFQpeCjwjPyP+NCbH4ZCP0A9o0j5MA2aeK6E5AYzKLief89NemP
         hRX2XxfSprfZg2X4Yj8mEVXzY7IIG/b1w06ri0sHjPsIx0Gk0jZaeak60A5Kwpq/6VfS
         Q2yP3A6fyx0wulNEAHf/p4exabTw5pcntAiCO/X+gFTKXR/1HTvQrH4hXmAIn0YCIpO+
         qFoUqVl5t3lOO3btC9msk4Mg80Nidn6AlkKLLq0cXkt/UyaH50Aa2tz+wqnzDoalE+HM
         pqTsiowaxfU31Agvq1LfdVibV9XCB04sizCjumCpNd4FcICHrFDa7XYMQGzJiJFD4/ZC
         R8OQ==
X-Gm-Message-State: AB4q+uFf5D7x30jNqaPrnLV4KYNNfXpwPxzQkKMzw858R2DwCKHW4bE+
	zWScRa1h0WnDrkSBTcJzu4mDbkLWouzXD5GpG2wpS5J8wcUa7suqDqXN
X-Gm-Gg: AZFdTZfSBuq/j9AwArBFJHCXd814qubDyh71I117z+4ZnchnNoUHZjku9EMfLojkyb/
	eoagfras/YBi57Cbi7oGm5PRPiSslVjhwVUCrRW6I3TrVtfHC1X1I1drgZCQCt533NZ77+SdIDj
	K1oGOljR8yA8/v3YjnhTLHrEcCk47xgatN4Pa/iBEm++q30/hQPI/2Yyv/kuajruDMXA2rTJj4f
	qBadxnfqToV6psJB1ymHhY1A1TpD5st5nySdZbTAtltlHfbKFnDfIgO0vvcnVKGGURiNISEMqi7
	I0R4XwduKcL7EZZC4mL1C1OlbAZdX1CDaglAYVflmP+mLBKve6wOWdep7t2VXs7pL6QHhifBVqE
	w+H4gHo6Z4bPG0V4x5GvbX7h8oV4LKZpCeH5TfpljHVsJhoXG1+qIYLkx4rOxxFBKOyMW5pxf8Z
	DbiqICm/kzUWhDPZy9l1ALoBXU9h64o3YDkOz7h6o7WzrBYrJdH/3iRfp35xBMzZ+S75hf234r7
	s3limCb/niU1+5mE2rJLMxWs42pBV9FspuAeF9dsBlxCdw18zkZzBIQ46sg8IxUyL16WVFvH3B/
	P90X/KV4YqRMXUMLcApuPSAORtD2Ttxw0p0zzD54QTsOJg==
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr23324678eec.6.1798299676286;
        Sat, 26 Dec 2026 07:41:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm18711548eec.13.2026.12.26.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:41:15 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: alps: validate report sizes in raw_event handlers
Date: Sat, 26 Dec 2026 22:41:10 +0700
Message-Id: <20261226154110.1168615-1-congnt264@gmail.com>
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

t4_raw_event() and u1_raw_event() ignore the size parameter and read
fixed offsets from data[], causing out-of-bounds reads on short HID
reports:

- t4_raw_event() casts data to struct t4_input_report and reads
  contact[0..max_fingers-1] and button without checking
  size < sizeof(*p_report).
- u1_raw_event() indexes data[0] without checking size < 1, reads up
  to data[max_fingers * 5 + 2] for U1_ABSOLUTE_REPORT_ID /
  U1_ABSOLUTE_REPORT_ID_SECD without checking
  size < hdata->max_fingers * 5 + 3, and reads data[1..5] for
  U1_SP_ABSOLUTE_REPORT_ID without checking size < 6.

Validate size before accessing data[] in both handlers.

Verified in QEMU via /dev/uhid (ALPS U1 044E:1215): before the patch, a
1-byte U1_ABSOLUTE_REPORT_ID report read past size and emitted 31 bogus
input events; after the patch, the 1-byte report emits 0 events while a
valid 28-byte report still works normally.

Fixes: 2562756dde55 ("HID: add Alps I2C HID Touchpad-Stick support")
Fixes: 73196ebe134d ("HID: alps: add support for Alps T4 Touchpad device")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-alps.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-alps.c b/drivers/hid/hid-alps.c
index 19e40d402aa8..48cdc149d7f3 100644
--- a/drivers/hid/hid-alps.c
+++ b/drivers/hid/hid-alps.c
@@ -322,7 +322,7 @@ static int t4_raw_event(struct alps_dev *hdata, u8 *data, int size)
 	int i;
 	struct t4_input_report *p_report = (struct t4_input_report *)data;
 
-	if (!data)
+	if (!data || size < sizeof(*p_report))
 		return 0;
 	for (i = 0; i < hdata->max_fingers; i++) {
 		x = p_report->contact[i].x_hi << 8 | p_report->contact[i].x_lo;
@@ -361,7 +361,7 @@ static int u1_raw_event(struct alps_dev *hdata, u8 *data, int size)
 	int i;
 	short sp_x, sp_y;
 
-	if (!data)
+	if (!data || size < 1)
 		return 0;
 	switch (data[0]) {
 	case U1_MOUSE_REPORT_ID:
@@ -370,6 +370,8 @@ static int u1_raw_event(struct alps_dev *hdata, u8 *data, int size)
 		break;
 	case U1_ABSOLUTE_REPORT_ID:
 	case U1_ABSOLUTE_REPORT_ID_SECD:
+		if (size < hdata->max_fingers * 5 + 3)
+			return 0;
 		for (i = 0; i < hdata->max_fingers; i++) {
 			u8 *contact = &data[i * 5];
 
@@ -407,7 +409,7 @@ static int u1_raw_event(struct alps_dev *hdata, u8 *data, int size)
 		return 1;
 
 	case U1_SP_ABSOLUTE_REPORT_ID:
-		if (!hdata->input2)
+		if (!hdata->input2 || size < 6)
 			return 0;
 		sp_x = get_unaligned_le16(data+2);
 		sp_y = get_unaligned_le16(data+4);
-- 
2.25.1

