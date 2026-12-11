Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957999;
	b=zbCXFBqL0nV+vPCXCz3FCtbwZHMyvZTXWdaKHON3GxZMy3C485mlpOZnmoJXjtBgFoVz
	 argxYfmvOhAFisinOr2w/J+3AUd5J1d9zgRrc6uyq4WK/T9c1NBbiLrLtC2aGtjGg3Quv
	 8+N5ZXFdKDt3yFNZJBinGTStbDa7WCorgC28Xd/9Gt2Ecrqh9K/d1BZ1lYvYcw0TW4O2s
	 uXnz5j+g6w5hpecZiPTkVXU8gOu99cU1XMZ4e72xs37h4loW0oxDZVa5TkMfqmmbjeWQD
	 RNZv/4w9Tg/eiS2I321bKCpIxyR+iEF43NwRSheWwmhgfizOG3bj0gjDa0ZTTrCKQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1tOdJakV7wf+cTjeh+7T4AU1IKiY9Rhj/+GFb+8428U=;
	b=eG5Fa7pRJJ1DC0bP5mRCCmcMgL0Zo9AMX5rNI43IS9MvaaRBg9Rk/bDNL/X8PrSp9WuK
	 pekirNlVBqROxau2JNzSn39aOxEtoyYyDPyYa91GF8pN1G6wxt+KzykKveMoInRAK/aRo
	 LcQRWPonxbXbNQMNYibg7trHgzpnykaCjgiYNvBw8QPwldARO9n7OuGrtFCXPs4bna7Jc
	 EmJmP3HNR83G2mTm0ExuELhO8BAyQfAPaFnCjVnaHGDqPQRy52Uk4Hrl+iHwJD4dzcCWx
	 pzgGX/76i9wtCDOgBPh3/u2/7H6Hq33/dVhj3BhqSbBpFMc/6VPaX1TqnYbMoJJhPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYuk5esL;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745B460A383B
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745B460A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYuk5esL
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50334a12.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957997; x=1797562797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1tOdJakV7wf+cTjeh+7T4AU1IKiY9Rhj/+GFb+8428U=;
        b=TYuk5esL/8uEGFOvWqDGRsqfoPehymd9wRGl9Oa7WkXHBHtgqlfbpTGquTTDuFLukJ
         tGBRop3J6C415044/HrLh4rtK/6SrDNU31ZEL6CaHECwwfqWqGcsJOxyHXJjWfxP7gbS
         jYIjCQfPRPenrBiiXCVL7VwL6xcVwiLe89BZYHq8fvVGXTo6olKVrU8qZ3G3refMiLEd
         4KxNNfDufsEAYy+psF+lpPoN88KYZGvH9icfGub1dQZKOpA+PMSLq0a1Zc8X7i/T3Imz
         1fePaG3wF8B/VDtodeks05RdRBrV/omuM4h4rayidMrmu97o/LsiI9il65C4E7k8WOh5
         gOCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957997; x=1797562797;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1tOdJakV7wf+cTjeh+7T4AU1IKiY9Rhj/+GFb+8428U=;
        b=q5ekdL2CVyPcepNLWxJrVPtW2r8vkzSNy1Rdzw1MSzeTXvrFSbM/WWSE2hgmBIsOIW
         Vsow8ZfZvH6BzezyDrfAAzYhxhKk/ddLNLV5u6qaXciR1eDsRM2JQNrbkSBsZkonSPSr
         PVx6vFBRz8qPjIgLfNOK3p5deKVdHhWq5podF5s5YUe3K6MP/58zArPPxcYTf0z6qdGj
         +Wy2sM+wBIAxshK/kG/VlQgP/c6N4ChXbRLBa0WYfwb5ysvwqC/y3NlMTin1v42IoNCO
         dF37IuNEweVvh2BZFxGp/E0NisyM+A1CLkd2IQm5UE1NT3WmTut2dTFQ09OT0S2tn2IL
         7pYA==
X-Forwarded-Encrypted: i=1; AL+hErG4zilO0sr8kHJSRo3UMrknYYyDMSvAESPo9m/5uUxNP7BAyeCLtmcC3RKkXKqzApVbTPvUS03/n0V5IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7eRuY4G0ODIUnFKws7xiggBmg/TPXTDbHsWxRp5FTAkf0DWpQ
	L0QmIWzfgMcnDWTvtkIW9pjQU/q6UKy5fnsgi2PM18S/PppOZGyx07QN
X-Gm-Gg: AZFdTZfTPwY6U0UWYZ4vC2QJ5QVaL1cxNAAgIe4zRRBdOXvjvvqPzfVj8bOzEFsv51H
	dgJXsyzdCSfYJ1ivCKLUgEOL4CQrb1qBiLfyTu3Sbldve8Kmprn4Nhfc7X4ZtgbDLbNvg/CO2mW
	kwLju+KtH0ULkcB51XhZ2OZ3sI65KZ/WjTjuQ6Yef+Rk/fAbYNX79ltgw3E0XhP90DBXlxM7UOx
	IcGavBmG3cjeRDWf5i6T1KLHIfREGINskt8Y7fvMrP8R4U0Q0mNwMYcR/WBPmuGcyLt/5aVZzAp
	aEzGws63fGCihpEEV+IlhmW2pakBFbyCuY/gHGyaE3Ag5UpYX8dSPrQ4Sy2hRzUtOD/lqeTKHFG
	17WVm22p79xGJcWm+C7GVOxp9P61KVOTd4sGxblqapNHeOf0HcVnP6GJ5tZQopTcWVNxetLcQJy
	JxL23hJZ7e4qzDhS9gfy+WgvmRUyN90pFU1if1CHOLMZgHadnc64+X+QOG1ZduQycvcNEKkMYJe
	Mg2feGHX1ecxMUavY2P7m69VvRgcRkV+v+WJzgvpMZC2yP3Ns2Bn6AMl4X1eRdmbtzJJflwVJ+X
	Vu0A7bHBis5qokP3Sll1Q0dgCcLHPfi5XEigzCgT3vVXBP1NSPPqWCBWRjweaNnMWI9K2pQl/0K
	TmxRDlfk=
X-Received: by 2002:a17:906:ca44:b0:c51:4fd:1aef with SMTP id a640c23a62f3a-c55d10edaefmr69271066b.2.1796957996818;
        Thu, 10 Dec 2026 18:59:56 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:56 -0800 (PST)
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
Subject: [PATCH 27/44] HID: pidff: Refactor set_periodic_report
Date: Fri, 11 Dec 2026 03:59:00 +0100
Message-ID: <20261211025917.2662277-28-tomasz.pakula.oficjalny@gmail.com>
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
 drivers/hid/usbhid/hid-pidff.c | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index e0cd47897631..a508e26a601a 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -761,18 +761,16 @@ static bool pidff_needs_set_effect(struct ff_effect *effect,
 static void pidff_set_periodic_report(struct pidff_device *pidff,
 				      struct ff_effect *effect)
 {
-	pidff->set_periodic[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff_set_signed(&pidff->set_periodic[PID_MAGNITUDE],
-			 effect->u.periodic.magnitude);
-	pidff_set_signed(&pidff->set_periodic[PID_OFFSET],
-			 effect->u.periodic.offset);
-	pidff_set_scaled(&pidff->set_periodic[PID_PHASE], effect->u.periodic.phase);
-	pidff_set_time(&pidff->set_periodic[PID_PERIOD],
-		       effect->u.periodic.period);
+	struct pidff_usage *sp = pidff->set_periodic;
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_PERIODIC],
-		       HID_REQ_SET_REPORT);
+	pidff_copy_effect_block_index(pidff, sp);
+
+	pidff_set_signed(&sp[PID_MAGNITUDE], effect->u.periodic.magnitude);
+	pidff_set_signed(&sp[PID_OFFSET], effect->u.periodic.offset);
+	pidff_set_scaled(&sp[PID_PHASE], effect->u.periodic.phase);
+	pidff_set_time(&sp[PID_PERIOD], effect->u.periodic.period);
+
+	pidff_hw_set(pidff, PID_SET_PERIODIC, false);
 }
 
 /*
@@ -782,9 +780,9 @@ static bool pidff_needs_set_periodic(struct ff_effect *effect,
 				     struct ff_effect *old)
 {
 	return effect->u.periodic.magnitude != old->u.periodic.magnitude ||
-	       effect->u.periodic.offset != old->u.periodic.offset ||
-	       effect->u.periodic.phase != old->u.periodic.phase ||
-	       effect->u.periodic.period != old->u.periodic.period;
+	       effect->u.periodic.offset    != old->u.periodic.offset    ||
+	       effect->u.periodic.phase     != old->u.periodic.phase     ||
+	       effect->u.periodic.period    != old->u.periodic.period;
 }
 
 /*
-- 
2.56.1

