Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828522;
	b=pfiZcFYuSOaW+rdIqbmI+do/6ilt+YGcntjw3XLQs3sN1UEta0/iUEQ84sRqkAbZE2pc
	 tuad8pt78Ry/IfKR7FuATQGptEJh2E1HGOfXfTvGXnrvIXRP8RXI11GGl9HkUiwFrutHW
	 792usvimNzt5EmuBljmV9HmhTPvqAoP9jo/4ltEV0zlYsPyKD6daTHccglPqbjKmDNbEh
	 O8wAZICPR8z4Ao6vDVo+Oq3uPkQJQ8u5KiO1mi6tmpxr5SNS2JJkNt2MaOg3hvO8nAniz
	 wre86HMBGrfejSAKVIuj4fmGRZSMDMG0Saz9ZC8dbfVccwqkHz3QL7X3GAz1inY4OaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
	b=a2TqCrm+EMPAqMJ9dlmKLspzz3W6eNfIS6k64GFNu4fdUMf2S3QmBof1ZH8onwTblgbJ
	 4gK2cZgQsNEjPl7w0iKfageWdt9hFkJo8MLCR5/j40oFGA6WVi1BcA9ERL/tE6XQ/z5ju
	 kPn+oc66/CTfc9X5DJQ6GEPfP+CwrXiYKjrMzOigctdaJWN4J6sljgp4wgPy6L8XZ5gOB
	 /B2zhUQwLd0D+dqItQBOQ4ikRlaI1vuVOTc+f/mYlahTpPgO+tQl3tF2/fx+3Rku8V/hk
	 LGYtuvnamTwNPih4xmDMs+sw+7/kjPgCztSFShAC0gOgotLA+etXXHpxiep4jjPfPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLJRXHtN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7B2606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7B2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLJRXHtN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15e363f36so4840056f8f.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 10:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828520; x=1799433320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=wLJRXHtNEY4WDUZsy9A50M8ByRSheagM4AzdKsrjTAiRJEBcPqjQuYen1i9VBUHzLJ
         EYsSgRs+Pp7Mt9PtU7ExhSP8eB4pk43NTWKVjNB+E9wNPAx6m1qPjSZug32XuXP+mh50
         ezxO5rMlPLYc6BIhh/3WNj6AVXg9wby8OeK1Opng7HNkhvtE/DR7VYnpwsSv6E0FhRto
         +fjbNC1EJoIs693P1DhQOa4GBFCKRLCtDuSn3dCNTAHT0ySS7Bb9W0eBV7+qHTouwEGR
         xyPBzZI1j4QIb+Zk7thVyKX6hR1KPb0EP1W1BxHFESoHTCdXrtn4lK37+psWhxdfyaRt
         cZyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828520; x=1799433320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=xNREQ44R6groV1QswQ9j/fg5sSw2frAp/vZPRAx3UMU3Lz7RprnnlIYvdxEkw9WxNZ
         S5NKXtga2Z9M0Y/Nz3TvyLy9IPTDcz2t06FO7jgNWaK5jcSwBKrUPi0LybgkClr6I0Yo
         K8xY1FDaI4cNQuz5SBNTq4UOmM8JdKZwTZo/k1ipv1HXDrKcF4vnkmQfUEpezRMkCXiI
         vFnEGSK9lnQ53Utm+A30ndptBiC9C1nq4zt5PXEoSaYBFej0x6+n37lLtmcwR2l0yJ+V
         C0UjL503ONsy/rYIxoMzNGfd+flWoAUYXq9lkExA8DcpZb3OF15IvGyjrOYJD9L4xer2
         4KrA==
X-Forwarded-Encrypted: i=1; AL+hErGS6dVmzAgv+WtcpEJaAurSv6bKAN97+4WCj9afUS77BrJ4RhRjKRmudiyzjak+ieaQ7uN3fTP4EZC/yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPQ1fT96JgFrFJcpjNAfY7HNdHM3aOL650UfmkSkeHC/Ilo7j2
	ewN2T5NdgjS+v9BqgCyj66ham/Vr6SGYR3Kto2aBSPFz376kbsyp0x1hccFcpbauYMk=
X-Gm-Gg: AZFdTZeWGGXDaMh6xFD9Lg3ga2aLTjEaw+yeWwvvHF901GDUqM1eBt943Ayk+w2Nuey
	FX7AQ+rTxWIHzmV8jpA3FqpvzzTQ03LFJNxzNCtXo6S41b0A381kGkQDbvWGTEBSElvaIaXqUL8
	86gjrNxnJSdFoVjTQmWxWTd7UxMFsiS7r4GkhS4Th7PnTGGU2U1Ly7V808uc1D9JY4aMg4TqZIA
	2ghAd45KeCAhbINkU+KmJsyA30d2ZdwGJUM3boNGbd/kjwbtUhxcOP3AeE538ZyFGqM4yPsN6m0
	X2oe+7/zgjV8gz1vwQ7gbPgr44KvoIdi1UHI3z55Y4JLCYTsxBLntfW36Ybrtk3fMQVfxhZY/dn
	2A4c40R7yK6tZR0JfJX0nbZOnmHQ5x9I7Ttiqi3fGXDzboSV8HKMjxi3BKP/h4WrxNLHi20WpDw
	qQBIn8721Wg4snevWvR+evVU1IldpfpPPuUos+ZvHNmpRq45JonOgoyClje4jy1W5tiv/z0/XCz
	6dJt0FbbDMHDUmOCpSNb2WlH75yqZ4AFvellXkR/jmOaR+o6eIuAjVMZtf2iPMeSH9HNfHchfOD
	y6/62MDQasEvUtvd1153Hre5JRB32ik9PW1Xvn0y/LLMQ1LO9+k2Q0JozjcIHwbH8NlZTkkwHWC
	OG49ArbLQrurcabSyjYpbOhmQl+s=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr501802895e9.23.1798828520458;
        Fri, 01 Jan 2027 10:35:20 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1280600905e9.2.2027.01.01.10.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:35:20 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v8 1/5] HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
Date: Fri,  1 Jan 2027 19:35:13 +0100
Message-ID: <20270101183517.177324-2-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101183517.177324-1-dmitriy.geels@gmail.com>
References: <20270101183517.177324-1-dmitriy.geels@gmail.com>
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

Use 25.4 mm per inch and round the result instead of truncating an
approximation. For a touchpad reporting 252 dpi, this gives 10 units
per mm instead of 9 and avoids overstating its physical dimensions.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 573ba7055a0c..545faf334bb3 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2311,8 +2311,8 @@ static int hidpp_touchpad_get_raw_info(struct hidpp_device *hidpp,
 	raw_info->area_range = params[5];
 	raw_info->maxcontacts = params[7];
 	raw_info->origin = params[8];
-	/* res is given in unit per inch */
-	raw_info->res = get_unaligned_be16(&params[13]) * 2 / 51;
+	/* Convert dots per inch to the nearest integer units per mm. */
+	raw_info->res = DIV_ROUND_CLOSEST(get_unaligned_be16(&params[13]) * 10, 254);
 
 	return ret;
 }
-- 
2.98.0

