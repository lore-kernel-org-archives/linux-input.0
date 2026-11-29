Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973287;
	b=1uWPn7w6oKemRy9W9KH+Mii3QHDkHOJ4KexrrgGaU5qjUxxSG8pGcERmo3ZyeGuPopNV
	 4kOQL5Uv/lxIGAhGlDSoYoqPk32B7wbbvn1ygJ4dL+9yUsRvrzOW9idZtoSgT8o8iGnon
	 r0RgJQObedD1XcVQPwvQ1c9FsPYyB2qpFyEZEISOtpiO5xEB5YGomSsFx3BbnrW0p9xAq
	 QWc5khqiVPPZWD2EDgqgK8MVjZ6hdzHD1gik0ySxDmyYenH03ER/wEwC6JZYVw5yWP/Lt
	 5jsKjUe0dHT1RCPlGp3xVfbD4G1bbT6GUj7xIZhKkLmZZQ0x9Q+AgS997F3OHGcJhGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gbWR7jXNQ4d3GYAQCKGIUrnPg3pxHdoA+z5TD1Bg/GA=;
	b=4fKmC5HBSf3QVQnyA9HO8cJusASLVDMhyVIqsg1xzrkySX1p2AbV+aH7fig9oxn+WGOR
	 yV7t1HQPLZIVosvRVum1sJ3QcLn2omiLLsvLBgUTTBGaNhYhxTTY9fnoQ/XCajCOxCQMm
	 k6q0ytqqw24+vCoi06Cu7J8Uku8Pnb5RI0yNbwqHsjSqRNYh9UEnIQ04a0yLHMD4sDR86
	 qjdhEXt9MyZqhCdam7WSWgPWkauk5WQOLTT9iTm7lQeis06n4GiJPJWP6Z5XHBwMBtmZa
	 0vMJ2PF/IsUrouuTNBWvVKYH1CHAqdaysDgKZSFPbeSi7IMUUMFH7WY42Pt1FzdpHQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JkmGXBYE;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B879B606A31C
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B879B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JkmGXBYE
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961bfe1a0so608128585a.3
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795973284; x=1796578084; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbWR7jXNQ4d3GYAQCKGIUrnPg3pxHdoA+z5TD1Bg/GA=;
        b=JkmGXBYE16TyD6KOzJ/ycXbePGcEpFGD1k8/fglSPU6pqoS3ETvtQ7wsIFEXwLMDqL
         /1VbtFl45+nhsjoEIlMjMVbCwX1NAXBQdTF82bamtPuksqTbl4QbGG82ZeFR3u+tXe/J
         gvaO1rEQIuj/vnK8v4iaB4k/T/nv96FDUEGDkAcDrWVfkqog2hlfC7/HejTSmPGS9SxO
         BF3h7Jg9QUFLgza3AKLe/M6pQ79noXEqRoj1rsAqsKi9WcIDGgSVU4NcBzFL0AwLMAKV
         gk0Au7HV1e7WDeuDzpWh+GfJN5chLvFkEQqTP0hMKChCuojzbUO8JAkAVps5o4j0JrN8
         9hSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973284; x=1796578084;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbWR7jXNQ4d3GYAQCKGIUrnPg3pxHdoA+z5TD1Bg/GA=;
        b=aF9dxTgfWfNrHJMx0TWMTa7SwmLPR7VB6nDUxheI+TE0TTvddWheZQGkcano+SJvf6
         P32MzxOOFyoyDtdwRNzQrs6TsQk4XBRccyllhkgvgN68L/ytLoDzCojH4dge0c04tNGw
         UHjOExhMkKaGCoPylJQeT1SGwxT4jYVmTQmHBeLaytVFdHk44muw+EFwO1JgdKrJ6EBD
         0ACOZupOP/1Kqajp5oYzwnWJ0dNOooDXqNMP4JHfSVsT1rI9o+rjCNAUsrZHwP9fnz2z
         cdPconTlZKfk8u+tPurg/btDgliQX9p1efSG0uk4LTDsRv3h82q6vBmEjiK0HkC5EXVM
         oNQA==
X-Forwarded-Encrypted: i=1; AL+hErEJKmq30DnjUOuB4XKFeAlN6KBjStFRqCbNyrCbtBK1Xkb2/KixcMZgnfdbmnWVwlisuQf6h1pY/FdjFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9a2uNm4cBxXxhG5+dwOMbTC/6PNeM3xKQyWzsclU7C0BFMDhb3
	0ocyqFoMXAhLANYYmbQnubtaaE+X2r7LRQpvLMxUnGfqwAu6oWqnVdWKPaz48vtVb3A=
X-Gm-Gg: AZFdTZdo0bSoAnJpMMeWKGDG8H7aCSv56Je25wMRjo6vicO4H0eGnr9hIyLJFHXL73i
	C+YcZGw/03JGYDAo2TtuPHDLI8JsOKpWQmqwMsob3CQdFak39pCkbAmeq79b5tn/drdL0N3wHG6
	xncb/HCcQWvctrcjXEN1/hciPCNzucsjN8JibmaAEbQOiQVF3wPXThSJGR6Y+3IT2J9aGk16fRp
	PbhtnY2HCvk3Ov/g38CsZY2DxCCIYa52DXFHdzrfSTRmFaDdMrv8AuVwLnSrlh4ijGd2rvM8JLV
	a/FbEYCywwhYbYWYKoQ2ctoX2ih21LZPmiFUk+AaY536LCoEHrYE6Eky9E6VOwTeFXsD3XDIC1A
	gDcKFLVf6bjnLfaCn8fK8BgNOE6gcE2UiyHX+cMARre3CEjUuzeDJ7X6K5q/1SHcZ9m+pJMoxgY
	gMjKefHtciR32GjA8c0iQ8khlCOcB9X5yv/fQ4FaIZWLmq+bmTtbaGfUsD9Q/bdNqMMiqcGY0oN
	F8rjDknmK4k1kHwWSV9IiFb7gBSnIuW30TFSDnesbl9PFHFpD+a2qa3lSmmTmcyswliEUNeQIII
	CopslS/P6TbrslOSvoQ4qPPOUUxjqWZTsUeCztI2iFsU5lcxqJvGDtCl56bnBg==
X-Received: by 2002:a05:620a:538c:20b0:949:c271:8a93 with SMTP id af79cd13be357-949c2718c9bmr4145448185a.27.1795973284308;
        Sun, 29 Nov 2026 09:28:04 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2350946185a.35.2026.11.29.09.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:28:03 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
Date: Sun, 29 Nov 2026 12:26:44 -0500
Message-ID: <179597320466.39.13133294134105261462@rizvi.nu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-11-29 at 06:37 -0800, Srinivas Pandruvada wrote:
> Try this:
>
> Replace:
>     if (state && poll_value)
>         msleep_interruptible(poll_value * 2);
>
> with
>
> if (state && poll_value > 0) {
> 	unsigned long max_sleep_ms = 120 * MSEC_PER_SEC;
> 	unsigned long sleep_ms;
>
> 	if (IS_ENABLED(CONFIG_DETECT_HUNG_TASK) &&
> 	    CONFIG_DEFAULT_HUNG_TASK_TIMEOUT > 0)
> 		max_sleep_ms = CONFIG_DEFAULT_HUNG_TASK_TIMEOUT *
> MSEC_PER_SEC;
>
> 	if (poll_value * 2 > max_sleep_ms)
> 		return -EIO;
>
> 	sleep_ms = min_t(u64, (u64)poll_value * 2, max_sleep_ms);
> 	msleep_interruptible(sleep_ms);
> }

Thanks for the quick reply!

I built and tested this on the HP 8EA2 laptop (with (u64)poll_value * 2
in the if condition as well, since poll_value is s32 and REPORT_ID 17
declares max=2147483647, so s32 * 2 could overflow).

Good news:
- The multi-hour stall and rpm_resume() D-state hang on
  HID-SENSOR-200011.6.auto are gone, and the working 10 Hz proximity
  sensor (HID-SENSOR-200011.3.auto) and ALS (HID-SENSOR-200041.4.auto)
  continue to work normally.

However, testing turned up a side effect from returning -EIO inside
_hid_sensor_power_state():

Every read of HID-SENSOR-200011.6.auto now triggers a runtime PM
underflow in dmesg:

  hid_sensor_prox HID-SENSOR-200011.6.auto: Runtime PM usage count underflow!

Tracing why:
1. drivers/iio/light/hid-sensor-prox.c:prox_read_raw() (lines 93, 103)
   calls hid_sensor_power_state(..., true) without checking the return
   value, proceeds into sensor_hub_input_attr_get_raw_value() (~5s sync
   timeout -> returns 0), and then unconditionally calls
   hid_sensor_power_state(..., false). Because
   pm_runtime_resume_and_get() already dropped the usage count on -EIO,
   the paired pm_runtime_put_autosuspend() underflows on every read.
2. Returning -EIO at line 146 also runs after sensor_hub_device_open(),
   atomic_inc(&st->data_ready), powering the sensor to D0/ALL_EVENTS,
   and atomic_inc(&st->user_requested_state) in hid_sensor_power_state()
   without unwinding them on the error path (affecting callers like
   buffer_postenable() that do check the return value), and latches
   dev->power.runtime_error = -EIO.

Two small additional notes:
- Capping sleep_ms to CONFIG_DEFAULT_HUNG_TASK_TIMEOUT (120s) could
  still let a concurrent reader in rpm_resume() trip the 120s hung-task
  warning if a device reports e.g. poll_value = 60000 ms; capping lower
  (or returning 0 after a smaller clamped sleep, e.g. a few seconds)
  would avoid both the hung-task warning and the -EIO unwind/underflow
  issues above.
- While unloading the unpatched stock module before this test,
  modprobe -r hid_sensor_prox also hit the same multi-hour
  msleep_interruptible() stall via __device_release_driver() ->
  pm_runtime_get_sync() -> hid_sensor_runtime_resume() once runtime PM
  had previously been enabled on HID-SENSOR-200011.6.auto (woken by
  SIGINT).

Would you prefer:
(a) clamping the sleep in _hid_sensor_power_state() and returning 0
    (no runtime PM error/underflow, e.g. capping at a few seconds or
    half of hung_task timeout), or
(b) keeping the -EIO rejection, checking poll_value before
    sensor_hub_device_open() (and decrementing user_requested_state on
    failure), plus checking hid_sensor_power_state() return values in
    hid-sensor-prox (and other hid-sensor-* callers)?

Happy to test either approach on this hardware and send a patch if you'd
like.

Thanks,
Shan Rizvi
