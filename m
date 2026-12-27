Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337895;
	b=isXeL6dfpGWqCFpe4NQVII0MV0aWJeEmk9kiNQeJ66WSx6bvIkiolL2PYF42R/0ZyJRD
	 3R6MmGtUxpG+/6RQMO+GsAWAC1PtYQCPjuid+Q+p5FfotosP+7aEdN2XhsB9yvfzCV750
	 p9B6Dx7jC/o1WUS0EdBP2ChaK8SbFA/8Gd4/jbE0H2ejocaB82+cgJKo9O5Y37qAJblAe
	 bLd/0GlB1eC5tGCZUV7ThnV5pAtREH/AAqH8wHBHkNFC4uLs1gIg7DElMQiyvWUMve23C
	 r2lGNct9hdwqWJVWZMZl2+kLFzgIwsLsOZaNMh9DHyeJL7MyHfLvPUMw7Cj875JPHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=CGQlBqQL0+NgSZjT29XKBnw3dTPO4eZFKp2Ar1r7mOc=;
	b=TYl0tBQZ1f4aNU6PeJMhEa216vVbyGmkxTlQN9eIcRTN2ZjISfKupSkg9b/oJePjUaLn
	 m8mqNnRrjbUfSPXJ202vkr9MArKYJ/Rq9qfui5DKwE14pwup3Jms7md+8rJWoefzwEXRq
	 /rSKNj/Q0TbZUqouRxDPP8J3OohPgqIhovXDJVLRuXUiUe4lRtU1VEOQi3g0LzX/A4oT7
	 AVsAL8UFwNYhJwFPFQOAhrDph8RFQ8NtrkM95rkO4yDsEF8I28YqESnonbKy29UQ63TYf
	 Xw5kvUFf5E5ec/9LRPgGwECu2Bvm/m/LeWinvaeiBqDmgi4gwdVAL+sQUEbY6zE5Ztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipon6Aw3;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69561606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69561606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipon6Aw3
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38acbc73b74so4311454eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798337895; x=1798942695; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CGQlBqQL0+NgSZjT29XKBnw3dTPO4eZFKp2Ar1r7mOc=;
        b=Ipon6Aw3mRtc5i8wirXVzNYnesJ5xK36AicVrbLwPNgNE3NlbItIXyqbHtJnKhEofm
         kFST9UZtyqMXznpsjRFpuT+bnHtbbgVbzkfWlWp/qcF6MPkynOZ9rjYpzCII6rf3rr5O
         H4MnWHpoIAhEbyV4OxTnl8T5OviMw8oN6zX/MtmW+ftNzvYP7N5NyUy6cJSoFL8CJ0nz
         ATNR9HT6foMEcml4BwU68Pi6/k0JAlwb5ma0Oz9GmEunB4ukQAZlvDB9uZjzlk3eCiCU
         1r+/t8Ytx39Di9hmM6cS5Lqxjx/bFAPGisSCMdaYe0uLl7oEjJF3MRuhHa7XjETzPFve
         lg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337895; x=1798942695;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CGQlBqQL0+NgSZjT29XKBnw3dTPO4eZFKp2Ar1r7mOc=;
        b=EunfCdYB03HfyVJbWJHL/6IoOshTLymyQm/Veq0BfbhEISzirloNM4TZws+EHond9l
         6vvPdnEiSMeMXKCjI4SPdptfgfu1YM5Go/jvHKQ20frx24HcgdYXo/IZjvmGm9+peiBw
         +rK1EjAPb/mq4/mRcj1hiTLgLgd8ucwAgznr5DFl+J/9+PaiOsIt3DRp56o1WuyGLlq2
         Bj4xyez75uIy5p0U2ISYlTXnxk0PUDzC4gT2IktAss64VJPse6KVLSI7/8lhXb8qmMRB
         po10HtXO2r0p2UY8coEB2a2FBOgFDkxt7cSlK5KoIpvuWrICgsBHRQESnF336jLgW7Cs
         mx6g==
X-Gm-Message-State: AB4q+uFISy8Gev9J90QpLArcn+JRPnUIXWtcqGRkWgGznxzAsIDNczqc
	LDaI8DPilUMR/5WsGFMvGGUISs5vXpXwKJ97805Vxr5sZ7ztKleuSYNd
X-Gm-Gg: AZFdTZdbrKdgsOtEiIn5TQcHt2Ep2BXB5ptONQc4D6YW8Yjv/MmhaOVX+xdiG+XNjQQ
	0Rurw9Pa5bkRohQOix2sC3+kq71f/aQM32qQ6KB5nOdwX3cGJPxvWqzs4lPfL+WtXIbsfpFNEuD
	Fs+unvc4GH2RG90Bu9XVe6afXM+OqnnXHEe5EYK73zOdvXZYOU85rvqAYf5j5SsjwYGDp8PdoZv
	CWGO3j/39ZeuIO6QnmaATvmbTa/3P5umdwq/zTml/6JDg/OrA5UbI2Vs1SoDptqxHy2+kOHyzj0
	vkYtY6jkhfELJZ6xEyn0FmG/7Hjq07bsVwcpj0G6hqoAUNK5NUSnzASkcVifcdPo4HzaMjFbw5u
	xsECBPqOduixpGILnruxupEtaCy+DTUz3Px03mDPume2i07azZxNzFgdMuRtyiat/JUcxbyTF6t
	V9tXDGJsmkjBxSX7eqhKZYotaUg7KlpRgT7HvpN1G0Udu/9hdv8pxtHU0aMWjfg1u1kzKsV5l7J
	vIVZw4E6/TLsPyY88z2ZiZItOu7uE1N0PL1n8iXxkdZi+oLUuKhfxujGTm/ftja+x8FJxs5XKKl
	10mQU8wENz4WSXz1rvK10NyM4dygtkxGZwiJIX2VrRfxx2qolL/GsTYiJZeOkEev782QttBmqBt
	oEqsTl8aEeR+0r/08r0ve1vd+zLYjlpKPbUY=
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr26475483eec.7.1798337894603;
        Sat, 26 Dec 2026 18:18:14 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm39265911eec.25.2026.12.26.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:18:13 -0800 (PST)
Date: Sat, 26 Dec 2026 18:18:13 -0800
Message-ID: <d96bfe3961fb556571075aa517d9dc85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Murilo Scolari <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] Input: xpad - add GameSir Tegenaria Lite support
In-Reply-To: <20261226182055.78294-1-murilo.v.scolari@gmail.com>
References: <20261226182055.78294-1-murilo.v.scolari@gmail.com>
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

Hi Murilo,

On Sat, Dec 26, 2026 at 03:20:55PM -0300, Murilo Scolari wrote:
> Add the GameSir Tegenaria Lite wired controller (0x3537:0x1093) to
> xpad_device[] and introduce FLAG_ALWAYS_POLL for devices whose firmware
> requires continuous polling of the interrupt IN endpoint.
>
> Unlike standard Xbox 360 controllers, the GameSir Tegenaria Lite firmware
> resets its USB stack and enters a disconnect/reconnect loop every ~2-3
> seconds whenever the host stops polling the interrupt IN endpoint
> (EP 2 IN). Testing with usbmon confirmed that:
> - Sending the Xbox 360 vendor init control message (bRequest 0x01,
>   wValue 0x0100) and LED output packet alone does not prevent the reset.
> - Keeping xpad->irq_in submitted continuously prevents resets even without
>   any userspace process holding the input device open.
> - Killing xpad->irq_in (as happens in xpad_close()) triggers a USB
>   disconnect ~2 seconds later.
>
> Store xpad_device[].flags directly in struct usb_xpad (converting
> delay_init to use FLAG_DELAY_INIT). When FLAG_ALWAYS_POLL is set, omit
> input_dev->open/close callbacks, start polling in xpad_init_input()
> after input_register_device() and in xpad_resume(), and stop polling in
> xpad_deinit_input() and xpad_suspend(). Also call xpad_stop_output() on
> the xpad_probe() error path before freeing the output URB.
>
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>

I went ahead and applied v3 instead. Sashiko's concerns about calling
input_event() before input_register_device() are theoretical in
practice, and I addressed them in separate input core patches so drivers
do not have to work around them.

The missing xpad_stop_output() call on the xpad_probe() error path is a
real pre-existing issue though, so feel free to send that as a separate
patch.

Thanks.

-- 
Dmitry
