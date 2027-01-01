Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817369;
	b=PNSlF+Vc0ckEoR4Y2f3PQqufwYgLY657s0VgBCQ22owJ/j75487O1lEhHKscooH5vV17
	 at6vZOMIT7Wf7UfNkysZYv1m3P6T+qegwwv502RP5DcAG0zPmRj0sg11Z4SbWNgr27Qbm
	 vEa2nUD9PHcuire8CGi33d5M3je/ejZKPVbWUV1MLtVitcXVN47Mz2tfS561POj2uzLXB
	 ys2xGp+qF7x1hHNdQynlQpu7D6UgVVyUlNCRYuzsJL9rICvvAuxz4vLD+ebb3o9SlMHB/
	 +7t8fCxFnEWQpWd3HbmksHDTJgt7RE0DhSDJa+Abh9mBVG5VUMbRtUigXUtL1h+YUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817369;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=N5797Y/Fl2B0uUajbhOicw4ESb5qqY9mI2znQEos38c=;
	b=tRrjBb3otMviaYoRD1Zg9ijQpGD90ITZa8dc6sw2+e9vKj9vpC5dXyvBey+voWuO1iX3
	 rQTp51A1uSoQnpYFcOkekuQ9Y/XPb5RkGsJ0couyCTxXbwPRiUrv5qZynAo0HdHcG/Dhk
	 2idy6PtJ70gqwUD/yII5LH7+o7GURpmrc0P6pIxxSmBvoxzNs7U9ZC2Dpycbr7Ok4GxOX
	 bWgE1ZnklDiZEOAD4cfFISTV+JQk6M5IXju3ShXvbHdBR0Z1ydaCESp1scetzcTHJpygt
	 s4QiUCvxasRxJVXLrVOFwLXHivyDvLye//tTh2T76gsUHE3Y5c+cXtLujMm6KTsnRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=PTyebxYh;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E8F606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 15:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=PTyebxYh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=N5
	797Y/Fl2B0uUajbhOicw4ESb5qqY9mI2znQEos38c=; b=PTyebxYhs55olgpGHI
	flAORJ1S4lOSiYr0Y+iW5CbM2X3FkMBl4ESo483OWt69JXCGnT3R61ZOcxmflAne
	J3/rQbOAFXE7OgOP65OEoQo6optAHDQfjKqr2n0HpeyXaTx7X8aAI8dFgP4DfGo7
	/9IQM9l0sZbPuJmQTYdDaYk4w=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnb6tCxjdrkukxDA--.64745S2;
	Fri, 01 Jan 2027 23:29:08 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Subject: [PATCH] HID: wacom: guard shift width in wacom_s32tou()
Date: Fri,  1 Jan 2027 23:29:06 +0800
Message-Id: <20270101152906.3502320-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnb6tCxjdrkukxDA--.64745S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF1DAryrJw45WF43Wry8Xwb_yoW5Gw4xp3
	95KrWYkrW8JFW29FWjkw48XFWFyrW7Grs7ZF9agwnYv3Z0v3Z5XF1SkFyYq3yFya1IgFy0
	y3y0qFn5KF4DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UJwIgUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwRr8ms3xkQNCwAA3u

When converting a signed report field value to an unsigned n-bit integer,
wacom_s32tou() should accept the full report_size range allowed by the
HID parser (0..256) without truncating the bit width or evaluating
out-of-range shifts.

Currently, wacom_s32tou() takes the bit width n as __u8 and evaluates
1 << (n - 1) and ~0U << n for widths other than 8, 16, and 32. Because
hid_parser_global() permits field->report_size in 0..256, a malformed
HID report descriptor triggers shift-exponent undefined behavior
(flagged by CONFIG_UBSAN_SHIFT) in wacom_wac_pen_event():
WACOM_HID_WD_TOOLTYPE invokes wacom_s32tou() unconditionally and hits
1 << -1 when report_size is 0, while report_size in 33..255 or 256
(which truncates __u8 n to 0) triggers out-of-range shifts for
WACOM_HID_WD_TOOLTYPE and for non-zero HID_DG_TOOLSERIALNUMBER or
WACOM_HID_WD_SERIALHI values.

Widen n to unsigned int and return early for !value || !n and n >= 32,
following s32ton() in drivers/hid/hid-core.c and matching the 32-bit
clamping in hid_field_extract() and snto32(). Also use an unsigned 1U
shift literal alongside ~0U.

Discovered by an LLM-driven Linux kernel bug discovery tool developed
for academic research. Verified on a mainline kernel
(7.4.0-02202-g4282ca8931bb) in QEMU with CONFIG_UBSAN_SHIFT=y,
CONFIG_UHID=y, and CONFIG_HID_WACOM=y using crafted UHID Wacom pen
descriptors: unpatched triggers UBSAN shift-out-of-bounds, which this
patch eliminates.

Fixes: ff479731c385 ("HID: wacom: generic: Treat serial number and related fields as unsigned")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 drivers/hid/wacom.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/wacom.h b/drivers/hid/wacom.h
index d2398b1cdbb2..cbdcf8dddeb8 100644
--- a/drivers/hid/wacom.h
+++ b/drivers/hid/wacom.h
@@ -208,14 +208,18 @@ static inline void wacom_schedule_work(struct wacom_wac *wacom_wac,
  * the normally-helpful work of 'hid_snto32' for fields that use signed
  * ranges for questionable reasons.
  */
-static inline __u32 wacom_s32tou(s32 value, __u8 n)
+static inline __u32 wacom_s32tou(s32 value, unsigned int n)
 {
+	if (!value || !n)
+		return 0;
+	if (n >= 32)
+		return (__u32)value;
+
 	switch (n) {
 	case 8:  return ((__u8)value);
 	case 16: return ((__u16)value);
-	case 32: return ((__u32)value);
 	}
-	return value & (1 << (n - 1)) ? value & (~(~0U << n)) : value;
+	return value & (1U << (n - 1)) ? value & (~(~0U << n)) : value;
 }
 
 static inline u32 wacom_rescale(u32 value, u32 in_max, u32 out_max)
-- 
2.43.0

