Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957966;
	b=d9JIjyYqAHSlVvrhMkNtaGs1O88YQk1omQSQTdL5gF5WyUTpIYJFdMPhCFAPmf0bE3vW
	 16DiK9J0HLere+ODC4g9Mx9vRThOuix86cltyqEr2VDQ0bCQ0XgSDvEUATxDHXpH2Dfp8
	 wJ8bEpBbA9xlcvOFKvnW2kmyRa0i5oYJ9L3Jaxy3yPsYglAR/BewN3SzIFF2WVxmxGIEK
	 Ezp/C/bhxZVhzcKie1onC1otsMaNu48PJobgvyIHbDvMoG3rSiUakaRGglkGxfoQuMoP7
	 az/9yn6/m/5NHBa27wAlopVNEEq5mh0eyoo2blX5wlwPzGooWNNT1+/m9qHRNqqnUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tizK1/eAPM/RURu9Gr4HW/H9/qMXOl2owkFf1Jb+15g=;
	b=HrCbuX442/q2IhxeR9yw95gCyTsdd6gy1IYwlE3qDQ7PicsqCjs5a2pFGt+tCT2vZge1
	 uPaw8LhJ9jn/N2B0dok5UR2Bv254d8UibL6e0QoKYh151y+eu7Sow/f+foxosPpunXGYA
	 7uClshX1ERYj25FPgODP+EE0jiJLS2iPLxuEIr8QPcpEo3DC6G+2PS2lzQElwavOMPNfO
	 slqoi98335OoQSsUmVkL+Innx4PLRFmXyT4R/d3cRnlT3/dQU30pWVQ9U5O/NfWpiIFzX
	 XbiLCZQeBPGnh+ErWR/uOK4MI9Dof2iuUOM+E3GSYXn2FFAXpYN9q0GSaueEeal83AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr+BnXlk;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82881606A336
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82881606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr+BnXlk
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so51783a12.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957965; x=1797562765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tizK1/eAPM/RURu9Gr4HW/H9/qMXOl2owkFf1Jb+15g=;
        b=Pr+BnXlkmGvWNlq01AFr1tJbtJ4RMaIWM0v/RCGy//OJnISaW6OwOH8SVRJwlvXNL3
         QK2QYW487PwMwrV079EprUD2JbxD2cUT7FyuVoMDWTOUBjNxvxeaS2Xk12QmJ8FaulGf
         vpKZNygWC0ZrYSWHlVEBFbV4+/tQibOcRny8UhTczneaV7H0+3DmfnZXbnZtmxcB7pJn
         rBr3KJTzKVB+0fKJ5ZuVsC8jLqjzMlXC01gnQ5pJ7k6X/Im7zOH6+TvD3T6kFvac+1Gy
         ONPMJQUTI+HGFbgSaskblOdeggBFbMF1IR01cpMzeDXIxUER7bjMCQ0w/AymtKit1yOi
         lWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957965; x=1797562765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tizK1/eAPM/RURu9Gr4HW/H9/qMXOl2owkFf1Jb+15g=;
        b=F4Vwrq2Ie6Wy2sXBAs0U0RNCFuxqx3cpJihKsEYiSM/w94zLpGCLk/vF3Hea4n+zvR
         qHaLWEbo98P0yUOMUh8PwbO54PvdU6poCR85BIpSYA2eAaV2H6eDkRQpWSzavHUKo5Kf
         SUGHzfv/RX2lnWijk+HDHPHbjVsfbfOrOpT6VqhE8XmQm3BkV+NWij+HhMbzCN42FSNX
         Z/UJwLEeqC8YZdbvUNJF5aPuZW3AIOyv1L56rK07VMSWdlpRhG1nnL1ikXgkn0lpT8AL
         1Yh2EVc8mUZHDP/Fy9p0cJZ+FWHRBB07JnRSbY89U5POooE6gJy+xOpr+Gijj6nwc/rP
         4hgA==
X-Forwarded-Encrypted: i=1; AL+hErEQBxua4DK+LuGHk3HOZ0gYi4fDwROsTwx44wsU5pbIQXLwaWOmip0453OQyxcNUfqAjZE0LkBLtxzoag==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2HUieKWXwyUSXqcrIKy3tiu/k7+W+racSvyjkx55hkQfuvgOJ
	H+W/hgOTou1jGODAclqOcC7m/QxfWxiFePVQGhYBuCIpox8TaWaeW8v3
X-Gm-Gg: AZFdTZctF4bOY2uhjfGlSRHyItoGQ1mcAUYWN84aoTwCi0IHcD2THLxCkZCOWm8aQN+
	PE08XE+sh/pMpvn7JHhw7JwuslMV+Ce24wAxeohF8garn0FviNJJe6BAUizkrgoYkTudo27cIJs
	EZoe5NPChlPdlMIJgKgH9IaFCYwubtufV+007qvf3o05hV75oThgJjQ0VX+7dhNM4qO4HwiA77s
	oNi2bmkNxgzTQ4Qom7jOwvD4SQY2i4wFBB09s4N1Wb/loTYQcRHSW+sSgp5d6aLxDikM2Djsph6
	pi+wzogUuFws9EfHcvtjaF0kPWjwXwY1KRrNjD6xWEZLbVEa3Fg2k3IR+iQEHvdiNrS7Mpao0HK
	ES87ggvpsVOQEC+tWxLNeGR7DuY9prctAjWeEC7cmuXZEljKJz69+u5FW3XPzZ524FFQx9xkP07
	cF1d0myzJdn1I+iZ2xwTiKH26nHWYoVIaMLpEPH35QfTtH6P+2wbPg8FGvepaD+R/SZ9po2WvK2
	/oU/IbCLJ1c+Dn68KSsB33C9WjS4WUQfRHo6+LgncSfIeuuEH5MWte8AqJMP/mX82Grx25YqIlY
	PIp4EfWXcIdlmRHVRiWMtbKtDDViBAKp46jmrs7haY6ii19I8tCQ/E2d/CU4NLNSY9aIrPAMHx4
	QcidmJ5+S3GPGkCNKOfcdqhqjr6B7
X-Received: by 2002:a17:907:ea3:b0:c55:908a:76ff with SMTP id a640c23a62f3a-c55d10eb809mr81873266b.4.1796957964798;
        Thu, 10 Dec 2026 18:59:24 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:24 -0800 (PST)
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
Subject: [PATCH 01/44] HID: pidff: validate effect type usage indexes
Date: Fri, 11 Dec 2026 03:58:34 +0100
Message-ID: <20261211025917.2662277-2-tomasz.pakula.oficjalny@gmail.com>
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

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

pidff_find_special_keys() records usage positions as one-based values, but
pidff_find_effects() uses those values directly as array indexes.  The
Create New Effect and Set Effect fields are independently allocated and
need not have the same number of usages, so a malformed descriptor can
make the lookup leave the Set Effect usage array.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in hid_pidff_init_with_quirks
  Read of size 4
  hid_pidff_init_with_quirks
  universal_pidff_probe
  hid_device_probe
  uhid_device_add_worker

Convert the stored position back to a zero-based index and validate it
against both fields before comparing the usages.

The reproducer is rejected without a KASAN report with this change.

Fixes: 224ee88fe395 ("Input: add force feedback driver for PID devices")
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 22951b7ecd17..5e4a937237d5 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1373,9 +1373,16 @@ static int pidff_find_effects(struct pidff_device *pidff,
 
 	for (i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
 		int pidff_type = pidff->type_id[i];
+		int usage_index;
 
-		if (pidff->set_effect_type->usage[pidff_type].hid !=
-		    pidff->create_new_effect_type->usage[pidff_type].hid) {
+		if (!pidff_type)
+			continue;
+
+		usage_index = pidff_type - 1;
+		if (usage_index >= pidff->set_effect_type->maxusage ||
+		    usage_index >= pidff->create_new_effect_type->maxusage ||
+		    pidff->set_effect_type->usage[usage_index].hid !=
+		    pidff->create_new_effect_type->usage[usage_index].hid) {
 			hid_err(pidff->hid,
 				"effect type number %d is invalid\n", i);
 			return -1;
-- 
2.56.1

