Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326392;
	b=DfKfB5/3RsZd0tViffGg2t1X8w5sgxaYE7R9gavzaKRyo+SfEhMLwK/4YVVgpOc4MroK
	 N2kiaYiGytreGAr6FZOuBV+0KDvw/snlfT10/IX4NOl7JEU/jiJveIVogk7A7o5XZm9Yt
	 rMHUVlfcIPo9XzY2GDFl3GWTY9St9LAcP76iOlC1Ke577O4FDFIBiz7fgjcvYX307GJav
	 11N0SY1pKFsm+SlytAua4fwhP+Pwiq+6RyhpBbr/zybqIYtyRchd2ZRE35x4cno6fpSBb
	 dtxw1KI6EdBCEWpiQfrrnoOU45JHmyayWgs+V3X4lOHKBdtplcHVnLc0PIFfLKgbkLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
	b=eDo55tlCHzQAqS4Sc6ixHwAUVshB4Fjiv0KSeqQ40B5OzrsxLJRM8inc+QvRQ2QFONms
	 4EHts33+nUvtAkvLBBiHyaKOPzga53U3h3jJhmlZacd23CxI48OvXVKmUyklWcdbFckO5
	 lISMQmBBTdfwseoXDkQWHIxdWosXZ/g0ym3tUe9y0BTq6pEbWLI1M/SWmEwDJhuoK2bsF
	 x5ozzCYrHViK4cSFM3x9DdDy4A1XsnlVvtENsWy7fE7G9yjHYs9a7Ljck4N4R14JyjCoj
	 K4BbvTavX0m1Q4r2Fofopp13V7XMw9vZGu7KHVXnxx7kqN1DKPE2CKLGe84O5EZfY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgIPl5fh;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9095D606A32D
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9095D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgIPl5fh
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so6712965eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326392; x=1798931192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
        b=JgIPl5fhIgEPqV33eduvbZGeDY0EJiJ7v1nBUoHO5K96d4D7vTmGHjTbBYgsQaflZB
         EpP8qLaFCN0LKVCcfkCz6TnqXFWKokHDNVHOeVcDfqlA46wVAXxUek5DQZz2WVwvYF+S
         s9bTuRkFa7s7b+BD5apGEXv8b0bpBphsjQ0EIbVk0u1e9jHug3yYZk0l1Gq/5uFvdSYS
         yEZTjxmzxWb8LHNKYnXBi8NTlPz4jZ2/F1FJU0V3cbfowKBlppHnUskr/1l91hBGzwLq
         mY4FLxKgNoeq7rUVUmluMEY8NFDTDore5RXPJB8psqpdz5WHAmY6qG3G6WFXaz0/z21V
         JtCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326392; x=1798931192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
        b=Fu/PPVNc9regxO6BIHsAKybFbC9CdBl0yUsIsMd7PXzs7ZLJAHeIeYbQqvhz6fGD38
         Jw16rUIYDEcVRzhpDYExckCRo6ez9G8JNVPoVvl/4jvlXTYSzzHsA1ah2GVkvbbH0SXF
         sIkI6KQwR5tcY7ZhY2Mp4cZffx8L7a+2loP62e76Iw6KgU3LXrVJ31V6RP5x1kpdScHY
         /094cK7rtGmhrI7gT7m7DeazBHSCWYBjhtq7BeLqsORH8A9itKi1/PgJLkbsHXF5FMfZ
         47shY383k9r7zD8JA8bH1DOc5V5NmoGmHQHIGr3h3RwnyEUSnQeayeZkA2KjMNoMB2in
         OG9g==
X-Gm-Message-State: AB4q+uFFHm3AkN53l4WvUldaLfmC7llBjR0k+g2GGaHKwShaizZkEtoL
	5hBcWzF+6ZpxjVRFqkz2IAtFrSYu37a7SSLFSyZRGF2i4yl74d2hWq+2//NGbg==
X-Gm-Gg: AZFdTZfrvqeB7IvYJhNdELAKAo+nquRBCnnYmfXniibNqR+BpOLmF6Z+66m9JwHBTzd
	GkAF9Ko4Y0qKTV/gzn1QMFe5lgwIrCwy0PxZshf6+oDLU5efXnyRJVaM+N9KVd6OlMtaTvfbBgY
	Qu4mb8gXd1i/45dEAyy+hz/tj+kPyj2wfYfplcFrCSeynfkY+gbeJ/Q2XyQGRIvy1gliE8x4i/3
	4qY2hEX09HtWTQ/arNKRIdUDdg+k3+GY6pT6moCiXagkmNYYkSrie5ihU0SXQRH1RW2rpZypO4o
	ij/k4tVcU1vEA+uCK537dhPVRjFCSLDctNbfPjtJpE4ZBX4ubT+1pj02j3Fr6Q+D9ozS3QThlfH
	jkQPAxDWbTP0D/tJO4CqzJ4KLUkC4DiFLKKvLONW597LmOTaHrMRVO8RS4WPrigHqTJ6lAXIlGQ
	+UcWLP9z62AwSMzP3jkfaMUpiOHBBQ83w1pzf05DeVXTdsDd9AvCj53WxeGoUipOez4KQcXpZhH
	jXkmEoKnqt1hfFOXHWd6zSVwugakgDbCMbHpN56ln/hZ9GZCw1/WXfeSBdMOMcBjbLpvqnx0b2y
	4DTGkAuqDkfTFqx/UE8iqDAvQWDZsc2nN0AXWKR21q4Ql9iPCe7emLFhBbWhkv9+3pwGerVRp9B
	xpmPGd5q57DNNMBirRlMOLs6lTPjtIjP780IMYlE=
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38b181e9f53mr22689220eec.1.1798326391305;
        Sat, 26 Dec 2026 15:06:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
Date: Sat, 26 Dec 2026 15:06:20 -0800
Message-ID: <20261226230621.1562985-4-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_of_probe() multiplies syna,doze-holdoff-ms by 100 instead of
dividing by 100 even though the F01 doze_holdoff register is in 100 ms
units, causing overflow and truncation when storing into a u8. It also
stores syna,wakeup-threshold and syna,doze-interval-ms into u8 fields
without clamping and unsafely casts the nosleep enum field pointer to
u32 *.

Fix the scaling and enum pointer cast, clamp the register values to u8
range, and round up non-zero millisecond timeouts so small values do not
truncate to 0.

Fixes: d8a8b3edfd92 ("Input: synaptics-rmi4 - add device tree support for RMI4 I2C devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d8d3a91b6ae..dd8bf4574810 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -5,6 +5,9 @@
  */
 
 #include <linux/kernel.h>
+#include <linux/limits.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/rmi.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -342,32 +345,34 @@ static int rmi_f01_of_probe(struct device *dev,
 	int retval;
 	u32 val;
 
-	retval = rmi_of_property_read_u32(dev,
-			(u32 *)&pdata->power_management.nosleep,
-			"syna,nosleep-mode", 1);
+	retval = rmi_of_property_read_u32(dev, &val, "syna,nosleep-mode", 1);
 	if (retval)
 		return retval;
 
+	pdata->power_management.nosleep = val;
+
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,wakeup-threshold", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.wakeup_threshold = val;
+	pdata->power_management.wakeup_threshold = min(val, U8_MAX);
 
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,doze-holdoff-ms", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.doze_holdoff = val * 100;
+	val = min(val, U8_MAX * 100U);
+	pdata->power_management.doze_holdoff = DIV_ROUND_UP(val, 100);
 
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,doze-interval-ms", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.doze_interval = val / 10;
+	val = min(val, U8_MAX * 10U);
+	pdata->power_management.doze_interval = DIV_ROUND_UP(val, 10);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

