Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099478;
	b=A13Gcq1RRKiAVhofQ9Eh57hlinQHjfDbx9F9cjng2zHwzbIkIQAiAhV3zhQkYRmkcU4j
	 tEPKnjYT5sKsf2O0mUSD1ui6lYXZdrnwy5R1ybHAIg5vWWgd7vq3bI2FhVJVjWlxGb4qa
	 2qogAxxDFXYFzsRrUCBWPITcuHNDzsdRJq7qzKfkCtQjTO7iUPli6xi82KkBVLVhgVKLL
	 Qgt/Uoe7y7PzyM6hfijI4osVeD8EGMGthLA5KbMkdfqoC4WBNmGlGzYSdeDL5MIUwS+6A
	 ovXGuEYRv737GORtqS9ub91tKcT7xhuZJzcjq6bBgQ0jX5ZWPEDYdXEMcqs2jjslCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PA0+qQHFCCbZknYhwep4r5/729JpI08raoW7AfQfcOo=;
	b=zVj0oiQ8wlOMntfxHsl1IUcZiYjm+c/+CDdvu9Sg7pGy3LwjaEhPMzuFIRgYeyhgI1UW
	 W43mN0QTiyCYJ36PTb6eR6NkYMN4dBH+0Hj8sLK6MDsQlzmxZ5KZwXSzUmSu8lHE+cRvS
	 lN452Qu/DKT4fzNMfDBtqSZ1oCw9R1b9aiHWJb2R0LCTb9u8BqKB/3ogIQ2TqRsXV9jDt
	 rHNo+CFLcXim9ECl7Nl29Giyv7di2gHH9xzp0DKJTqU/zNO4KVFzPSNY8IYX1lCNuOg4e
	 Q7Gljbn2B4wF5RY+LT5ELFFTAfvuFQET9HXkXkj1jZVQ3NdqnumMyKTjrX4b2OsMfEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmxMQp9F;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7269606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 18:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7269606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmxMQp9F
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so871302a91.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099477; x=1797704277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PA0+qQHFCCbZknYhwep4r5/729JpI08raoW7AfQfcOo=;
        b=hmxMQp9FpZG3xKKCsVISPWpRvXGiY4EA3nHPOxIEg+sjtJFGJPR6Eg6TPzHOiZpSNX
         Ighl92FAEzj8juQdY4jwN6Teo8D23mn2Fcjj4YNM3fiXZ650eVR6GkcTx0SIyPr55BKR
         3CDV2O5hG8zujNSMf9GslEGHh/JekZ0XDrAZku1Xw6lvMzFFIX3e6kIvbF8FarJoFwo6
         a29IV+4uWhiA90fnaTZsVifySQS8psAcjoK4awhm4g7X3Dhy7egpwaEKZt+n/CjMZP4D
         ndUU7IiMVK3wVo2dqAlI/1zxjp+ExxJrnNcTZ/Pt35HlYwvMck/t7xhXsc4zsMo0s0bj
         Mifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099477; x=1797704277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PA0+qQHFCCbZknYhwep4r5/729JpI08raoW7AfQfcOo=;
        b=t5CNzqRx7ebtYH6V+dJEfE7+WALgHJOkC7JahSFVndjkEtf9gxf41wOnIhYbcxjFTy
         ROXh0IZne7fQIrHN2iE/VnzgzIyWjHzR/BbuA/7QWTHYLRPLeeoHSVLil9CJ4C97Sd1k
         im7l0rPb1mBcqYgn5YJ0kzRXR/lKnlJrFrWDH+0/DVXhG2YobYNaRkT54YV+SOOUVyjr
         hjqEj+OekzVMjxqyy8YDsy5DvIsmSSk0B5OdbAqMM/TLL//jR0STU5tLrakB70Q19eSe
         +UiCYBBi0OJl6aOisAzEezFLA1A6Upfr3tJMCQeFm9/LGDRhnsgTPfNXeS3Sw2vVbL92
         cExA==
X-Forwarded-Encrypted: i=1; AL+hErGawFe/49Ug0PgZFW1ehVjCAaMcd75zqxoUQmYJfI2nEzDZLsgZ7fRnR6lu/Ayh5SwXcqc3VW6JzDH0jQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfcz8wRGLn66tx1gFGqVx/Hq+8A3YKY6bcCys4UI8upWmbYU8n
	8z759ODpc+hRyKyYeRUrV0GldB0oyvcTFuFRTRn9EFhQ4oEVsxyRjGAW
X-Gm-Gg: AZFdTZcYilQa1B0rXJo+82C/btkhSSuJ6OIaUIFHeEXuKvB25wRPVBk1uYujY0sZwIa
	Zjgoz2dz7AODn7mRu9vY/G0bPqdDpVaPM2/eeqGBcSCU9CRqjv2lyoEf/9AO7mf+EmJC3go593U
	xmcG4c6sJh3/oKjBYmOS9N7MjlWFF42u61YwW/+WjHbqlYX93//bZOJYGuJJtWPW+zkM1IMtSWE
	rVsSQLht584s96MQKp18PIKAHMv9hVEmZ/S5Sp6fvhE4CoplwAKGZhb+uW2eQisdjfF2DFtdGM8
	7g1Ldq+CHRVYTG77SgNQv1ZoXo9c7Sp+enJcvvkp0OvDuCRIm+X80E/ZFlkPyuxhddPWSIPHq1h
	aBcQQ54RYOwVWbKm0Phte5gpMUU5SDXbJbVlMPjvJWaPcazrc495SBycBUM6WHPAe2xBy4Tmwjm
	K27AXpj6sGyaw9vtIZ5UZTcxxNQ8aUcoXtyN65XokmPLBeUnn/yO5gLsOYpB6vJrvPomB84cN/K
	Ez83eqnk06E7ITHULsowqvlmI3UM20s3fDUoj1j81FdnNdutTN0uRyoAqklXG3/S5RIjImgmDlb
	AdntKwisAnEX9Qw2bvenFV3lr6ahNwLjhF+mlJEhHIZ1475hdfAogBfU15mTgJmnbrZqNmBiY4w
	3UELVo/vIrdm7xg==
X-Received: by 2002:a17:90b:1dd1:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b8e06c60d1mr1598123a91.34.1797099477002;
        Sat, 12 Dec 2026 10:17:57 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61598sm6634545ad.6.2026.12.12.10.17.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 10:17:56 -0800 (PST)
Message-ID: <98bdc327-68a7-4e8f-9ab4-5f838e04a398@gmail.com>
Date: Sun, 13 Dec 2026 02:17:53 +0800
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
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
To: John Carlo Austria <johncarlo.b.austria@gmail.com>
Cc: Christos Komis <ckkomis@gmail.com>, linux-input@vger.kernel.org,
 Jonathan Frederick <doublej472@gmail.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
References: <20261209003950.23093-1-ckkomis@gmail.com>
 <9dad6bc2-d520-449b-a5cd-9b80004146f2@gmail.com>
 <20261212095059.29617-1-johncarlo.b.austria@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261212095059.29617-1-johncarlo.b.austria@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi John Carlo and Christos,

I've tested the December 9 patch on Arch Linux (7.3.7-arch1-1).

I can confirm the following USB interface descriptors:

GameSir T4 Kaleid (3537:1004, bcdDevice 1.46):
bInterfaceClass: 0xff
bInterfaceSubClass: 0x5d
bInterfaceProtocol: 0x01

GameSir G7 Pro (3537:1004, bcdDevice 1.57):
bInterfaceClass: 0xff
bInterfaceSubClass: 0x47
bInterfaceProtocol: 0xd0

With the default module parameters, all buttons, D-pad, analog
sticks and triggers work correctly on the T4 Kaleid with the
patched driver. Both strong and weak rumble effects also work
correctly when tested with fftest.

I can also confirm the mapping regression reported by John Carlo.
With sticks_to_null=1, both analog sticks stop reporting input
with the patched driver, while the other inputs remain functional.
With the same parameter on stock xpad, both analog sticks work
normally.

I have not tested the other two non-default mapping options.

Thanks,
Edward

