Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071196;
	b=1/DdvNMgY3VY5gzDtwLy+fLM3IMx/6lDqUN3qpUNkS3lKWzsBgVXjoI6u2iZIr+ph0m6
	 8ZaIFYUbmuKDCWasOvzUsxGHyIsRAp11LTqSTAGi7bKSTa+CqDFrZWgaogBDLHHV/76z2
	 WYjYxh7POalsGxNwJKaG8706hk3/AKJsMOjhTrqMjDUR24m46UPDVv1RqRG2BfMkpnJL0
	 JcVXcOm5jsPLWy1QkMzYR5lQDQqkHOdbla2MirlmnOZfvi5XuSn1vLgeQLGeDpepfbaWa
	 1FqGV0ja2Iis9sfnp4Oe8nPUHm5Ydb24u31WqXKvZ+WQ6ERTBCGAdyICbzqhjXGoMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=NN8sq79ue36UOD6eqi8/DzWoPJ/LckUJkoPwpdWWGyw=;
	b=ky7gBvzeiRNnwVOhlVQnVpeW5H+5zN5PQftHZYQJOfIxHlNWTdkkb9ggcLEAonjEGp9K
	 xzTSXHooc4Y4FogZev1ETXEWKjeKwBtKWIIRAWArvOdbrkB2B9qvevMbzrf95WN/5MobN
	 Y9BZurJnfR1nTdNfZAyhk4edCiFmVZhh+kcJCavcf6ToJaLpnbItXL9jD8aYX4qJjNIQL
	 e8Aohjv4FFEdtuvQJpGY6Ea6s4hHOsIiTLWp3Nqw8uds70ndWLq/gDyLL5ysaA2OPeerk
	 TsD6UCazfPuNDbnmGkj/ZsW1w40uhsedBfYOGf4GzNEXNtz3c+DcoJDesOoA2l7tSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YH06g2SY;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA07606A31A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 20:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YH06g2SY
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5786e099cso10804830c88.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 12:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071195; x=1796675995; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NN8sq79ue36UOD6eqi8/DzWoPJ/LckUJkoPwpdWWGyw=;
        b=YH06g2SYnRLno5MDpMb31DeAcupMyw4WSBNt2gzf+aqWHNYv5w4uyclrPnib9AhH6s
         tppMo/TTfgx4Qi7wFORA041ciKDYO8eV3xwdKvesILQcyJQ1tplGGSsbWpnIXaiapkuP
         CGlYpuN7E+WW+5JP9RLBnhxEVj3bPMsWwXvLzsvqq9FtqbETBBmT4lX23QYEGsYoTM/m
         mvgb2PaKH9LM4/2EqrTxMizlErLkuesiGthIw0R1GjJTCekQ0ECcHcmVoLhhdQspRBeA
         Laby88Y+8WFbpmfgYzsa0J+lZxD37HTwcz/YKkjqZHoij8ArhFA7yEclUPhe7vE0udvG
         3tiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071195; x=1796675995;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NN8sq79ue36UOD6eqi8/DzWoPJ/LckUJkoPwpdWWGyw=;
        b=uQRHF2hOIxaphciwTh3zcmXilO8T4NuAx03IpjqwCTDqrk9oEeuGkOWSybTd7259eq
         o+dXKrJMUveddmabXR4ExMu8kcwojr897PPim1nDU6lsYAyimF+U1xk+imaEWj6kK3yz
         AAkufXx8rcMX3i8QRk52QSMmcFqhDyZxMi1GTmgZ49m5Q8u06eH3HHctOBiiUkybuWTb
         QlV5adlfB2/TJ/BoCMvK3WINKFGF9/cSxs0R38vGg68cws28B4Z/Zo5ujXfb8Fu8kI8f
         9nop/G9uAA4DOgmQYcURPfnbg+EEIj7V/A546b74MGWisARO5oHtgYv7B2yDSogMICH+
         FFNQ==
X-Gm-Message-State: APuU4Z8LbvNKGWO8Vwy4G7O3aPih+vT9KQkCeBlEuyrpSnPw1mfzWAEx
	opGOdHxsLY4hEg1KE6BCe9CSFjdhsl/uNyUcW3KqJAcMuySslhN5WOS1
X-Gm-Gg: AZFdTZem/w2+/Ocv1EAoVCqDgL0Jch4xtjvQ0fFrN9szomyab3zvaN3cLp2iMTDMqwR
	JwGGg4Td6lImQo8BGHrYnmhqp5T/v+xV2KJT8gVBxAI5d+sKToRuAFneBVx6egjA6hO/STA3AVF
	kguaO+mCgrSRJhX3Yk9NAmpPYQu65k7VChKpA6BAxatqZVjYLrirQ/wfxotLB4Ce16ZZhIxt272
	Y4ZnFINZvB8ANKLj/jyOXQrmNj9N6P+mVpamrR4iGDUhG5QXZOlZssWchztDvI6VTrilM7kbnZC
	GPNhfe7dAR87jyDf90eNF0eUHJh2zRsUAU2TJGEe89pYdC+3EKl2+FO8LQx8OHg4bsRIyDKx/HO
	YnFui14KE6RLA0NTAvpawx/RRwYaUs02dDgUid1gc+K8q0ivFjFiONenz+eEWZ9WAktprKqvc3K
	TSIo9tiLKjo6XRvXEwKTM/arB6R6N8KEO9IsCsK5iiYhqdC8kJ1cIo8DlLRQWEk/1/rRItaU7Yu
	70lXWtJo7Q7mMHe44SLinvGxibtMKOvC9P7mAxNLFbRD5jQ7jRyrs9oaY5V8tyVk5vtLH9daD/0
	aZodae+z31hd70ETQGkNih8lTAQ8xJIPMOk9f+lwYcy1p/j21rnm1FqBza+lup7GJKEb
X-Received: by 2002:a05:7022:3f07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b55693c483mr33693941c88.39.1796071194979;
        Mon, 30 Nov 2026 12:39:54 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm98237353c88.5.2026.11.30.12.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:39:54 -0800 (PST)
Date: Mon, 30 Nov 2026 12:39:53 -0800
Message-ID: <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] Input: keyboard: Add Nuvoton MA35D1 keypad driver
In-Reply-To: <20261113090229.32838-1-fyhsueh4linux@gmail.com>
References: <20261113084852.32727-1-fyhsueh4linux@gmail.com> <20261113090229.32838-1-fyhsueh4linux@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Feng-Yi,

On Fri, Nov 13, 2026 at 05:02:29PM +0800, Feng-Yi Hsueh wrote:
> Add support for the Nuvoton MA35D1 hardware matrix keypad
> controller.
>
> The driver handles key press and release interrupts, reports
> key events through the Linux input subsystem, and manages
> the peripheral clock during device open, close, and system
> suspend and resume.
>
> Signed-off-by: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>

Thank you for the driver, a few comments below.

...
>  obj-$(CONFIG_KEYBOARD_LPC32XX)		+= lpc32xx-keys.o
> +obj-$(CONFIG_KEYBOARD_MA35D1) 		+= ma35d1_keypad.o

Stray space before the tabs.

...
> +	int irq;
> +	bool running;	/* protected by input->mutex */
> +};

Why do we need "running"? Input core pairs open() and close() under
input->mutex on input_device_enabled() transitions, and suspend() and
resume() both check input_device_enabled() while userspace is frozen.
The only case where it makes a difference is if clk_prepare_enable()
fails on resume and a later close() or suspend() calls
ma35d1_keypad_disable() again. If that is what you are guarding against,
please add a brief comment; otherwise please drop it.

...
> +/* Release software key states when hardware scanning is stopped. */
> +static void ma35d1_keypad_release_keys(struct ma35d1_keypad *keypad)
> +{
> +	struct input_dev *input = keypad->input;
> +	unsigned int row, col, scan, code;
> +	bool reported = false;
> +
> +	for (row = 0; row < keypad->rows; row++) {
> +		for (col = 0; col < keypad->cols; col++) {
> +			scan = MATRIX_SCAN_CODE(row, col, keypad->row_shift);
> +			code = keypad->keycodes[scan];
> +			if (code == KEY_RESERVED || !test_bit(code, input->key))
> +				continue;
> +
> +			input_event(input, EV_MSC, MSC_SCAN, scan);
> +			input_report_key(input, code, 0);
> +			reported = true;
> +		}
> +	}
> +
> +	if (reported)
> +		input_sync(input);
> +}

Input core already releases pressed keys on suspend, freeze, inhibit,
and disconnect. Only plain close() does not, and scanning keycodes[]
against input->key here will emit a bogus MSC_SCAN if two matrix
positions map to the same keycode (it also checks input->key and
keycodes[] outside input->event_lock). If you want to release keys on
close, dropping the synthetic MSC_SCAN would be cleaner, or you can
just drop this helper and let input core handle it.

...
> +		while (events) {
> +			bit = __ffs(events);
> +			events &= ~BIT(bit);

Making "events" an unsigned long and using
for_each_set_bit(bit, &events, 32) would be cleaner than iterating with
__ffs() manually.

...
> +	keypad = devm_kzalloc(dev, sizeof(*keypad), GFP_KERNEL);

Please use devm_kzalloc_obj(dev, *keypad).

...
> +	keypad->clk = devm_clk_get(dev, NULL);
> +	if (IS_ERR(keypad->clk))
> +		return dev_err_probe(dev, PTR_ERR(keypad->clk),
> +				     "failed to get KPI clock\n");

Patch 1/2 adds an optional "resets" property to the binding, but the
driver does not handle it at all. Should probe acquire and deassert it
with devm_reset_control_get_optional_exclusive_deasserted(), or is there
a reason to leave reset handling out?

Thanks.

-- 
Dmitry
