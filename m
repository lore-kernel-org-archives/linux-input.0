Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015904;
	b=Fd+fHnzkhpduQFGuDLtL6wwX99MmykWlVl6UwToZTTYhvYLCgUGlMJ17TQRkqCXoonew
	 dR2AO1y5pnG0JlFsGIGj09zrGXGknMfvaWAc8jWIxxEwH2id5yfyb1KfXzV9qYJBd5sQ4
	 Fa8aoAkJhJrrNgcumWUXVT2faLRxDPeIO0GwrsX2lyrRcTokMnC2PebQdqm+UtpDX7QkU
	 yaNvATuMa5RFAYz8NWbQecqIeukJc2HF9CB6kwSq+r4LmXawlTfV+2P7QIp2v4JE8M1UZ
	 GiJHIIzfsYzl8lz2myOxoQRh/6xc+jls+1PNDmM7GOLoq6kt8fhr4k59ayEa9/IecXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
	b=avUxzd0UTyyl5kVESwxdYHKBEk7AyRqVTbp5Dhmp1i+t+R9kflqKfeEsl9IPzd2kzv2H
	 mUpXtY8l2dheBD1l1FxOFMKJwsxEFGSQ5ojrK4uXmJApMPyQ6b8bSB+kLFa4d4wptX8JT
	 P+RqPmqheP86DbgXe7oF76AO4G6EdGn+2nQl5H3ygb1pmA6MC1fbhIA/1DE7ENiBho3Db
	 0gNBXMuU0EzqewtIEx8XSqUXuD26CmXfQOTtJY04Vz3IyKIv8o/jpWthu5HCVpMcNGNZ4
	 nhBQjujhn6TQY8wah4eAOKs9uST/1mNYoo/L1gDZAvZezD1/uKyakl1cVEe32/lyo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyIxFwAw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB8A606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 08:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyIxFwAw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so8479135e9.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015901; x=1798620701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
        b=IyIxFwAwigFjQgsB0HknRuOU89keEA4pTMJbjc+0yvibN58Gf+3LuGsNssdDbk80Gv
         jr/THH5wEYK1HcTj460UEUC3/caIEkcrSdCP6WMN4UDnpXK9JYoAx4D8EfoQF8pCpi6O
         T9Sk5krs5p0o6UArf9l2s78FbJbdUGErjuoVVUP3z2KCCaDl/TrRthS5EOKgWz0JZFc+
         gNMKQCKNZkjaHAqmw0QLB8GmL9ZpWyvMs4ZGiJ2Mc6vgnJNGtb9Yp3tA257ml5xV2Qjo
         hcuncjeNUy2BvzI6XB2NYVyx0G3PxcfHhkshe7r705H84zEfNmjWavA2d3AESbcxhTEN
         7quA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015901; x=1798620701;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
        b=e5jm06UtQA1d1qkLK/d4nzO9LNLqJ8D+ghUdMpUz8/5W7APV+R6mKecHyuEx474bth
         RC3ltr7KAVhEfv9A5UzkHhG6jnlK5e8s+veTHno7Nnw9m5Hd118q29BzLFIIHrQS6AtV
         MG+19trQjAbebYCgG7PoAEYZwa0EPCdfv3HiwVQ9WjZHgkxYK/qXcH9A3/SsYoDef1VI
         Kghm82emJFE1h2311M5Ak/8x6lvUA0eegFJLm2jkJcU2hKjgwfM8Zfokd/fcWMfpuFEk
         +3a0LNyARRMqZ5rwLtfnsMIp6OamZTNesyrjKc/Crc+QkcgSDb9gEi1D/Lxq/SoILQXV
         2SWA==
X-Forwarded-Encrypted: i=1; AL+hErFbLV/uboB9BQibq+OezaAJvc4dzBEAKUTgzLhYSxDiOZto5LW8Q1SgIzYGL1l8ILN8xMoWDeTVPis28g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBuRcpoG+Ycq197Fo3jisqRiXZRGcwveL5a0lv0L8U1SQgGAei
	rPJJbUC3MgKSkXPMdpDGHOCG4wyzkMk+PY+3qddxfIusYmisaut0ZIS+
X-Gm-Gg: AZFdTZcGTs6D1I9MgqVNCbBpobyZ8/U4dPkqFd3wRNgfuY4LIaeDiCN7GgXBCK9Wgoq
	V8H1LCeoC08ZUFL//ashDVc4+L9b7b0dyInhraHJTxdn24ISZYjAqGuOiM/kYywLLUxJm+5qJ7K
	zN8dWVULDjQyra//oCMKfpB7/51TFF79GwGk6aLZ5HjWLh25B7YZXJJVFJAykeUhkQvgbmuFfvf
	zB1UwW6w7ylcHfTkcDePzpJQCtlv4oM999YBzDXI3WtmB6YAnvlQsktASlET3aul9jsGiNsqjuO
	X6gFnseQj2Mc7/uwxnYPTzr9pL1mWZ25Gji5yK23N1y7HTsmxIdlNp9Sesa70niUUlHCm+VNQDi
	MptKv0hw0IRhsU8CXk8FS+g3NgTrMXgy8vDc6LXo6A9mWcNoot6C74eVhxmcXzj4SucWOom4W5z
	cd6aH+9560AyZKFuOxsLXckIaDqIzYnN29/ar08DF7Mxr575sL2wTG3i2iqMLay3Amjm6sZxO/U
	BoLSt/1AUxntw8nuysnIcGvt1tGtzTIl3ZnBQ972TozRcDLOG9qceOq3P6qpv693x5Wjuq+cMpj
	LWO+KiaJ3zrwVXgf/vJvauwDWiiZeI0Fwg/bQ0apuP8=
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr68223405e9.0.1798015901351;
        Wed, 23 Dec 2026 00:51:41 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm353984025e9.12.2026.12.23.00.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:51:41 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Wed, 23 Dec 2026 09:51:25 +0100
Message-ID: <20261223085125.22580-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173048.5572cd6d@jic23-hlaptop>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-2-igallaecus@gmail.com> <20261222173048.5572cd6d@jic23-hlaptop>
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

On Tue, 22 Dec 2026 17:30:48 +0000, Jonathan Cameron wrote:
> Any idea why they are treated differently by hid_set_field()?

My guess is that it's a historical leftover. In 2.5.4 hid_set_field()
also checked the logical range for both signed and unsigned fields.
A larger update of the USB input drivers in 2.5.5 [1] removed that
check without explaining why, leaving only the signed width check.

I put the check in hid-sensor-hub because changing hid_set_field()
could affect other callers. For example, hid-input passes LED values
from userspace unchanged and ignores the return value. If
hid_set_field() rejected a 3 for a one-bit field, the LED would keep
its previous state instead of turning on.

While looking into this I also noticed that sensor_hub_set_feature()
uses cpu_to_le32() on values that hid-core expects in native byte
order. On big-endian systems the new check would therefore validate
a different value from the one passed to hid_set_field(). I'll fix
that in a separate patch ahead of this one in v2.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git/commit/?id=d96835d3db3de50bd63fdce9c05beda41eebb9b0

Regards,
Ignacio
