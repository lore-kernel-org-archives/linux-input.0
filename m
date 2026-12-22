Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907138;
	b=BKbzWFdlv2tY86mypHbRnBsGzMhBJ80Dm3iSS0hF/tSav5bVOgerDbysOi0/BjtcsAW3
	 BuxfIbOssYi3tzt6WWw1elfS4OrPPtERWgASRLthnOYBTWX1lUf4QJpHXNEj+OdJHATFK
	 JVbiop33HBCLJzFOQUeMSTC3OpkwWXzh6FhUznyAQguAEOiVWtl/jfEfRLBXQdMeJz59C
	 PpT3OsUhgfsaGcMBqvX8SmNhJLLXZFBpkB/UsNAcGUs9hFaYrN0ArgVXbUOWlxR4LNBIr
	 JTiY0WPtBfsaVdqgLNN378c+r0jVPWnP0YH1RU4/kFAbEKTidR5BPz8n+Gi++JTQvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
	b=2qp6FuPVQddjgGVpi7bX3RIGDGCMzYuxCzD0vIPqnbzX7MC2MU/yXfYaX0VHsXSHoiP/
	 5OTP+AJbZfjg90xdzj7nSkPUNURiS0a4enS23ACqpAERXO1VRObPkE84NKPYniK/4PA4d
	 CqiXCX7JCNIrf8jxzOhrKztHt1IN+NILP9ZDxZrCGcy/YJ/j2433h1gJB+DDZuJXIBLyy
	 62JhmCYDzCTg5CaxJjFafB7+kQVAjreBF+TiMiErJ5I7V0Zs7AakTv5jDvEEgEnooTe2P
	 +X9LcH4n1xjYtZ6LFMu9tQ/C2bC3HRvc8zoUD01v0LXUnC2XSPBrSOEeqFCvrJl1rsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lO6q9/xo";
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448AB606A333
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 02:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6q9/xo
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56074c14164so3634121cf.0
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 18:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907137; x=1798511937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=lO6q9/xo0Vqrw/xaUDHOZ9cMtZdYkUNWY5o4GR+1QkIIcxMeRfTve1RNX/lQnlFzd9
         wHF7qfdiVPAWlwWzsr3OVG4dZbcGp8qo46PcRSFCK0CAP2MjFy0R5UUGkF8IJXjS7CVe
         M83Z53UydJ2mkhpz2s6clQbj0sBeF3h81TdjebZySqzehygbQt7kyppKcX8xF5gyD+bR
         gIeHgKKyzHUE189ypXTaQhRQCnL7HBbbexH/QybEhd1SgkJ5wMskjVuSfmKHZzT4vBpf
         OZlThctgUfJWtDI9nyqeOhzri2r2qfZQiJQF8GD9KdgWLexokIiHphzg8va0TiOJB0I8
         bzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907137; x=1798511937;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=Fi8IKONxAa0nAlETz471flnior4ByVXB77KgFHIV0OrV8thTQ0kznGKE1oeE9Oij/m
         czAOOoW0aLKWywySjI4kJ5Bz05OLNHTTMvv9X1hstjOEcRS1Ak5GdjpXfTLISm4XdDJI
         xSkRZxJpN6BOjmIMGLe56ITOTwxvXMrNcHAvDMSLV2MtAOJHYVL4z9xr0R3bb+jSeEov
         I8niG1MKWHEy8lgoIpLBzfRTkRPP+Ii4lAr4t+el+ptQtEFO6ZFk1Ir5MBu320A7pLpv
         9KP9Ag56s5eCNwinRwYH16UoD58Jh1GWYhDzXyekqstBRUfmYh/LYuMTExewzSwcKAk9
         1HxQ==
X-Gm-Message-State: AB4q+uGlVEPF4oThXPpOkcTv9Y21lB6PKmd2zyrAyquDZbAxKGNrHobv
	kFZUP9C+/KfW+oexM5o4MFzuSkJhNSD8SvwJIssD7cGPGDRCKaye6r21
X-Gm-Gg: AZFdTZd5116dJLpVvg+4JQhACPZ7xeyFo8pwWhG91pWQX5WyLj/MyWnmP5af+q8PsBR
	UkIYI/p6I+2x3WiESSMA1ugKSgBMcEhH64z8rB+UstXcJ3BqLRb/LCXOu8o+cJyO00VTvr3nLjE
	VXbe/reRh0YD4dd1L8Q5XAORyON2xevCZHwUwrP4YtKWemYV8DX3460jK6mHo0ce3lKA66ohKwp
	6sE//3YycWpelKIr44N3jjZDYrbmHnc5Sj1zdRqgAcCAUDrDBDJNF6xk+QETWyUk9k0NhIwKdUP
	iPpwX6wC/AT+PD+Xribe4TUGPdrmf0DvKMlur9Qc0cp4EX1kBAO8JOGhI6Bx+0RU1/qB4tCgchv
	q1pv3bjk23Vc9TAUm/PU+JmquSIaOBMrGAduBpKOiPW4cvUrjlpJ+pCSlY+UIGTMV2IFDSPrp6u
	8UPezJ/R7m/drMn08435GxazVjVfjMgGSrxiYJvD8HX9Un7W9u0vCH9hPfWHk+6+8bMvXrDNlts
	CihxFhYgwAdrTNfSmdNjHIABd+ism8FqnrENTNtnz93xtQ4AEtORqda8ElR5Q9qLOfi4hMt6EVA
	59DOG+LMb+h73S7qgmtNh6ttEN8zBHBkSsLGe1bvhkceWZ7/9eeGyJJNY4CKCliWc96b6KZPhpt
	MXUyTv+b+BpJxjrK1sQK8pQEBsufdrg17YA6hWQMUHxeTgFWX8/WU+wqV7pDByMeK/OQOQpfNHQ
	==
X-Received: by 2002:a05:622b:289:20b0:560:7e30:7eb8 with SMTP id d75a77b69052e-5608f4b4707mr12240141cf.77.1797907137169;
        Mon, 21 Dec 2026 18:38:57 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm57240806d6.28.2026.12.21.18.38.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:38:56 -0800 (PST)
Message-ID: <23b857b1-a77f-4cb4-b76e-cd736de01231@gmail.com>
Date: Mon, 21 Dec 2026 21:38:55 -0500
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:17 AM, Gergo Koteles wrote:
> Add support for the I2C-connected Awinic AW86224 LRA haptic driver.

[...]
> +/*
> + * Sine wave representing the magnitude of the drive to be used.
> + * Data is encoded in two's complement.
> + *   round(84 * sin(x / 16.25))
> + */
> +static const u8 aw86224_waveform[] = {
> +	0x00, 0x05, 0x0a, 0x0f, 0x14, 0x1a, 0x1f, 0x23, 0x28, 0x2d, 0x31, 0x35,
> +	0x39, 0x3d, 0x41, 0x44, 0x47, 0x4a, 0x4c, 0x4f, 0x51, 0x52, 0x53, 0x54,
> +	0x55, 0x55, 0x55, 0x55, 0x55, 0x54, 0x52, 0x51, 0x4f, 0x4d, 0x4a, 0x47,
> +	0x44, 0x41, 0x3d, 0x3a, 0x36, 0x31, 0x2d, 0x28, 0x24, 0x1f, 0x1a, 0x15,
> +	0x10, 0x0a, 0x05, 0x00, 0xfc, 0xf6, 0xf1, 0xec, 0xe7, 0xe2, 0xdd, 0xd8,
> +	0xd4, 0xcf, 0xcb, 0xc7, 0xc3, 0xbf, 0xbc, 0xb9, 0xb6, 0xb4, 0xb1, 0xb0,
> +	0xae, 0xad, 0xac, 0xab, 0xab, 0xab, 0xab, 0xab, 0xac, 0xae, 0xaf, 0xb1,
> +	0xb3, 0xb6, 0xb8, 0xbc, 0xbf, 0xc2, 0xc6, 0xca, 0xce, 0xd3, 0xd7, 0xdc,
> +	0xe1, 0xe6, 0xeb, 0xf0, 0xf5, 0xfb
> +};
> +[...]

The best drive frequency seems device dependent, e.g. on the Moto G 
Power 2026 a 205 Hz (117-sample period) works best with the same 
aw86224.

The built in 235 Hz wave is quite weak for my device. Could this be
a devicetree property or some other configurable way?

Thanks,
Haipeng
