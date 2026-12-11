Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957983;
	b=ExOHoV7WLb7YEkLrfpeG1tvmqBOG+GKMslDopJ4Dm2iXUHGeYcFMkVwn3DyN0xsm+xTA
	 u/oJwSCeg2ksW5B+2WYw4/s/o3H1dLid28Au/MGpVa1PJKNiCk+Kf5a/pyeTw6sSqF5+C
	 npsIgsprc4+F0ebZ11z+VYi5HmrTkhHw+FFMmCGG+hW5wfC/6hzMLJ8Io4EkeVH1br+Xp
	 Sr2O6fYOj77lFhE9Y4Sb/xX4/3Vq9MENNDPUX0U2c+6Jj40kGf0kUt+qNVP6PgfL9Ttr5
	 UaBbJdzBx3wAhkb/ipaWTnV7DaZV4Jq6BNjaZe7twwhOfBRd8jxKbmigMPykh1ASRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6afGzz/r5ShncZ27ZZncvlHRNZ2odCo6ZeGVGWNtKn8=;
	b=nqb/bOi0Tdgb22y5JnpvVo69Tu8Z8++ESkdRfs1diXRnG25/xg7wQP0gF1IdhZ3viwtk
	 6QXXf75aJuHsHNMOPIWrMvf8qsxnTM+mFiK95ReW7A7d3/uqAzp9oPqEs7qysTizU+jy/
	 mq7L/FdRt+SM0xM3HW1s2AJomXLYDU9QFxBGMaLXRb1jAZqjlF0R++EdFxvqsoEz1/nj8
	 miztloeFnkYPqYb0PhppoMCKDrROg4EJ6aStFNmczRhPuys+7qq9sAwsuuyVngsYO43wC
	 OU4AEwDPEtUtMw2nhOcidEY1NBSGyYcDFebYFqgIYDZNBMSED2WAcWp1z1/LqzCyL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ppPcma/b";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D8160A260D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D8160A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppPcma/b
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c524b13b820so4504266b.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957982; x=1797562782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6afGzz/r5ShncZ27ZZncvlHRNZ2odCo6ZeGVGWNtKn8=;
        b=ppPcma/bO1BvnFOMDm2Lxbnr6Ql3PMNwKEtNaEo2OJ016t/D2PVgxZCVOmZOOf1ZLB
         2g+0tJvor0fDpdsabb+BvMB9737zpTjzN44Ahw3etm8sRi7waaGHwiY3Ejt7MwkTl01d
         SEvF/IQ0aQkmyv6YEmB5TgZMUAG7ywDXuRz5aLa39Q6FDyxCzv2PVv5RZSZVpFkOtham
         2QxPzbWY9FcO0mFz/r6CyJOY9HTIG55YP/BwALNtLr+ezpv0DIzXVRWNaRyfgTJd6llk
         0GQcraqtjuh1FDJI5xtMJK84/CRo+29sCn0++RsOiin7Sg91gdKFiU4Kft/rQj5do9jR
         GQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957982; x=1797562782;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6afGzz/r5ShncZ27ZZncvlHRNZ2odCo6ZeGVGWNtKn8=;
        b=SIBbpTVXj683KseL0Vrf/2f3Zmfm/D8YNQJzTIngsxd9ASeXimFkzDwtnmfHJMmteg
         09sVtR58x//Pzb/mMyq9uexTWa6Tfi3OY27e7TeMERE5L5IJQyU1qLvCEid6yKGc9oRf
         GoBwpi/ihH8VKSTl4Nqj6rxpRd+jg2drTwUDu9t1OY8Ff14jPEbQUHGpCAUCwzhwwL/i
         gjSMAloCl67L8RQlAcfbm4LcJYbXoQlKwXW5x1WFy8+D4hizc2FRIrA4kMNo+/8mMHB8
         F9MhnN48ZYEdS9KG1ZmM5uU6vTP60FmLHr63NIzmpJFVTDiw+gu8x14qKCfZaekqd8kz
         slvQ==
X-Forwarded-Encrypted: i=1; AL+hErEMvZVvJsH0MTdZHBBCquf4bcp+QyVzn971H2dDVm+gKxTEho450BZOUCC0sHmKdPCOdh9qmE/qcOMOtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtnvrkpYQlxgqhOlYU/w6WsJyOKnoYtREUsmEpkRoU/O4D09/e
	g4WWOejWpcYY4qpPjuanxU+7T7RmLDW3KX/ShsI97Zt/cW81b14Vq8lo
X-Gm-Gg: AZFdTZerT3DDRD3Q1/OKxo4kMtkD9XwkNTO1ZTG5aJs02NxfpXuVsR7CIZEQjMUeP04
	YGuFHrTzdUDUAdlQYnxZTs5WdPk6zK73Q++2aWpHMHXalO/5D0vJFyUblZ3y73kYlGCKpwWsBDy
	UumnZTet+mG8UImHSo/m9AY3pCHyw8dGywtQHFB+iolF51DLvllU1VGSZYu+Ly/f4Fxhe7pD+3W
	lLr3H1WZspwblfMwJMxlgW4TN7RnG20QA9fAcb5CmuZ86Oy3n41dI3IQnuMHY590zVGJLUqV8Wr
	+OIkHPtxbLmJ3186YzXjlp1Bfq4KYtEluEgFFPlS+V2E/SxDGa/ameA8U466DkWlJ/OJBTKtN2Q
	gV9EaR6XMVCSquZkOvNvf1v7lQkFRvdAovyWDjwwptEQILDImcNpdrjhmXszw6x0W7NnjbZi+ML
	GG5/EY9V+fvvwK2GO0CFX874xMxCxji1+rHPBjkmWAcfYsahnA6Z7rM0wVLcmiZouUS1oqjU2/B
	Oq6HUPEhxNwitS5D0YfljT5XzXVMCz/mbTjEA29BB2v5P3RvnRmrhCaXGrNIWBT1zftoGYEwkD6
	h5QntPgJUnC7cV0HmDyb8P26jHhGzhzx/LJM4J1rsYF972fvyjXhyO0a3jyshzCjA44mKMnDLuR
	yx9yi/IA=
X-Received: by 2002:a17:907:7852:b0:c55:9192:ebc9 with SMTP id a640c23a62f3a-c55d1075981mr68805566b.3.1796957981888;
        Thu, 10 Dec 2026 18:59:41 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:41 -0800 (PST)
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
Subject: [PATCH 14/44] HID: pidff: Clean up special_field searching logic
Date: Fri, 11 Dec 2026 03:58:47 +0100
Message-ID: <20261211025917.2662277-15-tomasz.pakula.oficjalny@gmail.com>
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

There were a lot of operations in the same place, making it hard to know
what's actually happening, and what's important in a given step.

Move usage_page and usage merge outside the loop. We only have to do
this once to compare the values + it's now easier to understand, that
we're always checking for this one, exact value.

Reverse the logic for enforce_min. Deciding based on reversed value was
very hard to follow, and required keeping in mind more context, than
necessary.

Keys are int in find_special_keys, make sure that the received value is
an actual HID index.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index abb46488ad90..a642744cc3e6 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1215,16 +1215,23 @@ static struct hid_field *pidff_find_special_field(struct hid_report *report,
 		return NULL;
 	}
 
-	for (int i = 0; i < report->maxfield; i++) {
-		if (report->field[i]->logical == (HID_UP_PID | usage) &&
-		    report->field[i]->report_count > 0) {
-			if (!enforce_min ||
-			    report->field[i]->logical_minimum == 1)
-				return report->field[i];
+	uint sought = HID_UP_PID | usage;
 
+	for (int i = 0; i < report->maxfield; i++) {
+		struct hid_field *field = report->field[i];
+
+		if (field->logical != sought)
+			continue;
+
+		if (field->report_count < 1)
+			continue;
+
+		if (enforce_min && field->logical_minimum != 1) {
 			pr_err("logical_minimum is not 1 as it should be\n");
 			return NULL;
 		}
+
+		return field;
 	}
 	return NULL;
 }
@@ -1234,7 +1241,7 @@ static struct hid_field *pidff_find_special_field(struct hid_report *report,
  */
 static int pidff_find_special_keys(int *keys, struct hid_field *fld,
 				   const u8 *usagetable, int count,
-				   unsigned int usage_page)
+				   uint usage_page)
 {
 	int found = 0;
 
@@ -1243,7 +1250,7 @@ static int pidff_find_special_keys(int *keys, struct hid_field *fld,
 
 	for (int i = 0; i < count; i++) {
 		keys[i] = pidff_find_usage(fld, usage_page | usagetable[i]) + 1;
-		if (keys[i])
+		if (keys[i] > 0)
 			found++;
 	}
 	return found;
-- 
2.56.1

