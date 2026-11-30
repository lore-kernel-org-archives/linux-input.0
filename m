Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060759;
	b=Extx+3h49RaBsKBAI+XA/85NRZecYp5E6ILauZYeCnISGZNsz3Ug3RaoCWkDHzP8vKJl
	 KqONUcpHJGUlW55W8KCJsPB01zsOp2h73No/u31fLeGPoP7m7hdFBbOROewQ3oM0wTa4Q
	 0MXz0nPddKyBPNGP4MuELZsydo3G2CNxZHQvjdu2iYro6yf+soDh1c1exxb4neljGtyoD
	 KQgeAuu8VAqxrRFX4Ar3F0S3/LFvCt/4812en6k7St62YrodnAtqHa/ND4peIEEPLpIsn
	 hq0dT2iVmCj6lPqGKlBPVYrkamGEfMHwP0v0CmHhJIAXf54Mv5qeD8mauEegV7RFLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=yAUyw4NvS5CQVCrDsoF6Lj1X9loTx6D/HKw/2nvhAxI=;
	b=3wn/pQWEhie5Cn3WMazANVoIjTONO2bLHLBIk2oFli6TyMPV5oIVNBhKawAF7+OEd2+g
	 yU8zBpEl+JgTE/ovRs13nc6kK9EUlJEJWrQwj21uWmjj2q2Bv+kHL/psk10SAOfdnM4wJ
	 5rzqUTvDp9tqFVYGEU5xU0BxmbpQdHFnAzoIZ6EFssSH/cWfeEsu++cx4f7MpW0I+bea6
	 bohGsMwnsKOcYM3GXHlfrfZALvVudIpDewvkLtVFBqRsDv3yqrCrRQce9hblAJZPUWuyb
	 yqkoNuih9coiTr1fhrAOSLf1yDwytrlrhPemubULQcRFg1azHVm+nv2hAPoLbkkhxSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="aUnpV/0o";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B052606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 17:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B052606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aUnpV/0o
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9495f083657so1149805685a.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 09:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1796060757; x=1796665557; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAUyw4NvS5CQVCrDsoF6Lj1X9loTx6D/HKw/2nvhAxI=;
        b=aUnpV/0oR6mPxxzuk5ZYya6gmVNIKo8E9IvMl7CTE6tB++7+k3en0YO4JcnUQz2GuC
         KGhGPV8dtmyCOeNhqIR1EnEJYKbhdfQrn9yGmJzr83LzTV+8nXBeZh0yse3CdhZoGHHu
         8IC4SVuD0bpPgqhMX3yuOtJMYoFoaGtBTZvEo9/ez8ET+LxkutaMxQYnSagNSZqRQ4La
         sTdS6GlXrsxqAkSLfvfbD0DDL1hZlmP0WIDKswvyu+aT+yoHWuUGlxE3sQDLoLE8NHZZ
         tgSHRgku18UgqdG5GTHrZMfpv/U8ZnSfdclrvQSAYgE1RpNMlCiLp3rRJJVNvbf5nTC6
         oDpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060757; x=1796665557;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAUyw4NvS5CQVCrDsoF6Lj1X9loTx6D/HKw/2nvhAxI=;
        b=JyyYcNsHwBbVqh+7xGMXSPvhfQ5DTKaJcLWgg6SPCM9Lr4Xht6MIc8T3G6Gtk98liw
         lB/FGlQ/W9Oykh5iTY73RN+nzCirEmEp/I8mjIX3gXdwsofOgRJHcBPlz1DplEpEZjWJ
         7GkISazGsr1N3qhx/i3XKHiS/JLLCSjHSp+nkmJ2TqBLCR6Tj5vmZwglC5fOwFa0oli+
         LsSiyfLW/Pw9ZahnjgsXGXTT0lUZxAHQ/4D1tQ/zzf4lF0HujoJpL95VzP3BfWEQ+8ZW
         k8ZK11bL9H+TW21hStfWzdvkt6ZtfMSiOgpbcI8x0/bNjv9gOOmD5EEembz24Q44cMZa
         WV8g==
X-Forwarded-Encrypted: i=1; AL+hErHmwKWvYN67RZKeYg2YmaTybMCTDxdSU8QFF+Az8KnN9G9Sm7Z+gS6FbnJhcAxdbXVriScfV02zWlVVZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2R+yhSkFPYzFhQyTl0aCU3itBS3OkQIWLEtg7val7jxITeFwC
	Ue5cxf9dR4DVNfvuV0P/9ERlDXA/lmdbHxthIRwX9lko7j/GwAvk4Jiq6qk1lb9Grm0=
X-Gm-Gg: AZFdTZf2qqkwKiYVxM9ZLZQFTb9wjr3ARdh1IxUJhs+Z2BkNZhIoROaDD0W28kbEiCu
	LIgsiYtE7Ysgwpl+YnoSYh7FG6w7szkKOkRjxC+17A/1TSyWPLvEmhP3C19i1PXsZKptlwBrxn5
	Es41nl/cKctsSUybghp8PTzv7b9R3jQiJ/p0HQnjeoSH+L7SJxECuxxZGUEJlOB1s2BkYOXAHU/
	hpTbhpbv/nOP8N3ZGG7D67kH5S+uiAR4S5AabS3pdxTPQxzBOTPB/C80mN+sprol8akg2l+mzEs
	uujyxZIXV5YsMVi0zJUqB5ju4Y0bBAL+wcZXJfrQGwVfGxLYz+S4Fc+C3orLv6iyp3wfxi4LxG9
	XkhGy6jl81rp3TZvgEt55YVOBU+nwwepYqlEbVbgsGlFXYhmBLu3djCcvwgiQ79ZKqXCrcl9dAM
	6FNRjGV1knO+vZRjEUhvFaZfVs6jCn45d91eB2AJ4wCvt+Q5H4AgTulMsPlLwpTAB1P12ubG9B5
	qMZ7g+V2IkgPpabjXYLNakPporb3JBNCofr3gL5KA0F6fnJYGCS8SIu8RP7lxJSSYiCCtDIQb9y
	g1FV7/EjvyOWXqkugYsgWZpsX6kAwubr/tdyKhGMcAscmhN+OsxHErFhPzNugQ==
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr6203182385a.47.1796060756701;
        Mon, 30 Nov 2026 09:45:56 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949caf98d34sm2378758185a.2.2026.11.30.09.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:45:56 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com> <179597320466.39.13133294134105261462@rizvi.nu> <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com> <179597990855.41.2142056846322501706@rizvi.nu> <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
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
Date: Mon, 30 Nov 2026 12:45:55 -0500
Message-ID: <179606075544.1070896.11410129502695294348@rizvi.nu>

On Mon, 2026-11-30 at 05:07 -0800, Srinivas Pandruvada wrote:
> I think I want to fix by setting report interval rather than ignoring
> that sensor. Try the attached.

Tested on the HP 8EA2 (Chicony 04F2:B872) against 7.2.15:

- Initial HID-SENSOR-200011.6.auto sampling frequency: 0.000100 Hz.
- First read of in_proximity0_raw returned 0 in 9560 ms (runtime_status
  transitioned to active, no hung task, no runtime PM underflow).
- Two concurrent reads of in_proximity0_raw both returned 0 cleanly in
  10237 ms with no D-state block.
- After runtime autosuspend (4 s idle -> suspended), a subsequent read
  returned 0 in 9303 ms and in_proximity0_sampling_frequency updated
  from 0.000100 Hz to 0.500000 Hz (2000 ms).
- The working sensors (HID-SENSOR-200011.3.auto 10 Hz prox and
  HID-SENSOR-200041.4.auto 10 Hz ALS) continued reading normally, and
  module unload/reload completed cleanly.

One small observation: in_proximity0_sampling_frequency still read
0.000100 Hz immediately after the first read and only switched to
0.500000 Hz after the post-autosuspend power-on (likely because
hid_sensor_limit_poll_value() runs before power_state/report_state are
written on the first D0 transition). Either way, the sleep was bounded
at 4 s from the very first read and the hang is completely gone.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Thanks,
Shan
