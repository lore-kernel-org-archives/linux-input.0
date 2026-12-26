Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292931;
	b=ZFJD/ZJxJAaod2x92qMe6fxNFLpqP1EnS+cuFCYs4vhMifK8SgvklAaLTO7Nzw1PYpaO
	 olJsm/2ZUNm7VIB8RimLhplqrYAcN1sF147GfilWVWyidF1LCeWR65kG9WywdLYwtJ3Ee
	 WKlbtZ99tIKzswfkADiCiZwwKvYDApOxeMWvOQZ2fpOVox44y5ShlnqxX73ug04z3U6mG
	 wwWywDVKbSvyA1HGy3xtg9y3IoVf5wHrD0cEl4UHi4PbAZ2qswlbLtneSno2UqHwVhAEU
	 nyUVz2R+fI0bYMoMKzmMT12ouHUwRLNnb181vGvTmLXqo6ep3ZH1NbGb0+WxepcPFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IIK+IPtHVk4iiurFjnEglTl0NIGLpuH/sYLtlxKooNs=;
	b=dY4A2rHK6YTN4YfjRq6vW7eqYnq/X9js4+sHUWqP6r9i49iUXH52i8okAT92VuUY+xkD
	 WRJ0K/J/+FJzeF/gYFGT6RyvnFKRsllgUSuOhs5acG1FI/0l6OtMG4fR0mcOrtsraHVEA
	 57ewJumbpgLXFC4ScNnfVJU79yEYV/zoej5/DwsMfPVcrLUUiC7lTPD61Gd5wWQX9O7lb
	 QARwR7CGCvIxyoQZHvYAj8YZR5G0uOeq63ab+3DDf+F01K6LDcXUPZoRG/8HoJBhrn1w1
	 j29rB6q7Qgaw307Z+orLHM13+ZJKcCnV47hXJhzq90oz9oBuiHH2Bp/eHynGSMTRCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LN/mcUXg";
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9556A606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 13:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9556A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LN/mcUXg
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c0260906so2575796e87.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 05:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292929; x=1798897729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IIK+IPtHVk4iiurFjnEglTl0NIGLpuH/sYLtlxKooNs=;
        b=LN/mcUXgFBZhCzScS7cE8gNyq88+Qa/PemYtuJ/aFPGn1XiWAkH1JEph53a4i4mVUN
         ZzT2DCUjv5PwhMCPPJLvQKSfTKp124n2cjomFVZu2dD9qSyFh513p05oyPLFpbCoP5OR
         yh9Zhrg7gPL9JCIyW9E8AxrnvTOyymPKWIzv5ZF/JQPAnHtxOu/M0PxCsoe/8ErhmuML
         sU2K20sKV7jZ2lFGnevrckQYTu2MSX6pzFOzCTR0XZy9wFmVWvjEo9CjxoX6cAq2u1cM
         Sv70GdG9WVVDm0axWjPLdECFQ/z6l6NpNcxLbHHVkDJM5DVAfrIvLhFL2P9I6r/YdqI4
         Na9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292929; x=1798897729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IIK+IPtHVk4iiurFjnEglTl0NIGLpuH/sYLtlxKooNs=;
        b=hycpcS9KldSumMjxUsaVfvDZxel1c+W4bZ1a3s/791MAzloDU1M8NiJlIjMTATRgju
         630a3ZeYqY2isqAOIKbnPa2aVdMKdNIe071AEdMz3Wf+1iEsXiUrgqVDs8+1qYlTA2hV
         A2byb9PSyM6AYvEKSUktibscxZmZAAfYFecoHmxO09kBCzhxcRwg6Mtta81IJ7n73qY/
         nyXTVMUPJQaME4tQmCXJoDA8U6y9m8Mqi5WevBCs9zM3xuASRoP3zVi/C0ZPUvE/rAg0
         T+bhGdEISRd9AlenWxFbdKmqlyect6/6UQQg9im9tc8MxY6lxOiuKxfeaCJVD2wbDP4R
         +qAw==
X-Forwarded-Encrypted: i=1; AL+hErFk3DY0rQtmc69sXvhhdq6kl78coNTry2OTXZmFGmB2gmOblWaTq2YUMhn4FfYkF+GEsOF9MzeUduzm0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkopgc8DFEfkGFWbOEY9kTBiRxAGIdteRuXFrK1ETSyFq7GiGU
	UTXDoIxn9OzD76EHZjYYq4j1tP7cDFNd1e/sdj96riQJ160/yEn4aGEaYMYG7+MpL5E=
X-Gm-Gg: AZFdTZcsoZzOf0efCtr9TLIQ/UiR15thIYIRA0p33xMwjvM3M9gvJYjiHAs5q5dfLGM
	oRpVC9Q7f4ZkTON+1NL5/FD2YW7hqyothsoxDIbVybTd0hcG0uDjg4+ZGo+OYakCaQeWBxeZjQi
	xc03l8+yxe2X3EYxRKXBVUlSVyatWJRN1xf8Xgyvy+7Xc7JAYyvTJzG4EeBLHRb/BfbPJCHigRd
	gBkS5VFHK4xUuumZMdoVuRpfqd9M7FfY3LzQxhsmAtVzVqc7n46KM8SvSfhg63P3U34qpSikrJA
	CFT9UP240c0k2Iz+CYCYIMZzfSxhPrTQsQ/gz7OoAl9mYf1vLobolMUBc2QCQ6XAdElq0Zvlfh6
	7+gYxmFDIKdBs5Dl1u1CU1AKbiTkCeue/X93lm6ObSD0qwCaaqCsw9XorBO7ZwIxZ+z6ScoGZgN
	k6DCoBaBmWLMMdB7OvTQYJykGRh57ymhdODMnh/nt7vBDzE0IIi1txlpMdp0KVFr5m7wHBLvqYs
	VwC7sbAL2V0nnAG73PkuA9cwL/kpz2N1H/DIQJY6dHz9zhwLeS/Kb58UOQxQX6Vu1mGsSKTXigo
	5sEU28cwcZ0oUqJw+XuMrc0oAM4NRegLEPzalWjUR1dkfqR9zXRp
X-Received: by 2002:a05:6512:31d0:b0:5c5:84d1:4b53 with SMTP id 2adb3069b0e04-5c5a3d0976dmr3221551e87.28.1798292928309;
        Sat, 26 Dec 2026 05:48:48 -0800 (PST)
Received: from home-pc.lan ([91.244.16.130])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c3022b8esm2144953e87.14.2026.12.26.05.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:48:47 -0800 (PST)
From: Pavel Dubrova <pashadubrova@gmail.com>
To: nathandu@outlook.com
Cc: roderick.colenbrander@sony.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	pobrn@protonmail.com,
	git@jonathandilks.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: playstation: ignore DualSense Bluetooth microphone reports
Date: Sat, 26 Dec 2026 15:48:44 +0200
Message-ID: <20261226134844.9258-1-pashadubrova@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <SY8PR01MB9299DCC08E94B1569D076B62D1432@SY8PR01MB9299.ausprd01.prod.outlook.com>
References: <SY8PR01MB9299DCC08E94B1569D076B62D1432@SY8PR01MB9299.ausprd01.prod.outlook.com>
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

Hi,

I tested v2 on Linux 7.2.14 (Arch), built out of tree, with a DualSense
(054c:0ce6, hw_version 0x00000617, fw_version 0x0110002a) connected over
Bluetooth. A script enabled the microphone through hidraw and compared
the reports in hidraw with the evdev events of the driver.

Microphone enabled for 60 seconds, controller not touched:

                                          without v2  with v2
  audio reports through hidraw                  5998     5998
  state reports through hidraw                 39183    39348
  - with the microphone muted                  39065        0
  button presses in the state reports              0        0
  button presses reported by the driver          250        0
  touches reported by the driver                5826        0
  presses of the mute button                       0        0
  changes of the microphone mute state            19        0

So without the patch the driver also takes audio for presses of the mute
button and mutes the microphone, which then stays silent most of the
time.

With v2, all buttons including mute, the D-pad, both sticks, the
triggers, the touchpad and the gyroscope in use for 60 seconds,
microphone enabled:

  audio reports through hidraw                  5997
  button presses in the state reports             50
  button presses reported by the driver           50
  presses of the mute button                      10
  changes of the microphone mute state            10

No "Unknown tag" or CRC messages were logged during the tests with v2.

Tested-by: Pavel Dubrova <pashadubrova@gmail.com>

Best regards,
Pavel
