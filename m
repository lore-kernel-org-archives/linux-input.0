Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143895;
	b=Co/nKrnZRMn19Ui9n/vw+oDIF0sYAymWaIgd8/Iax3q8OirPgvUtqIiW7TWXvn+oX1ek
	 OGIZ6KVhqdJYKFdwkWkcHMUGJh7Vd7GoIyGJl1JY/zVAnlcS2zV7npBHkynVbe/ErNtQ+
	 qh0IJUmyJMN5WkhcY/KfXM7sOb2UpB6//4UAGLobDDNDDPW9BTR1nSZY8ratfZL8c0wCh
	 b2C+8f7qARMWu/dsSG4yIcDASLW4kCk+9UwdbJNz5Xe4jLdZWGy71f+fen81V384Om3ng
	 vKNgC66nHBI/itCBSKDBTqhIcrAIOrakmnz64iesRyoGCy5dcBL6hP7g0Mgzdv+0VTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
	b=2tpdUCaWnotdaathI7V67p2VHjb370ebAWnYpkKI6xNGGt/pICAMVzYFVq61cAKolWoe
	 paccCScNfsLVhi9xdDIp/xP18OGK55PK48ORDq3turoIUko8lRTZoCOVJJvpoSi6lWbcZ
	 Sw+Z+zCpAVA0TF0+uhSG6DSdak90ND4GBULp6rNaIrsl7Sij0MAgbZ2B/NLkabXpYRse3
	 8s56To8rYs4dbkLtpDdwBPSWDpx7TUvvZ838jlJpHj0CgHpo99cy6NIaxZcD/EOKiock+
	 HitISPNMNQ2Iqbl6riv1qFQeRiNPf0Vu0synuPQQ4Az+2Q09nk9NnznKdGYkNVnkngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xokE1ZBv;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135D1606A329
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xokE1ZBv
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so3454837eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143894; x=1797748694; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
        b=xokE1ZBvcJLcqnPiR30sBvxNhoN9H8Tzf9vnkZpR23HNswaZoyGOUZp5++grZwHpT3
         Un7/VFvvbi9KzcP2Oto7pXCDP6TgPu8pi5utqRMsJMnSsjx17Dv9EqjML94jeme0NOfc
         0xxzy4XLAGmxj/j1w7BTAaqfVsc/wN0usyhXAm2jq5TlfmPYYAxe2A1UcO5gxWer2JeQ
         t7NkZySPmCEXWnal2lcI1hr5TYJk4T2psvBNsTwY8+bg8TCDgEkzIlv6fO85TIiHdC3p
         QfJHxsSqZyaRWQn88bBSsvYuKjhoDWeDcPoDV/Ap3dUpf05caWokTd6PXxgr47c6Gu9X
         9voQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143894; x=1797748694;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
        b=HwVu83e92YyjGNvbWymU5ZI/oxh1SLTJKj7aCt6j5b5YeLuCIHNYJOYOU8imXOQBiX
         b6TIntSAfu/+OKybjgeaAiiVT+T9ry3BHg8Fnn7QwCRQ8DiH05TydR9McR9Pka9EXA4d
         Kl3eh9PWBzzOF/+iJB1Hpp7K5Qntwt+iuXEAXgkdjqtzXOJOFPBGeV0p/EhWQshA/0jm
         3BMwGz23ZF2/B30RMhf1YwJSdCFWqeU1l8tFXrtOt73H0FPVo7kjr6KwWPt9aU/FFPEq
         hTEUfl+iJO6Z7KrB2zupa76/X/CWPuo5azyazC1QXngaJ7dVN0D4/qAswCJYGKsulurC
         /6ZQ==
X-Forwarded-Encrypted: i=1; AL+hErF3/iarhgVOUsh6NU75H4uwapcPXo05mcmhSAtrBAV3AXZKtkIy1J/JvM51/oieDrbvmbUllYpbJR+YwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF118yrhG3X5c9FAsKSXd0ZJRqUy2sDstX0sswE++buidQSEscD
	gF41jv7QdkCWtg68LIPhFcluFpz2XetUnq/WA/TkPPwTlI1tP2wnjdZb
X-Gm-Gg: AZFdTZdfRmCKQO5VBMc8k757BfgA5cWr3D+ImJhZ8txNRR/hkbm9O14sOIb9IPLojix
	YAuNO376Fwn60D81mbT8ueHeH8APXdFXjLbPlQ7Bq4y8RsnfYQMxP0nj5Z+7i8jqqmdBKAKsAGG
	EV6DRLvOQR2fdDyALQnOwupYSA3akxjb//Jh46GfTL6ggP3oTWG7eUTF8M3krT1rCS9dVV1nIpI
	SlBBzOfk8HgFDAdZe3ZQ4MWFlAge7zSwAvPoPo7CraqWh4m1xKtiOTFMIM5Q34zUXJV2aADoSFb
	Z292NEUdbmAlBUojjWJVObb7AAt9i9Rclb0LUpuYH5Tmi9g23yIRUy82sn1crbWDKnPxRicyPKr
	LnQua83Y9pqEvK9MtjhlbeXMQmb7ECh/NKmybhD4QOKZKS93slK3vaeCqRS6qy9Nf7BpgT7cwac
	xOSdpTkWYEmBL/3BFBV5Ays6RSvvOu/VI63keTajS756WfAgTItyiftXHdBAMtbx1c5nvGPTv8X
	ItM05xKIsHGxunMg9rhCVcyJjCjzhgC7mHeajv0DRuw/viHLBEvyrvo7RfiAWgyi2bu/xZqjone
	lzJRSv4fg+78TAqndzxtJVHuhbuBT+4Y21Bsp66nWgVtg3f2rqdhgepBGfQ4M98R3js41iU=
X-Received: by 2002:a05:7300:f694:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389fc9394b1mr3064920eec.14.1797143893971;
        Sat, 12 Dec 2026 22:38:13 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm14527783eec.5.2026.12.12.22.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:38:13 -0800 (PST)
Date: Sat, 12 Dec 2026 22:38:10 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hossein Naghdbishi <hossein@naghdbishi.com>
Cc: Linus Walleij <linusw@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	Alistair Francis <alistair@alistair23.me>, =?utf-8?Q?Myl=C3=A8ne?= Josserand <mylene.josserand@bootlin.com>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] Input: cyttsp5 - use devm_regulator_bulk_get_enable()
Message-ID: <ax49TsM1zfyOhCz7@google.com>
References: <20261209220605.24283-1-hossein@naghdbishi.com>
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
In-Reply-To: <20261209220605.24283-1-hossein@naghdbishi.com>

On Wed, Dec 09, 2026 at 11:06:05PM +0100, Hossein Naghdbishi wrote:
> cyttsp5_probe() registers cyttsp5_cleanup() with devm_add_action_or_reset()
> before calling regulator_bulk_enable(). This causes unbalanced regulator
> disables on two error paths:
> 
> 1. If devm_add_action_or_reset() fails (e.g. -ENOMEM), the _or_reset
>    helper invokes cyttsp5_cleanup() immediately even though the supplies
>    were never enabled.
> 2. If regulator_bulk_enable() fails, the regulator core unwinds any
>    partially enabled supplies before returning an error, and devres
>    teardown then invokes cyttsp5_cleanup() a second time.
> 
> Since ts->supplies is only used during probe and cleanup, switch to
> devm_regulator_bulk_get_enable() and drop cyttsp5_cleanup() and
> ts->supplies. The helper enables the supplies before registering its
> devm disable action and unwinds partial enables on failure.
> 
> Compile-tested for arm64 (W=1); error paths verified by code inspection.
> This issue was initially spotted and the commit message drafted with AI
> assistance; the fix, kernel call paths, and build were verified manually.
> 
> Fixes: 5b0c03e24a06 ("Input: Add driver for Cypress Generation 5 touchscreen")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hossein Naghdbishi <hossein@naghdbishi.com>

Applied, thank you.

-- 
Dmitry
