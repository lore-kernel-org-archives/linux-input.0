Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326387;
	b=G774Kzoccfgbq8IPiMqBJlSk0wWrggwqfbbL/wWkmUDOSjKCk7+T2S4giaeNpUwgbf00
	 K74Wbq9JCv0VYww4t3xvhGqcy7M5ob9W1gPmPlGpWoKS7tMqkQXhgAZ8MicM+ZJUbytmC
	 muoj859RgGONti+LGAUQ/FXUG/q14bVyt+LPpJKqHjBTFpdREp4KKP7EB5Jn+qETl1f/U
	 L3/SIOkx3WgWvVBLnYblvhixGRLrf/p+szEkgu2ST63D+rcDHuCp5FoZ9wgqu/eHDVIau
	 MVr4AIzleG63dEwgNA8wR+wMiVmIhQ1g+mlH7C47VnJ5sNeKLLr9i7tOVC4UDIM37MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
	b=Xrt3O1dbbFG0XRu2qI4wyKE94fqfbVNLjKtaFgHHElt6Cs9ijCE00nMD5u5quweA/7G/
	 w8caoCInkQNgcA82E5Q43U2T3AOcVNLSq+2yEbU0wMBInj0o+wJlbKrAhNZHBkBjvKtGK
	 U7OV5FCa4l01CjnEmTGZaJaXi97Gy7QqXF82xJEA052toHWmkfIEZorJhnu9hOnieLKZo
	 12zOoPH4dRRCQ5cihAYf51jw2DyWeQanhP5xrTSHzImnTQGNVog9yZV9VTMhbYGhyxmzk
	 1br8eLNrwgeW7X0DU5Lb9l1xb1qH7rgKVu9oR3BGDo02L1IDm9eHLKxcmrX5MAreicw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ans8YEh7;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46935606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46935606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ans8YEh7
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5619056c88.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326386; x=1798931186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
        b=ans8YEh7IXOxxx4uoecj4CbB3g0BdvQuxj3VJeSyc1BJHuZ2OUNMXa4BhMwBrwKLhN
         azjFsqHej55PzshTaztQ6mSlI7DJlp0wikO51LTsnc4WZwKjjhLFUWgyysi1kWMekgnZ
         fTTnnwVPkxQG4/rOlEtlUGHulNQczBPZo+vpbw6hSjTOHYvBnqFgL/VZ0Rxu6pcXe6nc
         FJzjTtQwjdH3C+8LsUBDp3i2HoYFQuysbsl9rRSucvyCVX3ZnJmtj9iT3E0gNqUX3srI
         rPMolI7DSJDzbD6W5S64354eh9gZPsGlhAidcNxvdd3VZjj/Ar5b741pChlRmSA/yEUs
         90KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326386; x=1798931186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
        b=d/7b/hrKOerBlV5qBA/5YU6D0UXIH4HdLZOh2pK3uzDTj94armF/U8034wRaHfBDCe
         fe5FGO3arI1N1811R+LWm43J4VV0lQZ2105j5JdfZN8jv9ac6MFajAAE91E+iEdDfQA0
         TQ7U+H8IdtPY+0EpgCObO0rKj82T4Tu+VhnqDgj3i36TheLYXR9nD0eDMcXPCoH6RCv+
         uJd8a23lWTWYmaboVkGj2xhbfjBlpqpaVBdQhr2a4JlS+DRLSIyx4cbgp+SLl0rKIjnq
         hXv+kBahmOXjApReLWBckKfsDQ+EHgz90+QBTER2KVmmOp0M44mjs3zGdWqaMWublBPY
         yrfw==
X-Gm-Message-State: AB4q+uFI2VVxKOYP/vCB1HN5Ck1glAvwo5vsvTVQVDpD8M0HnttPStEF
	pFWYOc44CVNp0+lmNYRk7QKKOyOii3NLyQ1EstaPJaYo6PwYwv67HXO6aHaqcA==
X-Gm-Gg: AZFdTZf46HB0CREDV38ehB4Zbso66suFhhy0+oUB/+wW+XzXwPp+oi4pFeMfYP+zjDd
	09zsQEpbp5klYPS44YtsuR18jRid+uOwn5X0uW8IcgC0GKNvnl2LQt/dWbUHdDahXmRbFyj0IIz
	mMwA9nOXvOQs87n2fSAD+Nu48YFT7dHZZby4rcI+Gyi7Ol7rQrEC+OW3+14SwnQMbsxDdN60gFi
	2fI9gz2/RaGfQLgpFFPz90rIIiMEPLXsVnaDccNa1obWKCFhS+moOMlfYiK2EUDWHyMWHNe08Kt
	VSCGBsYZlIrhT4Fji0WRSIm/rohoRmybOO+pGGgnBgTCl4hLPdGNB9Ye7Ye/2l1g0G9BXL8xTFA
	wqKdyZCDcjBB7PQ9D0dqfXyw0701Lo0Ul4B6fP4VAArDenfpCUU8PKKng/o+Fb+5X6Nxy4mdIMe
	S/x8De5t9ZvFxsWKCnQXKInFtsvsyWWFC8+Az7WgyV7kiizv69FG+s7ovQY5Uj41T2sPxaOdpNw
	COGHfE5clT7ZOUokuWf7BtUkqcugPzOt0YqG0UvDyHRZ3vOniI/CpIUtkXeoeZNU8yBwzQdMXHC
	Hjuf0kd8wpTjmdDT5MYciuAGsKTOZA5ZW9WfCx4SLvjBczzaTFAuZ28Ei8GjSG7UolffR4cvRvx
	CQt9lWwdoq1h9VC2UDVS5icwbwgWiVPs4A1Iykg==
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:1005:682b with SMTP id a92af1059eb24-1c9b8375e1bmr13582788c88.7.1798326386152;
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:25 -0800 (PST)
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
Subject: [PATCH 0/4] Input: synaptics-rmi4 - F01 doze and suspend fixes
Date: Sat, 26 Dec 2026 15:06:17 -0800
Message-ID: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This series fixes a missed-tap regression on ThinkPad T490 (LEN205b,
TM3471-010) over RMI4/SMBus where writing 0 back to the F01 doze
holdoff register overwrites firmware-internal holdoff state, along with
related F01 suspend, DT property parsing, and doze configuration issues
spotted while looking into it.

Patch 1 is the minimal fix intended for stable and for-linus. The
follow-up patches are intended for next: keeping cached ctrl0 unchanged
across suspend so SMBus/HID resume does not write sleep mode during
reset, fixing syna,doze-holdoff-ms scaling and u8 clamping in OF probe,
and leaving unmodified F01 doze defaults untouched instead of reading
and rewriting them.

Naor, if you have time, I would appreciate it if you could give the
full series a spin on your T490 as well.

Thanks.

Dmitry Torokhov (4):
  Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
  Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
  Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
  Input: synaptics-rmi4 - only write configured F01 doze parameters

 drivers/input/rmi4/rmi_f01.c | 152 ++++++++++++-------------------------------
 1 file changed, 43 insertions(+), 109 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

