Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017373;
	b=VoLq8xM9dKmbWu/ORwWfnkq094a+J++/9aYOOg+sE40aTA/xAaATaoJGEuJvsQfL2MSA
	 H3nEG/cmvQ67ETCwD+9LCDRX4G0+G9Du2tryz9Q1T6Thsz+3AtyIVFvLnKQ8QPeqwvwMq
	 rPkRW9FMydEI8mgvHUaC2AmkomEjv1+jyzdYWOPdsEoJtG6CgHvOtiXCPxUfmxcnyl60F
	 HeDyxgFs7VXvu21yl5iUR0SF64iMwneOftAS1vS3xLSCUtRCic6JKyGdEyNf5T/M/3ECb
	 ReLzvIzmMR0qolc8s+PILSMlxVPAJBHTLV4CVUAzmOmCb+AUXB2gLOWGWMW5XN5/7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3d4cDEZXwAB4RQ6dP5vkVqzD2NuLeZOdWB614fLuigM=;
	b=MrCYI3g9OLD1BjvBeunu8Xd/XE0O1tsXwjI/7okrVKaxgzOrHlQCd11UJaYxxPEie469
	 ChUewW43F5KAaZvpKwz/lEBFnT5nHuIaTgH9eYKoQKrTWcTP80XY0QlbNl0UvSGJYjgsv
	 I/Mg9m9ravRSRJOJPN3+EESspadAkRpgCOS4m2w8vNnxXJyfi89KM8PvjnuJqT4cfJMT1
	 7hVFAOqvrTknkxgFKIlTjTsndRFPxvf+9e+dfHrgxo2zTDUEat5GB70zyv3T7FGkhhgaC
	 Ug2gyWSk1G+VTiMFd1DZomLvf2tFR9aUiy2oGwq4UikoV502FTB5c8PUGHXOnSU0Eiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSFGSCwr;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D17B606A334
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D17B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSFGSCwr
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso4302761a91.1
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017373; x=1796622173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d4cDEZXwAB4RQ6dP5vkVqzD2NuLeZOdWB614fLuigM=;
        b=xSFGSCwrROcMQT1Jpf93U4vOa7pZmD1Y3Pp4RvbYL6lVlQbewiW9r4AAxyJEkPrBQT
         h2Qgnzo4/usDVrmqK/6ROHJbQ4KK38WphH6LaU+CEI4ecdb+3IxMT+VG2toFiiGg4RSu
         Z2kpekxAOaF2Joa9gSgT761OJb3you2zOvnaWpkqhK7vVdVSIn/7lElx1YuGGWuPnpGb
         9+rGQEfSDA0t6Muw6VwwrzgcqzS60GoO8/oOxzMdUve0+2nF1vTllR1hIVPfKAxKMgrJ
         6i7jp5q/5rqFugiVsAyZGOfr3w777ewwcqcr3QlqBSiMtDlNQjTxqk5J0oWGDNIUdgP7
         z7tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017373; x=1796622173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3d4cDEZXwAB4RQ6dP5vkVqzD2NuLeZOdWB614fLuigM=;
        b=aA3Au1VyWv+QHmd76+OtzjKM8/8pDzxSLyL9GuyViKQ0sBmS53eRSnJejm3wYtinlk
         5kvRmo2sUetbmlzEVRdIlbXk/l56Pip8MNGPl6fhR9Ri6gTvUlk2JgRkXah63NMN9r9L
         Q2Gfvi2i5h3GmyT84t5eQDDHzMjlMVyuLRp5uXHlei6TihOvddHhLfM7KUZlmfEIx7ki
         auz3IopT1dZSus3ip0vQnSG2THaPJGXvSIvaxzCWr0RExRIimo7AzJnAMQxW7SYpShh3
         LM97t+VWXfUFAzdCJRcsy90/SXIZ5vt/YO/tVSxG4MmopFUSaTmLVr7A2f0MLthtmONS
         w+hg==
X-Gm-Message-State: APuU4Z/HP4RUdbfh+5VMQjG/8RvH7XqB50PlW8OX4fHgEM1Iw50jdV2Y
	fAOiMPZkW0bUS9DWCcM7zgRfBzQkv4iH8yf8QNTlhi/m2GiQajyxHgp0hIdLBQ==
X-Gm-Gg: AZFdTZcyBrK0UQAIx40OwYihrewoH21d8mt6wMRP43rQ+B6+aKbMIe/fLvukrfhiyDf
	tYXWHYnyPS6AyXmK9s72wfNFYrcvEXISmbDV8+NuffeKVLDpu4Pmjvw3zFcGyMfkiwskOmVbpRV
	mTmDCPow+tItntNWxrileEDl+fsM3+q0PBAED+H3RJd+Lh7WnXZEhAsMznNiHN4lITmId17hez1
	MGGlNTIWdCdStaAVwEUcYwcdhMCBCOGAeuhEMIohWyh+y4ugFloCoKI+dlCpQpGw5mnTNW24R8g
	zRnkb9bRMaAzoKguOT3iM7kAp0ECab+2Dw/sHrCI6yt5P7g6Dq056b3m6mClfAG3Sd+s8P5kG9O
	ZyvS0vsTT9wbv1KG7Kg0Z/Y6QdtjC0APq4M5OJDZGac1z4nOuRKoZhxY0fhf13EHLQBJwYr7hkD
	u0Rn2SGOmkZ2coYwVcKTu5BUaI+eoyfdxgX69qfVT8GTK17hRk8jM4zupiaJFryYC6KCdcelp5I
	RJTiZ7Kq1mjLhmTxPOe5NIV1jWTGR06Dn4ww/q1f+FLMmb+645RdQpBiq+/+9IhB6otTweQcfMg
	wfJVCBpEK7fUeOoD10ZkWkK2N7+gGNlAFQYSL6uunJ8TzYu3mnsE//nQf4y7VhVBvMvpQjHWQV9
	FlT1giIsvaFbxX9+KasRP4c+r/R/KNO1DT2bX7g==
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr32937409a91.7.1796017372166;
        Sun, 29 Nov 2026 21:42:52 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:51 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] Input: adi - bound two-stream packet merge in adi_move_bits()
Date: Sun, 29 Nov 2026 21:42:39 -0800
Message-ID: <20261130054245.2215181-3-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

In two-stream mode, adi_move_bits() merges the second stream's samples
into the primary stream's data buffer at an offset derived from the
expected packet length, without validating either the length or the
resulting buffer indices and combined sample count. A zero length from
the raw header or an uninitialized primary stream produces an invalid
shift and offset, while overly large offsets or stream lengths write
past the end of the primary buffer into adjacent port state and allow
subsequent bit reads to overrun the buffer.

Reject non-positive lengths before computing the merge offset, and
reject any merge whose combined sample count or destination offset
would reach or exceed the buffer size. Invalidate both streams on
rejection so unmerged half-streams are not decoded as standalone
packets.

Reported-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://lore.kernel.org/r/20261103111714.472080-1-zhugl3@xiaopeng.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 43c2e60fcb1c..3e34210de4ed 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -162,7 +162,7 @@ static void adi_read_packet(struct adi_port *port)
 
 static void adi_move_bits(struct adi_port *port, int length)
 {
-	int i;
+	int i, offset;
 	struct adi *adi = port->adi;
 
 	adi[0].idx = adi[1].idx = 0;
@@ -170,11 +170,24 @@ static void adi_move_bits(struct adi_port *port, int length)
 	if (adi[0].ret <= 0 || adi[1].ret <= 0) return;
 	if (adi[0].data[0] & 0x20 || ~adi[1].data[0] & 0x20) return;
 
+	if (length <= 0)
+		goto err_out;
+
+	offset = ((length - 1) >> 1) + 1;
+	if (adi[0].ret + adi[1].ret >= ADI_MAX_LENGTH ||
+	    offset + adi[1].ret >= ADI_MAX_LENGTH)
+		goto err_out;
+
 	for (i = 1; i <= adi[1].ret; i++)
-		adi[0].data[((length - 1) >> 1) + i + 1] = adi[1].data[i];
+		adi[0].data[offset + i] = adi[1].data[i];
 
 	adi[0].ret += adi[1].ret;
 	adi[1].ret = -1;
+	return;
+
+err_out:
+	adi[0].ret = -1;
+	adi[1].ret = -1;
 }
 
 /*
-- 
2.56.1.839.g22a8290db9-goog

