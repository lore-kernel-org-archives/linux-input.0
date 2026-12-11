Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957977;
	b=lWm4mKqm1yquXASlv3hEAFzdZ3sgh05zOp58Ex32kqZpBmbVDB9Vpe3iPrFVu3Lp4+iu
	 6/C/saL7JBJN7TKOCNSsn00fbnsRp2TAibPIEL7CdK7htSOANVHp+/lKVKJBZHuz96AjZ
	 H5HrAtxxBUyVFBXJsZHiODVADpwyIoNDeuR7VnkpkUQRqLB0XbBvE4roYogAF3197rtBq
	 UUpZniprsmQ0NcuAoEt5LU03xy3NAaB+34wwa/UWwwhrfKAYxBIcHNyMZJCUhv6ocgc5g
	 +h2zQz68WvhdJ8cH5yhp1PU3RAkMzGKwTJBMGfxKtv4e6E+BFh5yCpa4Qd18E46VjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B3zdVejHbSJVfyLKayBwP/YeQZ5AbRnD9G1hrZkx+oA=;
	b=CRVHIKDYZaWgGezZE8jGrVyIRHaDsKoFP0b+vXt2Q6kY0/rRvjnIBJZU6CWXiM4yzFPa
	 kBoLDMV1P5xgJEINQGKdbpWsndHJHQHoY8su1dlqHM6zwbUqd5fbfVE7zoaZrEbTflaP6
	 iQbkuruWPBDO7u5ZRcub8LNq1MJ2tyi+MdyXHAqNeniZ+NbiK8ow3ofoZpGnUBEjNqyTK
	 RdaYEIaRJGT3iwDlylcvoIXcgQigx8nRNHI4ij7odu2mD2L6nonfRhH1AsA3ySx6o7Zpv
	 NLvm8l+3YG3hNKuufS0bdVKI+v+Gr8WyxAZmNqueHJh18Cn30sfC/OitJnkBnKYckoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YATFdytU;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216C7606A6A9
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216C7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YATFdytU
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so62087a12.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957975; x=1797562775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3zdVejHbSJVfyLKayBwP/YeQZ5AbRnD9G1hrZkx+oA=;
        b=YATFdytUz13MgMtEIhX9xByQb1vB4+x1Gk1sK3S+LljqRiR/i9GvyLVVgh/8sEo+df
         e7nUntuwz9k5sddwGyCYFVCuXHEuUnZACzRmSCHBLWX8+aBcxdpDzwl4IXPetGj+2kbW
         HH4Vw+uzja1Tr64DVg2Fr7v9WeLPRQkQrPfSl+V3mhDPg+D8uQfwpgkWcyGQI+L0WZg9
         Ie39bdgHwlYuaOjLFF7GplQhthhaWwRF0J9VpaRLscgVDDPUf7UkUJoNuv1CMbU8nZ/7
         97OqaEhoryS1O6LMN0r4EcIij8YnseAM9NIuHXkFZ4gtquPJZWnRH69c9whNj6unF3k+
         fe8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957975; x=1797562775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3zdVejHbSJVfyLKayBwP/YeQZ5AbRnD9G1hrZkx+oA=;
        b=ts8n/gpl0kjc+0FzJ7ZHAQoYEHOrVNA9H3pgIIgz6aeAkkRJSqBZVMLIg5I+mvHDzt
         /5i3ojaU592q7M5+P63Kph7IJSgGoZxJl16eqKVkG3VTfR5JWy1cS40MK+d4CSLQiWYv
         AJy1nM9otA/ND1UlOVdju6cqrsSVXXy9YOGLs9mZ3caj5UUbPQc/1nofVbIWqNdiQCpA
         LWT/kmN2UH9bkofU8pZfbM7RC277s9LScywY3SOuv8EDV1OD+UadiunvnOqjX3Cn4AQp
         0ljY2RPtHEbxA1PGwsdolv0WginM6bT2MEBWSEXOKcjK/ZAIYJBRxoKyXTPeUISrKFwR
         mW5g==
X-Forwarded-Encrypted: i=1; AL+hErGnH1q+7HxFmE9aVHa71ENoVSt/MDKXVAjPc1cvI0gc8mkU/VbXxMXDpncvAS5pmjGRptzMI7jLRrmbjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9xwLLlCCI2scLjiy95VTt+b1LOmHt0FeDjqRGxrsJR1ZnYw/UQ
	2dojRQCRcvNgsDYKH6hhgCC65iGw/nl/gWqIh02qSIGsA4AwhzujOZlz
X-Gm-Gg: AZFdTZdneWSXJhTON+xvK9uEh3pgP7JyizOeGlGJ1kb4kwoy7C2RStJJ0fHUq2R6erP
	KicgWd356fG3Jg+5LvjxtKI8jPxtWqHfnsMpzJqxerx3XIh0Li8a8OsHI45NsnzWf2zf3MpVT58
	ZiSshJJpfpBROgT1WPUnYOUD0MifBy4wYXrOK+UTdWKlPOCjlLfTYoW/QJFQhsxNXkoZGPYRlgR
	nxqziaDwpxlva0BpOZgJsGD7lscs56B/0/bXjW5VI3bwhUd9EYbZasqgG1LqrjZN7OMbsFbkVLN
	+CCyN4hQOs6UdQPG/UtgMIRTSNSq4jqy30QFOPuNqHbfvtaaz7KdjL3L6AGpsRSangD4J9ptM9W
	5sKmBHC6s9Gj0Y1++/eH9Z6WryJnR/ypXVB+sG5GeLb0kYk8Sc9Gx8qtf9euNes9z/M91v1WjSb
	MA0vbOqotUA59XcKjVJrYa4WeQSygphJdE0EHxHq4QX0rsTcJgdDrapOXDM3VHX67x8B/g/mg5V
	z8QwCwYfyi5BIlFr0a/XbxvGk5GyJrNdmdeD7PflimHWVekNCZJDXFXAdAa6uqDWeBTms3WUGlH
	06yfInFDCLCTK1zqc0wMs9mjD2sWoIRnDUrktMX512Vkfwc5DavvvY3gvddmk7ZIqVfxM6noIHn
	kh511B3mUjbdWfyhKpSj4QqEt+cH5
X-Received: by 2002:a05:6938:a008:20b0:c55:7408:53db with SMTP id a640c23a62f3a-c55d0983d04mr69488766b.0.1796957975504;
        Thu, 10 Dec 2026 18:59:35 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:35 -0800 (PST)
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
Subject: [PATCH 09/44] HID: pidff: Simplify error detection in pidff_find_effects
Date: Fri, 11 Dec 2026 03:58:42 +0100
Message-ID: <20261211025917.2662277-10-tomasz.pakula.oficjalny@gmail.com>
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

For faster visual parsing and using less variables. In preparation for
detecting effects in the same loop.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 79d20ee0b32a..108f4f7db885 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1358,27 +1358,23 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 /*
  * Find the implemented effect types
  */
-static int pidff_find_effects(struct pidff_device *pidff,
-			      struct input_dev *dev)
+static int pidff_find_effects(struct pidff_device *pidff, struct input_dev *dev)
 {
-	int i;
+	struct hid_field *ste = pidff->set_effect_type;
+	struct hid_field *cte = pidff->create_new_effect_type;
 
-	for (i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
-		int pidff_type = pidff->type_id[i];
-		int usage_index;
+	for (int i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
+		/* HID uses 1-based indexing */
+		int index = pidff->type_id[i] - 1;
 
-		if (!pidff_type)
+		if (index < 0)
 			continue;
 
-		usage_index = pidff_type - 1;
-		if (usage_index >= pidff->set_effect_type->maxusage ||
-		    usage_index >= pidff->create_new_effect_type->maxusage ||
-		    pidff->set_effect_type->usage[usage_index].hid !=
-		    pidff->create_new_effect_type->usage[usage_index].hid) {
-			hid_err(pidff->hid,
-				"effect type number %d is invalid\n", i);
-			return -1;
-		}
+		if (index >= ste->maxusage || index >= cte->maxusage)
+			goto find_effects_err;
+
+		if (ste->usage[index].hid != cte->usage[index].hid)
+			goto find_effects_err;
 	}
 
 	if (pidff->type_id[PID_CONSTANT])
@@ -1415,6 +1411,10 @@ static int pidff_find_effects(struct pidff_device *pidff,
 		set_bit(FF_FRICTION, dev->ffbit);
 
 	return 0;
+
+find_effects_err:
+	hid_err(pidff->hid, "malformed effect types in device descriptor\n");
+	return -1;
 }
 
 #define PIDFF_FIND_FIELDS(name, report, strict) \
-- 
2.56.1

