Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017370;
	b=EAG+deaTIkL0yyOLeCyMlnAYP0JX/HZ78p8W8AIZ3Vr/2Mt6AB7v2arYNuN+kzXOlLXW
	 OmQrELcZNbCR/p8eZw75bEUOStquG+vRBSVTWIMigWdXH1LFEN5PD2uQEnHGLLCHG+pKG
	 9k3fIz7p6Rn1jrW4CDw2sPI6BCJlXRDpsXLz6QUfJG0BSKJs7pl6YV2ToKdQ4DTUZkmds
	 g6mubCa6Q8NYaj9E0SCdTRzlVFiQEdQKc+5hjc3RfyLIEAnxOl+fEwGSnrs+m/amvRsda
	 7zatOIzjLtUj0onYYt/5m+eNiqQdA9om3lliGs8fTV5wW6eDnnZLjhDrHKKKw5ajRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VDSGzzgwW7YchRW+C2iFlFN6HVSOYh6HzdRaCNUh5V4=;
	b=PT8TSFLPzDnMxB61sCqwRcKaYiKbgRWqjE727URGfu8R+KgtttbRbblib44VdH4QuuGN
	 0TfDNa6yX8gkRbdRZ6vNAhZ5gs26Lr4lTxWMupJp0Drk9yMHm5c7wZVcwVwY03pGOag48
	 d2i0eItLMJHI4+GVNs9HLnNtEJ0QVqwKT/305WymFK2Cr4Hn+5VeOOMDOSgfX1ltyDfhw
	 LzuFxFWhUl+RDthHDvUsJDQozn5JD+Z3MKEXbuVhnO/hXIm6LC4ZC5MGZ0VKSp5m7ytLm
	 5+Fw3YJ46toHtw+zRUMzLjW6yWizesftkDFJiIheA68ppOQsBMCpHRzbauObXsGJVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhTzZbWM;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F491606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F491606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhTzZbWM
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so4093296a91.3
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017370; x=1796622170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDSGzzgwW7YchRW+C2iFlFN6HVSOYh6HzdRaCNUh5V4=;
        b=GhTzZbWMd8JJ+sYJAOKEmHq143WCWs2atRK7YG45z4/RiBuAOkTx97toVzYplFO+fm
         FimwoXnMrolSsMyyMQTaob2u0fnik2Rib940UcMjGgtUDe4RtX9Z01MoUBoLvUNdBRFG
         vw8V+GfJLOoAk8U5tF71+SL6wQKUDGYqUDWBr/ZzKL4ttXjon9EtUS3o5+uwchFJ4xXZ
         J3Wuhh2Qp6IQ+lcwVhqi6AKlRnXEmLQGyCOAqgqQ0Dq9jgxW1V6oEYXvjyR+xD2EaU3M
         6vFB2L8wZcg+/S1QRenCjroq5WNVnQL6fg8iBS1lHhut3zds7pa/+bAG/YgXAX2bKKHz
         jFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017370; x=1796622170;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDSGzzgwW7YchRW+C2iFlFN6HVSOYh6HzdRaCNUh5V4=;
        b=dhPjfA5GnD20AtF5Qh/JIMrBjOGk4/HtU5NE6eSTZ/FPNBOExGUcLs1AE5YtkU2J7O
         ZpXM7KFbtpzKgcXgwCO5KHXCnZAKqXlXkiM1gWpRTkSp8EmoEPHOIAujAS+K4fwzcbXw
         73GUltss4CEbJCPvaFIjU3A0vGZ6WHHvvAQIqB5pBdr1JrM9GGrGhXAjSfCDi1O0lJQS
         nvq2w482MyJFyRcNyx4rg/9vZCsjC8L928c39NJLAlndryB8utjGIttY1b7ao5X9FMLJ
         eOxd5dCupzQjQbI9DHSngc2stGpjij0fHa4gnXIWlgwal21BDkP92tCsGJQliY1f2+AL
         ucog==
X-Gm-Message-State: APuU4Z++bji6chFYOEmXbnNAl9SqGYq/F5IZLPJH/OjQWxJ+iVVd+sAm
	gGaQu0oojXBVo3EXwPFlzAkXTfjFaTyHLr03Hkc/BriCLOE52M5uNp+RaOJxBA==
X-Gm-Gg: AZFdTZdl/w95dhZHJXXgzBS5C6fQMPCTj9Ye7tDRBFXGn8tv7TsQcVmfWhy4myB8QyH
	5Bo4H+p0q8gN6Z2ygehDAoq0e9sLp5ale+l+/F6BQcjCfingJiYgOshcaamrHM5NSbEdvtL9YP6
	B9Dp+AHYzrPbfLUgUSd6K+msnJdgE28t4692fQgz4oK7BsBxXFQ5pWj54enmBaLl/FbQjJxe0os
	nfTvcw3Mz46XVIle/hGXe0CIrNbjTXVNDfWNbKVL4Kcq3V4HbXl3Eit4l2Fjm43No9WBHCDjVhJ
	FWdF6bIwAyPsORHJ9g3R/S8n5LH/UX0rEzIVdHwN4SKCKwPdk/hyMtZkF6xZYG7GkiPx8NEb7I0
	ItHggXEITYT+m3Zo6SoeO5LgC52FAgscOaf7wfkiKFRxylz9dG30YRmlq+9BHGEaBnHDDA52BXo
	4QBAGqgbp1o+TOUr0kfkD8z6JhCchoCNF3nAUS4WzbUdBs/lfo7l1X0f/KDdB4nQ0fnF9vsx+SE
	ORAqmu+jyHpEOiHKCeeqmy+HMbvvKWsN/5CskBVHei7ubDjQp7usNQmrM60jSaifNGSVticcVA8
	NVDGRvA/kV2a6sXwGjg3Zy/Tz4j9qPoNjxXWmj+k7oqq6MQ+Iy3W0necG8aTRwwG9jGxrmNi+N/
	mxQIBtRI2w2hNa9M2
X-Received: by 2002:a17:90b:5303:b0:3b4:41a8:7850 with SMTP id 98e67ed59e1d1-3b441a87c7bmr28016989a91.6.1796017369732;
        Sun, 29 Nov 2026 21:42:49 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:49 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/8] Input: adi - bounds checking fixes and driver cleanups
Date: Sun, 29 Nov 2026 21:42:37 -0800
Message-ID: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

This series fixes packet bounds checking and ID packet validation in the
Logitech ADI joystick driver, followed by a few follow-up cleanups.

The first three patches fix the off-by-one packet buffer write in
adi_read_packet(), bound the two-stream merge in adi_move_bits(), and
consolidate the parallel model tables into a descriptor array so
adi_id_decode() can reject underflowing or out-of-range axis, pad, and
button counts. The remaining patches switch to explicit fixed-width types
and const tables, simplify device name formatting by dropping the
temporary buffer and dynamic format string, convert remaining warnings to
dev_warn(), adopt BIT() and GENMASK() for bitmasks and bit checks, and
clean up coding style across the driver.

Thanks.

Dmitry Torokhov (8):
  Input: adi - fix out-of-bounds write in adi_read_packet()
  Input: adi - bound two-stream packet merge in adi_move_bits()
  Input: adi - validate ID packet axis and button counts
  Input: adi - use explicit fixed-width types and const tables
  Input: adi - simplify device name formatting
  Input: adi - use dev_warn() in adi_id_decode()
  Input: adi - use BIT() and GENMASK() for bitmasks and bit checks
  Input: adi - clean up formatting

 drivers/input/joystick/adi.c | 301 +++++++++++++++++++++++++----------
 1 file changed, 214 insertions(+), 87 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

