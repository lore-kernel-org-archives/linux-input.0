Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831368;
	b=KatwtpwXCFJ3oQQau2a0TYPAWUNqZWZ6Q9vEAenbNoDxyAyj3K184HtAJCvbM/G1Tm6H
	 ev33FxUMdJshLemRySFsL4BcqYBJK2pf+sWryr4x00l6WESQpUpwlCdu543wTIDtMkIsj
	 78+RWvkKsG+bEehc9K2BIBBNNh+uJK9T87+kXBFxS0D2dB9X85Kaa0HUVmugGyfrmTlsz
	 qKmDfWyP4xfPqMGSrLRjkEimJQQ925DeJs2Zb330gXZFRHNWHTYHXeweTSM6QwTe7p65s
	 yTqMfQ6OPakrtApEczYRfVifjs7sI6aslxdd+vTrHkz/ZVIX4G4EMvPZcg2HypG+fvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kq2KNLFPTw91/68QAoFxkI1ANk3Yf8cz6J0l3cZHLrs=;
	b=ZrgYkhUwCvwRgHRz8iefnt6ixfdMEQUsi0SnlfedX8uMSsxnms0zrVYawBmkG5KTi0dF
	 GonZc/1NYw31FAmDWSOQPBaQbn0KZTeRSGHNlMpZSxTnLD+y2QR+W0DhELoHCNkZvJ9q5
	 7140C4U+P0rJan2C4XeZiWTpCOajTIe+HitvMPnejZfGF0C2oa62q4zKK6sth7VjhZinT
	 neOMIokT9DzMocQA63E5Td/eeAZ2fFIrrqMV71O/AE++HaL3GLPZHyGWDQZR5jShNJIHD
	 zFcRjueTIFoq393ZFRTIeVEYYlvSXf0nfrQjszmwKmME75pG6rrdhrKGHB5QEefjxkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnHie1j0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AA1606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 19:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnHie1j0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so9434715e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 11:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831367; x=1799436167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kq2KNLFPTw91/68QAoFxkI1ANk3Yf8cz6J0l3cZHLrs=;
        b=DnHie1j0txdQtuIQTAlF0RuWLKmBqhIuQt9CF8zse5tbqC3PFJ7BZZut5h2XuDCgPm
         pFl7ZtWdsoVYZp95lLsYV04ZReYML6fmcVy86Y5pXEKy6mgyok3hUqmB9+XOA2E2TBa7
         JfWQGhinioz4J4F5r8HApm7NMc6pwvAX7Q+fbNTHvbqXIPdSThc9TAYASz8CEwhBO97o
         +URUdRqU6x7H2OkB0VGZrXwlQfrxQ38Dpu9iDffKFdZ8Znarm8MM32cqehxmEXoIVrXN
         aPjHvEVfZAZCj67alxBIRWj23QE+HRCJE5AdnOtQncAQm/tXypODeytHG+x+Uwu+ecBW
         J2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831367; x=1799436167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kq2KNLFPTw91/68QAoFxkI1ANk3Yf8cz6J0l3cZHLrs=;
        b=nGQPxRd6US2lVW1RLl3gSC/9mTYa4sN7nM5/yVpPYpBucIPsFqrR4dd+a3wmMc1FfH
         Pea2ZX7jSJdR1DHij3j+MyYsR+9CREnrvRL6xr6kuvAzQySNQkeJbbAfnBNFAC/PNQdZ
         /Fgnp0yehlKLKu0we2O4bd4uXrZrbLWHqg+8yKHlhNk8+m9KDRMP9FEPzToIlDzCi9RK
         N20q7PdzRIWLLWIh0SLV0Iuq+iceIS7z3vpDkh1temZjL8GnsNAMM9YMxylGou3FMhxn
         q6w7Mfpytc5sjp/z8m9YxfAU5SZv/60Mux0jzHBqVZ0GrKPvPyBAoD0J07cvMOIxJvdi
         /KQw==
X-Forwarded-Encrypted: i=1; AL+hErEeQm64JjMg1j3ILSnE/nL725UxvTbSJrGr+azsaZ63zMeVQ+M25ok9CnNmyngSHBizncuBjxMVfnl/Fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWuOI2clm7qY9hzcWQ+PZ2qP2AihrIsK7YHwzPhVC4IwiBSxK8
	TVL+LR1f6cGgnM3Ra8pKwPMIEP5gHNADS3V9Xr8W66WiZFs1tdnLEjtGH4V4I1tMc6U=
X-Gm-Gg: AZFdTZcPMEjy98QUVOR+Chsxr5SpyRIbX94x7OPO6PFxdFLrXyJQOlvhIquYnFGWhBG
	Z6y1L+XmdTLwsJC6ifVLNO634m3REgDVNIPUfN7yx8QoAG31IvmWTez4JsWlAmS0UKwOx7ac1vJ
	ilz14adB3Ls17LqCiJwuS4y0lI6BemiS2Ng2b5JZLe124pGo8+mxLJvvpsN9vVQnSxmOO74DFDm
	u6w6iLAWl8damwJJ6vib5QFpccJBe1IXOlnMkPQoqwmL5QO0H2tA7kYvWC9W/VS/QcP9xYg1BTO
	FR5XbJ2SMWRIp5txzaV1EeoEWxjIGCUdk6QxWTu1Z6Gf2Z17DiUn/CL0qRc5qbmj2+pURdEA4hm
	Fv9kHtVds7atM55/pXjGHiE+M0/9oVZN3/cQMmBT37mZpdNA0/qJ2x4+8goi+tZGEOktK0pXa/l
	YgQit5ZMwwdO9Dsl4C2h/hVZiroGCyMiYxmA3PqH3vfEXl7PfZ6DAoIq5qbMYtLq7jBOaCYaqIZ
	nVNTbDW+j7OnZv8xwnEOqFbGmXZBJAx1EyXD0Xb+IKxIKZXyAaMZGF9GX8XPKOqVfrbRtaG7QoE
	JE38eeIgd/ISDy9P07daIi0jR3xXBZOa/mSR0ioUKBP1d/WrI0jAvVaZmCpzn6Yw15LoH++fGwB
	bMSXW8yg5UUZro2PRraQtr91Wu4Q=
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr565783515e9.17.1798831366631;
        Fri, 01 Jan 2027 11:22:46 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1062620485e9.5.2027.01.01.11.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:22:46 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v9 1/5] HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
Date: Fri,  1 Jan 2027 20:22:38 +0100
Message-ID: <20270101192242.191405-2-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101192242.191405-1-dmitriy.geels@gmail.com>
References: <20270101192242.191405-1-dmitriy.geels@gmail.com>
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

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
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

