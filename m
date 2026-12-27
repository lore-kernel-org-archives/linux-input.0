Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332199;
	b=hoeBK3Zr6euy+Xv4nFCj6tgZu6ct7AK+DOrdOaxbVspa0SOGpXfSUiVgccDGEbaHQGCF
	 qWWXPFfo3bbhPx4jk1hO1dnQJtR01H9rmrwul15mZE9lc94NYXCNB5C3e/7dA+NXz1tmK
	 ZOcxfByp3R0yikv9C17qI7YkQP73i3h1rHbuws/0XENqp1SbrU1tTDc8Gej7IpAyXNOsf
	 mN9mGl/QjiatwUcbO7IDNDZa7giioeFTuOPdk5PWj+AIkdpcmIfgpLO6u0fIZW9W7nHB9
	 ZZawkBlGUnT/Y6JLUbcnTWt5cqiL/80DYAOpm1eYrM9NJbjRcPMNsjtVjSvEc6p9T+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=zBdz4qJuMTr7pe9wOpp1tY7pGdxWdU3/t2jg/yGBZEM=;
	b=jEMoNJOsNP1bLwvBUdL96l4C2+yoO4AvBoSQ2Br0lPNH17uVfHE/tF/An5wUQt37Mxyc
	 gfy6b4H7IUBbe1Dr+6w6jaYZOsweJCS+RfZPgpmI0/zr7dDS81jiH9PWpTKEe5FGme55y
	 QbBfD6SqHoYF963JpjeD9DZPVd87CbqVyOP6HsPHXvyg3WOO6tZoDhSQoq0/P8Rk4lwcB
	 rSdrbkVp0CX3gZpLDE3N/CHkXTEKzbM0gEwL5rTV5NAr06BRX8cJianWl3bdywKHtV70c
	 rCzXvbUNqGockyS8E0CUP/cfCLUyWA96Cy6TPFWO3+/QbzU7E+No4amqqwgIvE1O/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL3X2Vgd;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8032C606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 00:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8032C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL3X2Vgd
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so2507713c88.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 16:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332198; x=1798936998; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBdz4qJuMTr7pe9wOpp1tY7pGdxWdU3/t2jg/yGBZEM=;
        b=WL3X2VgdLuzVslbuk4WNIG6NteN6b6sUAt+EgdroN7FsRycRFlEmplWewkzoFK7LHl
         Us6oxaCEVSKQ4sIrmhbjd9Hl1c+kKNc3FU6sVFefGaTBH+ejBSlv/ZXEoqFJlMnQC47f
         5bFinJm7VUmDtlmtBSsrdYPZEObwSVYRCNMYo7LVTu1wkCLopUwGqiXpDZjKltN2exqb
         OgFCZ3Jw7kUJtnEbwOOfZPpT8Gnod1QPtrCdRRnR1qNl7RM3SSDUdYBaY3JX4HwfXG+h
         U4WK/NQkaLdWJbiLlOB9REadZv4uy8Mlt3rNIkfIeS2DmrnjuCT3T5cBB6KdPfb8gO4q
         ZKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332198; x=1798936998;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zBdz4qJuMTr7pe9wOpp1tY7pGdxWdU3/t2jg/yGBZEM=;
        b=ibrmCpM/Xlc4+OJMtvfEL6tqCGy944dGCfBYDJLsRl7mwNzsFjTSVg9Iyv3DuAHSSv
         6t3puIsQU87AGjPLH2TIQjEk6QEit5fmof9HsviwPRBryANK01q3onXcYtHgokz0Rg8r
         Py0UadN3zSt5xURD6zcVaxjadobMPSmGxmK+7OKIfj93u2fc5kIEPSqebDeU+yUG5bOm
         eA4NUd5l3L0LFO8akP9YojXw+o1E8MOKB8KCd2XaNEu44ZUEpOYKBiHkjcgkti23ks6N
         7wQzZ2CNNFG713wMsEqFni34H2rZkw7dSAPbNN2b9o1Bkar+ron/mJcEOOBgo/bmBEWE
         1mcQ==
X-Gm-Message-State: AB4q+uFayVXfwVzZQpRgFGNdzzfk2XACVk5RpE3LIMQaanpEjjR8FYB0
	HbzWZ3eXcYGYh5bTKUGjxx5pz07lSl1cuNy0L+vUJVi3eJbaTSOh4Ptb
X-Gm-Gg: AZFdTZcui2i1bK3KOckN43vJgH+NdCCizcqJFlWaERW5KRGM0Bnzi6jjwO/hJmOem2L
	kX8JV6jk6OiUpdveJUoxYy1nDDKwJ4TBbnAasVDNGSyHQYqTfMr5IjbkCoOC3xrsFi9kADwhGxB
	rjwKUl8vNg3iLKMRvHFUI48E3XUevz3varL3assrNoQdg7VvTXbeiv8Esqeu8L4m6LcEvc0c6Lg
	gV4RwaGn+tpVlL/QETawgyHpu8JqVVf4I6utF7uvAIG1DUEj1njKEHrAvTvaGa52H09i9GH8LgI
	40pzRxNXSfF+5N33MtfVtBIpqsRW4l425zmwMFMUKCAg6IwlrPJRIG0FOXr+T/LIX31Tf8z40rt
	u2b9YZd6Zi2xmq2Xo2+nZqfayXgCGX3wF5BLuUdLlgSiNNkve/MVUImCNNoTTYa+dgg5irO+hZ2
	9LcpiMS5YcW67DjUOZx+yngC14QFqKc6AqQ2XTdjyWOHKRHqzHFzEIMXhXNOOmV+YxPpmLns+CO
	4Ngnkrgtd01YmY41/ZBM4N5j6/6G0uYBpZibY2YPMfe28gPEAhJ1fQP5Xj2I3oCgyteRpy8RgoY
	tDJG7PbD3JSxKYObRx9z0KZPmNdLGuTmk9EG1ka6za1TyaEuooG0OLNBZXkJQCpbHAGzBDsZNHP
	94f+vRjMRdI3vSeM=
X-Received: by 2002:a05:7023:a4b:20b0:1bc:fe0f:9699 with SMTP id a92af1059eb24-1c9b98bd903mr14148811c88.23.1798332198382;
        Sat, 26 Dec 2026 16:43:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm73661109c88.0.2026.12.26.16.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:43:17 -0800 (PST)
Date: Sat, 26 Dec 2026 16:43:16 -0800
Message-ID: <299bc05c5d95f0e8f18283ed43072af6@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] Input: joystick: use scnprintf() for the device physical paths
In-Reply-To: <20261127034904.288-1-chenaibing@cmss.chinamobile.com>
References: <20261127034904.288-1-chenaibing@cmss.chinamobile.com>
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

Hi Aibing,

On Fri, Nov 27, 2026 at 11:49:03AM +0800, Aibing Chen wrote:
> The joystick drivers compose the physical path of their input devices as
> "%s/input%d" (or "%s/input0") from gameport->phys, which is a 32 byte
> string, into buffers of the same size.  The composed string can reach 39
> bytes, so it does not fit: the path is informational and truncating it is
> acceptable, but the call sites do not say so.
>
> Because -Wformat-truncation is enabled for W=1 builds and COMPILE_TEST
> configurations turn the warning into an error through CONFIG_WERROR,
> these files do not build today, for example:
>
>   drivers/input/joystick/a3d.c:287:51: error: '/input0' directive output
>     may be truncated writing 7 bytes into a region of size between 1 and
>     32 [-Werror=format-truncation=]
>
> Use scnprintf(), the helper that expresses a bounded, truncation tolerant
> write, so that the files build warning free and the intent is visible at
> the call sites.
>
> No functional change.
>
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>

I folded patch 2/2 into this one, added stinger.c, and adjusted the
commit description to mention serio->phys. Applied to my next branch,
please take a look and let me know if I messed up.

Thanks.

-- 
Dmitry
