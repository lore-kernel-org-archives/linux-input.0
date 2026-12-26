Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301559;
	b=IaD0eUU7yK5KgUaaDyWhFYWOkS96nKWsp8ssJz3eqwHOEtOVPT9MMo/ZHm2wvQzj2TrL
	 321J/9ulyKTHYaMLwFE1iZHevaNHh29Z84LVhXggCKvVsNe7wfI3ZEjuKVCu4XGJeemF5
	 HyaA0j7qcbUtmCF4OqmBj/WWx/Kq7KEhddTyJDPloGtQcawQykfWySSOhikQmqAI4M5Nh
	 O0eXK0pTDXMG5GFWGNI+UfN+nsPtmX3LvrNOhVqSkiJeEHottowERgNMApzkTmuWzVbt7
	 /vpcl+mvZ16WRh5Jf3ywBUeMiu2IQeNiDHpZBymfjTGFYgMd45nbAf3xT648Ra4y27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rajWtJVqZ3kK3EG+GpUPemfQOD7VglaL87RYtXeq+a8=;
	b=KNXTBRDfm8cbQ/PXQFH+h5/O1VI5LX7HzDkdniedPhSMLZQ1ybvvJYvGJwJSk2dXmMeA
	 JQx5hY8IIxCqEwUvfrLX991LQ7wlncNkWx5wTtjwHG/VW4iGwb+LXqK2qAU1nTdKX8dYc
	 4hA/6+9kQwUXoKsg2hG/p6MTtNNbWB/+nqncdup3GQgoljUx4YVrZBQW87Ip43K1QWvSQ
	 JmHzKHHpyq2HlQCpA1NvBsNI0YONQc+jGE6tEVVjvfGBV99cCW4wi5tyf4IN6QSRoN4EZ
	 5JznuIANBL7gQOg5VFpujjHNnFofaQU3MRFLlbPMpFCjlFcn4sv7+LXPrymefmpHI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds0ehJIL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46D1606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 16:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds0ehJIL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso3051840eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 08:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301558; x=1798906358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rajWtJVqZ3kK3EG+GpUPemfQOD7VglaL87RYtXeq+a8=;
        b=Ds0ehJILbNuwP+Ha4kvSQ2IN9EK9vONdg5MFbw+71k5kIVItrw5lsgeVC0XGQNDDMO
         5MfkTIdbM39m/hsWlttQe37WhYS4l14xeZMWzTVHAO4+xe1vkK596bpxNUYfBNG6DoXC
         6cCC5UWN89mZK/v6EpqceWltVk8k8UFC+WzcZqNoj13dqq2kCblKwZM5wMpIF88fs6WO
         wxd65n/xF83MBBsUwF7FqnLu/+ccxO0KBTNbXRRyYAJHD64z/v8MTFavet4t8W88ev4E
         w1FrevZvMp+Yw+1Jgt3KI97YN2NT7kD1rjgfSd/7Os5V3u7sjTCVxoQZWGLSNWKuoY6Q
         e6WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301558; x=1798906358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rajWtJVqZ3kK3EG+GpUPemfQOD7VglaL87RYtXeq+a8=;
        b=lleQ3CaM5TVyMH1xGD+jGIOjO6Jvvyult1MF3BSQOKBr1DUHwhTtTD9wZHi4rdWswY
         Yw7itSbPYKltJlk1CrbYHYfqeI8DZAGS+tXNIgA6a15Ehss4AB9ie2uxLVZdZsVCrYs6
         WFW4T9xxqxJC0UrFACc1qP0zkT9OKdVaG4K9KeLWy5nKFBV/hFpsLMbEYihu6/HSuyZD
         l5zQtUABWFGPh/vxEUNPct/N/GsLV8V60sCorkkKXu2Qveete1w676IDt48YZHNqWIwd
         8V0jx7Z4H3SiJ3nWKJsdZAt+eLKPugF18lTXxTGbvNkx49J7D3OIy9LAwLazCEmoFAfU
         tiOQ==
X-Gm-Message-State: AB4q+uHfdZm8XU54FklhHeLMX3RvU23adOstfNMFab5iBko7VVr3vd3W
	x8bwTyVmek8B/rcOMwtH4gFyGdCZweOcDP49GEI3l6Tus+y7XeBfzbhK
X-Gm-Gg: AZFdTZcrfEIkt6+m+p9CeY8KCwdZNAqLnzyrhFLi62OCC5wnWh1UitrL1rdq4H3YVDK
	E2ugkiTXgUfkw2XRbFfSoUkAyCb6KFFh41gYVMFm5Rk8Y8ziODcAFiFADgVQIp12/3c0Zjr/TB0
	4MjYUZ1B++xDB011TddATW1+yWSeKsoeU57O09PN3qu2sCie/isNoAQ/0g4DPAbcSHFcSQAnGHr
	3pML4CUtjrH8gPX+iOOGRVz1K+IsLR1uSfCCCh9S3YkTL4kvg7hZXTqlWE03V3XpUrGd7vZvjml
	xZy5auUIdg4tPGVG/SjpjkqmkVp1YsLS9g1dha+RDNLv6lsB7haeEtGXA5IqL616Ypj3hBRUkaV
	YcdhARtQFrP2CPsqccu4NalJ1WEQltYrINq7v+8kdZnU9UMToMfMkBPUEVhJ7vm8xnQQZYI4yYP
	IcAGxmq52+I+1s9bXPgjW+TxlXYMsag2CPXX+0wys9r3oBVq3Ml+iS4ocFgWgdz0GtF8aHhTZRt
	JBdI0i7Af0JqOFX1CRhvGTKWFy0wF/jSkyQ6+h1mc7G6k0+fQe2JHYVEQe118NPIcPwS7ikd24p
	CRtDT3SemsFYol1Fun2J2wtrntt+vjaOCrAbWwQXw7+J5w==
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr22918887eec.3.1798301557530;
        Sat, 26 Dec 2026 08:12:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm87143755eec.24.2026.12.26.08.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:12:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: alps: validate report sizes in raw_event handlers
Date: Sat, 26 Dec 2026 23:12:31 +0700
Message-Id: <20261226161231.1243353-1-congnt264@gmail.com>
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
  size < offsetofend(struct t4_input_report, button).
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
Changes in v2:
- In t4_raw_event(), check offsetofend(struct t4_input_report, button)
  (28 bytes) instead of sizeof(*p_report) (52 bytes due to struct
  padding) so valid 51-byte T4 wire reports are not rejected.

 drivers/hid/hid-alps.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-alps.c b/drivers/hid/hid-alps.c
index 19e40d402aa8..e9945dfac9cc 100644
--- a/drivers/hid/hid-alps.c
+++ b/drivers/hid/hid-alps.c
@@ -322,7 +322,7 @@ static int t4_raw_event(struct alps_dev *hdata, u8 *data, int size)
 	int i;
 	struct t4_input_report *p_report = (struct t4_input_report *)data;
 
-	if (!data)
+	if (!data || size < (int)offsetofend(struct t4_input_report, button))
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

