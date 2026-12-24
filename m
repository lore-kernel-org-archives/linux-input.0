Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090017;
	b=nlsYRYNOpnwffo7J2oZOBQytE5tpHvZ1GfJikNgne+befJHyVbDizsCAa9hpvCMTDszB
	 9ee2FzxSHuXXFG4VV0JrIdqr0H++LGOWEyZAI2YTtQUZ6ivNFFc2moT6QDI82pstFrIop
	 0EsxG9EDkprTMIGIL4+QUeoXQZSjMCfcgqh12Z4StNeECnNS3EkQ1DUp3fVFDifBEMIwk
	 OpjO0EYpQCpoj7H9Iw+kD6IioFnLeyj2YOETW+L2mhncSxzAr8TxmXBkkNrvylxw8eEqZ
	 qhnHlRIGTLFUx5o03GmT0EzHI+Svo3T1uq/9UGmirBk5Qgq60sLAVOYtE6PcSqxkFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
	b=sESsG2p86t2Y3Jdth7R0a83KwT+XdQvB7pro6m8RhlpV8aeUOL6oMHmNfbU3gm/fEasS
	 5BBrkgi8t7QVNTHiPzH+whaidIGTA5zIrE9+hwTpFOyfhF5HgDdqcRZ2tqnzreOUcy88y
	 gMt+1AvMt3CtACDUC8WkoFbUHPjBktZ6V0J6k4ApDlrd9wvgdqCtOk54B4nACrOrGv5Be
	 AuschFKded7VG0g4Be81MBRPFooEBD5eG8yp1RuAScQNDVQUMhZMlnadyZVfa3vWcREDL
	 +NAWAdYZ9AGweBT8oNjVuBodXgofrcu4elYWd3g3+USO32YHcAKjiDHtyIsjvWOiLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2XHBtXj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDDF606A337
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 05:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDDF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2XHBtXj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso4172087eec.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 21:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090016; x=1798694816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
        b=R2XHBtXj5QAKGFa5mp8gaC15w6Nhp8AXixK8jrPeZOfnaBQ+24v2m85Q3QVvTKLmEJ
         BdtQsuaFT1nEk3VOl/mJDXj8v6pMCN3gvbZx89c5z2ySRZXsCP2GUn0kWvNghalGsnPG
         ilaEIcHDs3gP2y2Bh0fWNUqbweoqpV2sveM1ifrQ3LE/lBjI6rWIXy9B0QpijpRTJCze
         gUSufFH8bWbzragg24BInrk2vPJAOHInWmr6qgL+NTblPa3OBDOF3uuvIJuEx59WtE8o
         Z8Kg/2ABdjSwmjGC3l0AM+L/VOGjxD952nKLN1L2TXSAwsFtloe14EnbJAJvfHcw1K51
         CaoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090016; x=1798694816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
        b=TixjjeS0qanPdYlTOhCt+LpLKfCNpIDALY+4H7hEk5dsdfQ4NrZ2gEPm6W+ZtJpiEV
         kZXjLw4WRo6NJnvNnAfZ4JnP1iIQShV49V9ZjndiEpyxjhFEeTnOGVEuse7qTHBrcpit
         uVxJpMOf1PtteC2x8JuxXIXn4BObmwxQnjeDBGQZ0uxe08ZBIIyl49IZhkcCJcgg6Db7
         rr3kbUDojm4vkfIF+6WecUT6qNSm/t8LJGnzXqwMYQjXPqJj9fRBxU2rUTa6h/7YU/Iy
         Q9/9Cr17QGJdiid8lx1vlxwZQoJymSgSH0rRTinASybHKqFSDnuYhuGYGwaWVztQ3iZv
         35LA==
X-Gm-Message-State: AB4q+uEsM/jpJPqDHcKGnvCccz2ik+8fCp6NRuoY7yfW5UC/cZwr/T5Q
	/iW2pOea34H9rFTTLZeXkgNlPC4+uXvA/2P9mnlnffyWTwBOfDMVI94X
X-Gm-Gg: AZFdTZeT51h1pfCKF8H42K1/HheLGwg2PS5nRlQI+rKZ0PNNYc3aMmBn2wE+h1fvw+w
	DskYLN8DyieDr5QuOMaTxecvpGixW5okbloElvA0eC2XQQ+ItY470xxvD8oDqcAuRWF9Bpsbeah
	cHKmMDIsS3JtAoAnRMhoU6JvAk9AziN7jYgAN2+0WWo2jhsWvVZQHrfQS86dUppC7vljHFuI4B2
	10rX75cxNS15AWWhVG+/A7ZKvVm4jHvQ2rjCMM33n5pThQhGfngSOty71+NfIh3F/w8OpCUyEZz
	fmqM1r54LzdAn/4J2hB1MoGqPauil8G8mFkGd43186NRmSBXJY1QFe+EvgvxQsM6x2T/Kr5O4B3
	7zURrpQewBa/ZiuetOBGgfNnklxqoTTiD1Tb97f3NgOrfehTYHWZ75pgy8pqFgW7yn5ul1Kz9bv
	dT2Yoy8ZJjK2C2Nd1cv+DLTgYBnYpe88OGKurzRPDvcuAD2N4wzAS8kn89caztGukp50sV1XpGR
	M9jamWZ+kbh+l6Fp4DkWwyop4NkNaQx88D3zRYK2E+U6hfyDLO6kwNxY9mxCVMvaUDKTcMrr6+9
	ckAnf85ybXohMv+6SLU43MXxAzBCMdwr9sMptbspt3cdXI9Y6fwrgeQaKLSFrVtOjKjlbgx96HZ
	ibX28iEjokeyr+UA=
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr11679610eec.4.1798090016013;
        Wed, 23 Dec 2026 21:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50310071eec.26.2026.12.23.21.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:26:55 -0800 (PST)
Date: Wed, 23 Dec 2026 21:26:53 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: linux-input@vger.kernel.org, hansg@kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator
 properties at probe
Message-ID: <ayys1-Mdc1o_huii@google.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>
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
In-Reply-To: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>

Hi Maurizio,

On Thu, Dec 24, 2026 at 03:23:39AM +0100, Maurizio Casciano wrote:
> YB1-X91F/L firmware enumerates both DRV2604 devices without mode,
> library or enable properties. Resolve the Cherryview GPIO provider
> for each actuator and use private properties only when firmware
> does not describe the mode.
> 
> Do this at client probe to cover late adapters and rebinding. Avoid
> modifying a live client or reprobe from the tablet driver. A missing
> GPIO provider cannot interfere with fuel gauge registration.
> 
> Sashiko identified the original registration and removal races.
> OpenAI Codex assisted with the code, tests and description.
> 
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
> This replaces the haptics portion of platform/x86 v4. The earlier
> approach needed to find and reprobe already enumerated devices.
> https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/
> 
> Both DRV2604 devices bound and registered input devices on a
> YB1-X91L running a local Linux 7.4 build. Both used the dummy
> vbat regulator. I did not test vibration or the X91F.

I would prefer not putting system level quirks in the driver and rather
contain them in the platform/board code.

Thanks.

-- 
Dmitry
