Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831366;
	b=C0XbL+ioIe0+Wp9yGmflgRN8I/gdMdOi9VhSIbMfPHVzMWI5AXWqxpTiWEYv/XZaOyyK
	 77Z1HFy3ujYEqasGcnz8Clv8fDnNFd89Sz8FYFQ7VOAoBVcloVDkEsFheLlLh9mJtp1Wh
	 6p90K+SiEKmQ9Pgi8410zRzAmhjWcv1NZckOWAXxsEPxoz6129pqwBjYM6hDMS32347eX
	 46ydD09Ro3wxHc82ZXhNjeerW/aaDYzGetX2m6KjP20k7PgODncUeKzqF0GdrCzVFj8FZ
	 c2EEHp/5Alw4AvLZx64ev+FZYvMkKFIeMgO94bW1dTiHDGKXgJHF2FS21gCLk+9XJ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NxFpDoCaJr56fLf7tuYz5IsHsdtF5pOVXEhha6sXea8=;
	b=cj25fJI3eGHMJSZG9+3vwweU3L0+4yW+IUrfCvH0hidlcRsLYxes/51jCaWw4Ylged4G
	 +QBY/ZFQbYfwfie/4hgrSMwlD3x72iqcwE99lb0YD4CPjsxD0XVdVR4zvG7YEVw9LJRkc
	 ZT5aI3AamIuc7ZPrn2XaW5HjaCRUicwR76K8KWP76ft/L9hIM2chVqFEt3zV15RAblwf8
	 gab9Ifhl0AYl+zCvCKazKAr8tGx8Ou33dCIZcS2RvXuf8PolooXtiiCLyTxQUXhNt+c5y
	 5fysBY6L55K5Ke7EZDzMpMab030PTmGGnubNiql4pmSY98+SgLQQrxoqqXVHYDgAGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryjWesOZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52855606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 19:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52855606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryjWesOZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so55518105e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 11:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831365; x=1799436165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NxFpDoCaJr56fLf7tuYz5IsHsdtF5pOVXEhha6sXea8=;
        b=ryjWesOZOuQD81mhSk7aBHGavYfEqMUMNBI0sLgErqnNZz3hq1kcJ8Une3Dm17fVke
         gQneA4SKPY6IXLHbQ+0996rwF0I5jfIJk6i5sTohbCbU0LBLVj33cANa+H8W27f061f+
         gHViPYLIrbHFNfUqAtyUxe8gviK89iHjRQ1D0ARl04ca7ux3p4G0oHjjpJKa99yhqZB1
         ZwX1+KUgDcRGbcmjr8Mho9nee7i5rDDShnqpOmsnnVMd2Wdr2HzhlOvwYdeoof8AxMAi
         bgtS/5Y79EezTY+XeIpJ2iY8es993/jQAGOAGj94qu6gEABHrZfWSvJw6h0Uqb5MuF00
         XS7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831365; x=1799436165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NxFpDoCaJr56fLf7tuYz5IsHsdtF5pOVXEhha6sXea8=;
        b=BAZSdwZckQGTuVtqphp59ofUsdWhVcgUy2Lfq9ho61m3xVI1M+R2HZSddm9/Q5zoKX
         N5KG4xJMmEO1yerZ2V+mv1b5DrYCoM5L5XTPSw2mfwtTHZM9U15nYLNh0DsQ2ZtnqQqd
         Ayj4e/GdiGng3Frqv2m9MqnYmP9w/YXKlrjVMrBVsBHtajQ033X03FsDHlRzQ2F+wN3w
         Zew/WUJgLEpLk/yLi2dJ5RoTEjdbtANbwnTXb4Z3gr4ZZpcJaCc5tgKeWAv1H1lYK97J
         UNTv+SwrG/FiqKy1d2FKAkDo1wkxFoOAUsqRe1w+vTs8ryDCCML4TQvS2wfXJpe/v2zj
         MhxQ==
X-Forwarded-Encrypted: i=1; AL+hErGj3ig0Ae/SUbv6PCHJJbEtA3Y+j/KKbC0bhF37WJUjt1+QArdboI0B57wE4hiVP0fUq6OIhhxAz0repw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGq/8xiCJh9+xwI4sF2ZovlC8gzaVYHuOVWROmu8CVaUa1eryc8
	Mfp4V/VYFjKMxWiP1PX2L+Uv5tKqSHMLaQWKa9X8zRJBZy3cUfWIkLFzKWu544QEAi8=
X-Gm-Gg: AZFdTZeD1TPSPNoprZnUzO1Xdo/VIU1xY0uZD3LWULx8orskAcAXhQZZZ1kXCQq0LWI
	2oJVQD3JBpzDt6LpTA7isV0OnvgPXEePlT1uRiA0n0V6Oqi2ivi5tOY288FqJzgMOf/uhrNlLrW
	9Ea4vwcdxAkZVgr4zE2V7KsyT8Z85dVJC2vlbTOdXZDuVmMy0fjYGZWDTUKWseqs1Jhvalr8l/w
	b9EaqF/b5shw5X/fGMeQA/anRF0BiKZmXXCS2F8UwC7T49A7bM52Pf598rGo50tE4oZrYMeHvA8
	DYHhvp8y8QW2ejPrv67zCYXVx5aXRp7CVcyocVprGNC3ENuxFAMT9NtSo7Az4Dnyf0hFh7cuKJq
	qGvmTcX50GRHsaQVE/ePkVkhymQVsSb1AU18viNnJrdSEMHkQuwMk5TmCPDugCQW3KEbpl1m1Nb
	k8pNvdiWuw9NnApsWqnTVn9Eggn+mBaNPi8K30zDmP09sF7qaM4O9XysQ+lHzGAugRp4iw5ZGGo
	XpTZJCz64BLs3dJj9LlPTndDdkrac8HTuiMWRzMIJbJRRpFYxgD36u41wTYvuPlC+/+BrR6hbXG
	nJGr5SpEBFECvmKEdHeBiVmi/IyZiWiDiL7kMqopxx9YG0YdJlqNDz6603ZOnVuyPeCfbt/qV+7
	yGnm1CVwSUBBn6fE1Wx1eDrtsuoI=
X-Received: by 2002:a05:600c:3b92:b0:4bd:d10f:feee with SMTP id 5b1f17b1804b1-4bdd10fffd6mr585589645e9.31.1798831364666;
        Fri, 01 Jan 2027 11:22:44 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1062620485e9.5.2027.01.01.11.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:22:44 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v9 0/5] HID: logitech-hidpp: native K400 Plus touchpad support
Date: Fri,  1 Jan 2027 20:22:37 +0100
Message-ID: <20270101192242.191405-1-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The K400 Plus reports up to two contacts through HID++ TouchpadRawXY.
Expose a separate touchpad for userspace gesture handling and keep
the keyboard and physical buttons on the original input device.

Changes since v8:
- Add the missing Fixes tag to patch 1 for the resolution conversion.
- In patch 3, let HID core handle early M560 reports without logging
  an error or interrupting hidraw delivery. Sashiko suggested both
  changes. I checked the M560 return path with stubs only.

I tested the v8 backport on a K400 Plus (WPID 0x404d) with a Unifying
receiver on Arch Linux 7.3.11. The touchpad registered separately when
I powered on the keyboard after plugging in the receiver. Native
gestures worked and resumed after each of three keyboard power cycles.
The keyboard battery reported online after testing.

Stub tests exercised initial setup, protocol errors, timeouts,
registration failure, rollback, retries and reconnects. I used Codex
for implementation and testing.

v8: https://lore.kernel.org/linux-input/20270101183517.177324-1-dmitriy.geels@gmail.com/

Dmitriy Geels (5):
  HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
  HID: logitech-hidpp: skip touch reports without an available MT slot
  HID: logitech-hidpp: publish delayed input after registration
  HID: logitech-hidpp: propagate touchpad slot initialization errors
  HID: logitech-hidpp: add native touchpad support for K400 Plus

 drivers/hid/hid-logitech-hidpp.c | 272 +++++++++++++++++++++++--------
 1 file changed, 205 insertions(+), 67 deletions(-)


base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

