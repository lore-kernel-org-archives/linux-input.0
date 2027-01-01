Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828521;
	b=onRoQZAHhTlf7yGa+SHuqOqhrTvXNIxY7f0hTaWAHHzB2FZRszCvGoLuGiCYR0TFh508
	 NIRay0mZjIewtK/q0XNMlbgySa2txyK8vel0kVqmX2EvQV5tsomGwSh8sSoOs3Mh52zmt
	 5fqj5z1SsHyv0LuSI0rIELMvObPd0Mk7wB0pkjo+wNhVLaOqP68FOb/273Zfpkg1ykHBI
	 9F48VvTRAveGcoRwmWnCeVu7QICEVm06RvFVkgoYGi0VLzYdEoqVGQxi2rA4evyvQkW7k
	 j7KLBUgN8ji2DuKjFOva0Kd6O3/LFILhF2BmI1zRqWeSho4EfW7NWPE8nzIlo+YfWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e135m14lo/OmpvX5oRM7uTRZ1PeSpvv4+Krt2+LMy5g=;
	b=TY2Mx76monSIQyk8GyPYXpteGmrywwTBTbSx5B//vREW6IACxC6T/62Qn6DPLRddgbxe
	 E7brUUmPTgmXt7eFfi32h8doIRVgtf16ikLY/76DvY3wJ3WQM1TkRNchevI6bBIXbc/ZJ
	 ywacOYZVk683/oq3f+Ra+RBVHiquMMIFEV2LyEch8ZJrHHc55Ncw/L+lvia+ZBKQaeRfi
	 4VZ73A71zdkG2WmFBhGq+YkR42cF7QUfN8eDjCCmfP1BbH149AlFDbIyLGFIB6ct9KWPa
	 y19KZcwL+VWsxOw8HEUZfrOUzaTI2kF48Q/bcoBvMH6wWDYKKHCAMtqc15xyEG136Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvPo89s6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6552A606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6552A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvPo89s6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30234535e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 10:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828520; x=1799433320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e135m14lo/OmpvX5oRM7uTRZ1PeSpvv4+Krt2+LMy5g=;
        b=VvPo89s6wECvrTo+3optpwdKdaMUq1Y8efVXf0UZr+sljz2DZ4P0M1idPANqa4fvO5
         4z9SdHaMaBIZLp701RRx4kTyFmDuRBh2C9GJU2umePyntUZ7zu82qb4UDdVg3RReUO9T
         /zzGLikH4tJ7SuZE+l1FSJL3h8BuL8SBqgNYAtSueCBr3KN2C/Wm1VMx9a6LSBzwl3DC
         dxE+qHd9Li0YlHBxiK3ZB0vlp+BxRjELQq2uAAhtrg3QVA51ILa8ZC5pxaj4lWkyxRxr
         NKAjNS/b/rTlq/zQ63DsG9RkqEijx1cAAhVII7pwaKK6NoAk/iXrsubvgcAdUxYWzOer
         zUxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828520; x=1799433320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e135m14lo/OmpvX5oRM7uTRZ1PeSpvv4+Krt2+LMy5g=;
        b=DswGRKicrsSHpE3sF0gSAAVjvYztBhPk57rWuK85J92i+ZEvEt/+b828nHr1JoL9/0
         9ndVm7TE5vTl8jh5WPjAm7bKvMkH9GMXTJWxuZ5rMG1pq1aNaKhCLGwsZ5HwcIHNl8Sk
         JAbcL2zCs82w0UNVuH1KaS/sPubDWZ3nR0lSlXxmXsCxJwUURD/J1fl1kBDHAegFpEy2
         90dmQRyPkjBpwBoSiIcq8M4uCjF1341RcPEs8KMQ2SfZEpQmBsIPPc9G+4edXUjxsVHH
         6Z+GUwQfeqqryvjPmArCAjXzjXojfWGu33T545HhKvUvclku+88FMYI678fkcGem0OkF
         LZbA==
X-Forwarded-Encrypted: i=1; AL+hErE5TaxfD2tCwE5FdKYT85rFhQi3zRy45oYfnWMsgWg7nqn0Za6YRTNGrwzNacG3Xzkad4EmlZZzD22jZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGiWEjSfn9W35FB71F0KCv15ZZtPxRdza9afZzbwtQ09JyVFssb
	q7NiH6FQBqor3ZE47MEDnjBbjUxZhtpmSdglbYqHUJWF2isWRLWM6WDn4WVL2KG37x8=
X-Gm-Gg: AZFdTZd4uRVfkSQvMaDL0qoEh74T8B0Bd/dCV6g1qjMs8VXN9JiZCdy7yoJbnT38U88
	36HglS9lc75yAaZbbihzRa0wm93vuUSU9FJZ0qBnbRGIQW1JAGJvYjosl6Bme+YkiyinX2JqYA1
	V1pbVZOPgd0h3jIhmAWuMJUMH2KMc7LFfj/x2g4QG0sZUiYZ/LuHA/BlNpDTpLqE9GxeiCWy23w
	BYFeDlwBvWvDDo6AUzg8VrDgZVw4PIl8pSHtd1jLMayqJYIh+KiKeYfgnGsWho6MwEHvnnQw34B
	SfT7F31glMBsGaKhUJjExVhBIn7HUc0Pv+wQW6nKeel7Ijt/oOrHiz42WgEF1H1PGOxVAgSGQL6
	Y5ZFthvVRTm31DmNwR4YILrxC2wooH5e17KqkTR7/BDxkDVb+4BF8FtEycFU85iP1vLYjcANnj+
	fiJnDqXagAV6NSVqM3TFs3C5f1RVAORouGXjhqUGnq2u9MlgkKSACnjzyJr7ZTMR5GQxQSC9qVO
	kdmvt9kUI4K0hcLAQlBaV3dZ974/SAF5BvN74Mwoa259oumRZU/Zec+aWvOIXIq9vywHRC/YeJq
	VcsNieUNElFEyVv8/bB2o6W/Wa9AQcOJJrKFFjVrjZOB7CDY7q4bN+kGSI7wPalRibdeAogD5qI
	GxEqwPBhltIKIkBimGoU8MQ1CSos=
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id 5b1f17b1804b1-4bdcf8c6ademr501362655e9.35.1798828519500;
        Fri, 01 Jan 2027 10:35:19 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1280600905e9.2.2027.01.01.10.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:35:19 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v8 0/5] HID: logitech-hidpp: native K400 Plus touchpad support
Date: Fri,  1 Jan 2027 19:35:12 +0100
Message-ID: <20270101183517.177324-1-dmitriy.geels@gmail.com>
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

Changes since v7:
- In patch 5, enable raw mode before registering the touchpad on first
  connection. Sashiko pointed out that an error could otherwise leave
  an unusable input device visible to userspace.
- Try to restore mouse mode on an enable timeout or registration
  failure. Keep the existing input device across wireless reconnects.
- Patches 1 through 4 are unchanged.

I tested the v8 backport on a K400 Plus (WPID 0x404d) with a Unifying
receiver on Arch Linux 7.3.11. I plugged in the receiver with the
keyboard off. When I switched it on, the touchpad registered separately
and native gestures worked. Gestures resumed after each of three
keyboard power cycles with the receiver plugged in. The keyboard
battery reported online after testing.

Stub tests exercised initial setup, protocol errors, timeouts,
registration failure, rollback, retries and reconnects. I used Codex
for implementation and testing.

v7: https://lore.kernel.org/linux-input/20270101170158.143198-1-dmitriy.geels@gmail.com/

Dmitriy Geels (5):
  HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
  HID: logitech-hidpp: skip touch reports without an available MT slot
  HID: logitech-hidpp: publish delayed input after registration
  HID: logitech-hidpp: propagate touchpad slot initialization errors
  HID: logitech-hidpp: add native touchpad support for K400 Plus

 drivers/hid/hid-logitech-hidpp.c | 268 +++++++++++++++++++++++--------
 1 file changed, 204 insertions(+), 64 deletions(-)


base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

