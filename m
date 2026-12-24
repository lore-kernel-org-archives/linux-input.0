Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154982;
	b=h1cdWFjh3ZAcckXi3iIB3Kk7+NbazEplRQDBWoKwccn8wrS0Wi/k6xE0Vzd56r042gDL
	 KtoIBEWTMXLGhed0WV90iMBCVDdoVmZMO+m6vuqgdXvZq2tGAWSVKxrSsItNHZSiIVgo+
	 1O645IXxrEch/TY0/HtYpExl5SNtuGcliUHfPyHybumTCNmXXlaE/RRN5mQGAWBRLNmoh
	 AAiS0l4rXzY1Y5xL41vTTBOTXvYPPci3mqqeYRiTVO09wNj5wlUt8HDNDe1OUVFH2lDH3
	 BPhq1Sjw+rsHsBahLROOluXt1iCW/1m3ZYFnMKlUfbeCoSv4N5zktCYCmaWCJ+ddEjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fEQiwgEc7Gv+ZexjHtt3bLlGve9wKv6AW1DZZQiB85k=;
	b=LjxoO5lvxJ8vgiAnmJhhW9IH0Vp7VgHoD4WYpzu2986JKj8Y1Iqp3oKWvVnopXjp1rRd
	 9xaX8fYPbOEUtBC11dnFwO3eKUADnk6HThzBwN3sm2izePJT0dzG4xjAPJSq5m8BOIVls
	 4c0Gog2jy4c1EPLxSFqBrhpMTbxmeO2Mp61nmNRHA2nm6jcl5XF1YM1eRJaMQR2TU29Gj
	 CNVrN9uVXMwSOKthE23OVYY0HppnNdkK4P9fR6efON00+YvkeHste+duxNQTbpznmUysz
	 4QlhsTcef9U51lYJDiBapgQ7A85usfIJgC3zxVjOC3QIFIgiimz5EBn5ubaHrMV5QuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sku0OQwR;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A25B606A320
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 23:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A25B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sku0OQwR
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1132827f8f.3
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 15:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154980; x=1798759780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fEQiwgEc7Gv+ZexjHtt3bLlGve9wKv6AW1DZZQiB85k=;
        b=Sku0OQwRd48+Or6+NuhjypJCCY9d79by3gEfAxxu/KfJBmQzudOds6IRyAlGZjAHbG
         RK4WP6dPeBk8ww9KSF0ZrzO4UsXRoX76aCAEWkVdOdYVzFPnO3OU5ze8Qqc4ijFG97W0
         jEbdrQ4KIxjs/P5WDKrxsEAf6wv8riCZ4RJlIOeXzrm3omIAA3sOcC8mXuSZiU0GdCUB
         phuZhK95XQmUbAxXDvujILVU/BOFlhdbgl+PDH3N5iHlrfOj3ZQrt1c6K8fufqc9ccbI
         wE/4pQh0cnSfGztnpz8Mpt/B78Zc8MzGN1VU2FftfHdcfxvwE2Wf2OSwjCHyqQ8R8en5
         VXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154980; x=1798759780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEQiwgEc7Gv+ZexjHtt3bLlGve9wKv6AW1DZZQiB85k=;
        b=Qsij0P3Eq/SkMBoyLpdPTjjiMLw2m0lRQyLK4L8A1qeqHMNN46jXNrRhS5Y6XXY70D
         GMqX3Xpcgyeh6gzt5fh3wOwuXX0/GzSze1rHQOSecFTUlhZo0o9cozh3U9I1T8Sq1Qh/
         yUuTtMx1IhiNCNtQWvw+yKoSrQiR0Jcndm00u7wQjRiI3clx5FpI6rJmEpjdY7kWDMam
         C0Bmt6XoQ8SHxr0A7Hqm10iP6hxKX5sM9n3q/m6MYBRbE9+4MPUmgLmPeSOb6a67Kt6U
         6SaD1KZM307catLb5b4OqiBacvJVGZriCm55ooopAMiTljydBFkrAM+kqNeypCfqxmy5
         h78Q==
X-Forwarded-Encrypted: i=1; AL+hErH5zt+iQxwVQBeK000oren7s051SLnw1kfTyTVKMQq04ddrxF+F4FkBOsUAjNrTQP3aCYQoJqsmF7Obrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVdfQ8e8i/ztNH62wu3ZD1ivCiKNfk6EXhHUJNpRFJh2kail3h
	3wugu27nwh777Y50OCfRagj+YhdCZMS7CJbhWTvXwBcZtPY5Dd2uN8BB
X-Gm-Gg: AZFdTZcpbaaTk7f5r3FwXC/Fi3dpVIdrszAMpWhzftC7X6+pTx9LNu7vWjhIqmbbE79
	NujAmzx3gBTVHLUjhn92jayyGDLuSJqgfOfW8CAfvFYmYuenuYomE9jhl5YICQFV23vCKqzCYwc
	PKYcEj3kUXNMHG/VLtmajY0KezyFoiWm6bDL6FWa6QHfaLuu6w5hR35PjfA9ny2fTH2Mb1Lzj/9
	1IQdTie0zP/xsY9ktPuqluA+BwP+GXCubOGO6pta8adA1XWAaiPaVeY/vheFAzuaRhlUIJFwgGJ
	QUgwGv7JH5RW4rN1g2dkfW0xfyF4qC80tqi7uioixcp3IVM/22lOBP5zkQTKFVfy3M0UxO33h3v
	ZxeCm7gP3WHhQqNCsfUtL6JbyI4Kph7DqH4UZGm0aD+hAjTPmKVlP9HiATSwHM1SLcR/JdH1WvN
	91Yg2mewndKeDWxWrdywqTqM/5Xh0tbM3oC6DyXeMzkePF1MeyIXEsvUC1HGKJRvOg2f1qr7sTI
	VaNkOeB9wEYFQ7mfJkaA5wil1wi6ZI9W2Hnv3xSLCinjcOlM4xD+h562cFfbxVhHYFUdQHA2Xvv
	+/0Fd5G3sA5K86ayTFcKxWVzliBb/H1bOjbtb59EljDdcBonriwalQybL/xwrpDivxvW1jRxcvx
	gmXKscAYnqorHALbkcV9Ki/wu0Ce1J1zqbYQ=
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr17585933f8f.53.1798154979980;
        Thu, 24 Dec 2026 15:29:39 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:39 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] platform/x86: Yoga Book headset detection and haptics
Date: Fri, 25 Dec 2026 00:29:32 +0100
Message-ID: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
and actuator properties for two DRV2604 devices enumerated by ACPI.
The companion ASoC series uses the headset detector.

Please supersede v6.
https://lore.kernel.org/r/20261224213413.404893-1-mauriziocasciano7@gmail.com/

Changes since v6

- Keep the two x86-android-tablets patches unchanged.
- Track GPIO provider references by client device pointer. A new
  client can reuse the name before the old removal notification.
  The old client now drops only its own reference.
- Initialize the software node at its declaration.

I tested both series together on a YB1-X91L running a local
Linux 7.4 build. Both devices bound to the stock drv260x driver.
Before and after s2idle both reported status 0xc0 with GO clear,
rated voltage code 0x51 and overdrive clamp 0x90. The two
calibration results were unchanged across suspend.

I tested client removal, overlapping clients with the same name
and provider references with simulated devices in QEMU. I did
not repeat tactile tests with this revision or test the X91F.

Sashiko flagged issues in the previous revision. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
