Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212273;
	b=zxIYiZsT9SmkeXsPfApd0QGBVzp8Ot9NDtVQ6DUYUsDZmnkqf+C1zmPU9rCtyyQqMu/S
	 W705BbdA/8GehacY3Mhk8twxxpNujreb3UsNYZFmVFrHhl3q7l6FUMXRn/mxA1IMo5SgU
	 yRNWunBqZggtrzRO6TlKhEI/404NDsnr0m9X2KsTjK+ZddLQRbOCqayF90pXEpofEkyYt
	 bKGbQgnCL08/jgjY8kq+Goe2M2C61IYkgim4TA/4CO+0oamcxObptm+9lDAkcIS8rQBvW
	 ZNqdDHcYudIKitfo2Tco6jbYQWQbZi2p/ePYFq4zRrLrUj1mgsJhYCkecc2nNKjPlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
	b=sRxtMUBpE7nBYgC/YPKuiDqNNW2SKZUqZIUHpKsQdusUd78zdJdTz9QfyT1tFAYFKojw
	 xNgfQw/mFfQHHEJnS0EfwR1lvt+XEOsV4UMnLNM67yNZjxEtcs0TsKscUG9HZOkGwHxfZ
	 74nP2BVDSPDqSOhsF5F8iCHhCvcmfnIqyA/3rT5epXSEkKa/OfHnVwDA3m5RfL2Hw/H8x
	 vVtfQ6a9PgsknjuKodLC1WBdAZFnzmZ7/e0TvqFy5HqIewbWQ85XM0h/J7UBhHBgYL1NK
	 +ZNoYIrVj4zFh4oAOpHY6IpwPplUOMvnXA+FQacbHKaqey4zaR1DU/ko/VybT2VsAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjSHDok;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F219606A327
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 01:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F219606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjSHDok
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1825884c88.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 17:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797212272; x=1797817072; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
        b=CSjSHDokmzb1mxat2OGfgaFTIq5HaIGImUxJ5QhIugNF8+tAsYgymhznB3quh+V0tB
         XRIGk7r25M5b7KmwjiSU9ZY+i4E1+JzdX0t6XsAa+/N8vOZbF/JCbiskB1BKwPsRFIy7
         i9ZyFdShJ7klUCscOmXKcKoZENMYHflkZ8I7GfCD9+uLF2Gujjp4mm6vAzlIOsPv+HgV
         YB8YwpUeVL12kj4AzfK+UK6B+D4HAUUneEXEay34iQGDh+he7v6M0fS0DIT3fwjPb2mR
         nkUq+lYqAlPIvtT1bZQ/hpIuqUT/CCgmMHpxZMNcO0OaExaKx3byL+eVNlrRg23dafe+
         UkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212272; x=1797817072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
        b=U/YQ86pwIk+0pbsDLk8QrvDZRmD4vR4Y9rPIJO47GfnH5nCvpPRQ3jPJGLHzedya60
         6Z9qxVuBHdXaSk4FyCiVDMP1byeo1K99OofwrEF7P4E1WVsmIXO95ecT2qlGadP8r3Zs
         sJ+iX3AN4lEkZ3lzMb5/JSNnK6wDt/R3ur7GX7/oEXWIz3hLfH7sQaBlxsgPHPIdYcPU
         KSKFqaPRsGROCV9JQpqO+dm7Hoa54UEtx93wLFerSbJoV19gOgsCF70urDimrDsUvNY6
         lJXL99L9D3e0nnFbXntF/Y5a1fCcePoGQpAW/K9xuC569aRl5lIU2ZYNNeSwmdJzfEDj
         nOCg==
X-Gm-Message-State: APuU4Z9b+OpjnEFalw5yqCxNdCEMsZDZTzLgJYw1sJOwRaNUX10B3LeE
	JvhVb0jQ3ZRfOIBqOD2WbcJrrok3s6KPQYtFxitswxxMsnB7HMwQKGGq
X-Gm-Gg: AZFdTZcLSPBwAm98lExvLddzyY3r+m0b8y5QueFKnw1WwDu8BIf0tA8cyRRo+6FTn/j
	Nt9J9UqsozJreLfJZhCb9IAGUGDdcUitfIlzy07mNlPDSv4C6sxrflEinHKphEYDb0UdEuagZiN
	/wHRHFep/rQpk3gAAx9RtkHFy/ifeS0HmdyOYA4/FOhmBbso6MN3OJ/02L7TfggivnntuEuxo+h
	QPY7nmovODP2jtkSoR5OkGyIdPYHIh/viEYXpxTR0ngy8IMc64eqi1QdkhLszrw3EWT3/DZpXkN
	7WE1XwEt2S9mI/zCQRP0MKKb1sX45lKXBvMthmZqApnnOgVI/0O3Fcq02U4FV2C+Cc4TWNaRnXO
	PDZhaOBzA7lbZkd8KQ/4Q9+uHDXfpmxLo6dVDAL19CtYD0yWIrHc/M58o+BtJZuCDLR1dkmmuAe
	Yfw+fkeYmMvRiZVaVSAlwnfcAbezdaKyoaGb0KH2azG0fWg9TIY1NLM9Hx85P3kw7NlWZShjJKl
	BSDzBUtjKSFRuxHo80o97w85TX7Cz67Y/jIajLcdUthTt+4zCOOGO4IQvNtu5r7dDedShRosv+q
	L02ZqCe072VfAjhn8yTgSht7J50zujgye+h7ixGAEaY0849643A8wcKwWU4WkJFPDmYDNXRbE8Z
	IXN0OOlILHAIL+Es=
X-Received: by 2002:a05:701a:cc41:10b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b6210e8464mr4465045c88.3.1797212271998;
        Sun, 13 Dec 2026 17:37:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1877229c88.12.2026.12.13.17.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:37:50 -0800 (PST)
Date: Sun, 13 Dec 2026 17:37:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ian Rogers <irogers@google.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH] Input: ff-memless - fix 180-degree force inversion from
 s16 negation overflow
Message-ID: <ax9ISnDluovJ_0Vv@google.com>
References: <20261119170443.1513294-1-irogers@google.com>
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
Content-Disposition: inline
In-Reply-To: <20261119170443.1513294-1-irogers@google.com>

On Thu, Nov 19, 2026 at 09:04:43AM -0800, Ian Rogers wrote:
> In ml_combine_effects(), constant-force Y component calculation negates
> fixp_cos16(i) and passes it to fixp_mult(s16 a, s16 b):
> 
>   y = fixp_mult(-fixp_cos16(i), level) * gain / 0xffff;
> 
> At i = 180 degrees (direction ~ 0x8000), fixp_cos32(180) is -0x7fffffff,
> and arithmetic right shift by 16 in fixp_cos16(180) produces -0x8000
> (-32768). Negating -32768 in 32-bit int yields +32768, which overflows
> fixp_mult()'s s16 parameter a back to -32768, inverting the Y force from
> full positive (+127) to full negative (-127) right at 180 degrees.
> 
> Widen fixp_mult()'s parameters and return type from s16 to int so
> +32768 scales cleanly to +0x100 without truncation overflow.
> 
> Found by enabling Clang's -Wimplicit-int-conversion-on-negation on an
> x86_64 allyesconfig build, with AI coding assistant help to audit the
> warning and prepare the fix. Verified with a standalone C test sweeping
> 0..360 degrees and Clang build; not runtime-tested on force-feedback
> hardware.
> 
> Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
> Signed-off-by: Ian Rogers <irogers@google.com>

Applied, thank you.

-- 
Dmitry
