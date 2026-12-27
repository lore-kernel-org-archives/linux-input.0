Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798339377;
	b=cfOiVmTQ4OmFqWjd3CklFvBeS9NY+lQ2617dqRsYMc648RBp8M/Mn58jcJHKCleRv4vQ
	 IkL/gXR5shWk6+IVQ9jrjAnSS3rfAROauGYkulKbG9F6+Fmx2O+06H3Ley3TI6qfC1LCs
	 2XJc7VMuaumFz3uPJsLFZWB5bSVw1kmuezVBGcDY/fF5rt/SQxAnlevHYZyAWNKsshVra
	 fNzIBISjwF9bJqxPies98mxxsdRBnTnHR4HYrg7igv8Trs/cq6w75IwPDfr/ypZu1Dkd2
	 iFuqoJtWWeTm2P0541imc+U/eWEfjduJHuWh/U1SbyimO72PIYEoPmb1xdidU6ceATA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798339377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=5erAtG99aPVUtkCUA8+wSmm1Mb1Ih71X/ue+MkXpn48=;
	b=kSDwbljqc7TJpDcVjpIvNbfPGOGG/zPfVnwQaomz21cpmVwWRpbBmkKSvpZPy+CpBdfx
	 /T/bD1CqFK0OGztQQRb/Q+fo922bF+ru430nFWuGzzgzZBpyU427Gw6798VLeJNFguZNl
	 QKGQZe2lQqLJ+jRXySL5qEF9RRETj+4/U8T9f8MO8fKp7wTgjDtXde1yL75FF0hbpGhD6
	 efCm+lr0ApMXGAGro/KzrACuuXVy4jxhWomQxu/FEZR1aRhxArFnuGho9jdorQZXrI9dK
	 KpgbVeFU0SCDBQ/qWfinRZkwXs6K0Ui5jsloSJxSxycQj9aNwH4VWh2AetMyjxITN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2KoL58O;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9684C606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 02:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9684C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2KoL58O
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so6194198eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798339376; x=1798944176; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5erAtG99aPVUtkCUA8+wSmm1Mb1Ih71X/ue+MkXpn48=;
        b=j2KoL58Oviy4gdXlTzZnzVniuTTd9u0OXcrALr0im8S3fZh2JMtDjzaaawLOWNhH6h
         0uVu0D+Iw8eTwYiu0Uwy7YvgT0bc2UH0lWuIFjgmKT2ec+hZ9tsKTVALDVFk01ni8beY
         1b5LCT/wuIuH/xSxsPoyzER3dWD6ii8pz5oJMxhPtXAXUsV9mHdRdNzdFIKEzayKA2XA
         tEmbXNZeXnqL1q3URggaEpHhoflzSWuXnK554EoEPqcjxm3Q1ZyrtII25qduLz6RLuRb
         dsRkK3kes6nyHuX3m5dR+FsCZ5hSJvKFHb/jjCe830JGVxV//eJTFtEadvlBmUsVwyY5
         vNww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798339376; x=1798944176;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5erAtG99aPVUtkCUA8+wSmm1Mb1Ih71X/ue+MkXpn48=;
        b=XuA83HKi9X3RMhppH7sr7WWWfiX6XIemD9YC8JFwB5qsQ6GNimCBk2tc+0Bd1PfS2f
         Q86Gm85B0QDDzVJE/xBF7Qo2V8pLPLBiVAbi9H36N1fMxTTjAhIg9D26iPN3mDRYSBJN
         az1G+j84BjFT0ZmixdJsfT91sLdrczdgiFKt4dZxZ0YlG3spw/dNAkdpyBvyCDCNe/O4
         5dfn6yYZ9LKeIL3BaCgJsw6voury2aLQ4PPNZP/9lKmOBseIY6dPBoDGi9e4IWookpsY
         wbWgnemcKmG0MK40l5x5eJnMSg0w+gOtAE5CE+GSdbiJ3icacXra+ehhKLph23Eu+nWD
         kSXg==
X-Gm-Message-State: AB4q+uGdFpu0+Tx0h0jPSZc6XdB1xZdTvF6meM0VGekZMST09AwAhz3u
	HztsKMhqk9o28UNlqx0xQfzO+4diO5n7KHJFCmq/lTHmL5TxGgcSbPnwIxBa6w==
X-Gm-Gg: AZFdTZeJSTTLjzzPeeVwp5EbI8hj9zrd9qqY1/xDiOeKPma0ZPyAu6Ulyxh6tkD7Ho6
	bwCHhCHEdIlRDD4ccGgFucq51LQ1DfSzWKbek3mo/JBM3rzrDIvCgaaDLB0mzeM4kj7nYf2j6YA
	3Nhhp63us8Jl+7/v68dPft0qp9m+7KkGV8Ju8b5TUlvnci866KWxJQOio82foadMW6Avs6RFo+I
	1q8rDppAbcJWab+NA1XWUVzbGoDCX02XNzEOvxXR62BoSjWHOEfvCw+e6zWXc//AF/p063wNpQw
	cERAAU2vIMpXZNp8jZxH9vWvbs5WfEeNrlrxjDaenw7JjmvmXjaXzkD6PIirEpj8Q6MvX/ZoQtF
	0/qYCBi5aMqcFk9Th/5lYPmDdkhwRxg47Hynfy5+ZBOaGhGm67WmXpbbbpsDWGZnB/Vp3945mA+
	PUlU/+NyTPbkWcNGsJoNLUIPIcK2WVGb2behjVOJ9mPGJJcqLSStRFQFdNVFBkUikTDBM/VSn+Z
	vHUw3JxiYUfTWBQyYiFZ5FKEAFnVYEcYVMZB7DhLkHurSDEgoepvkIRoz2mq7Em6TSwQrVQWn5t
	KatBlhgvxPaZIPj8O9zMi8/1GjUUUck1og1DbAY+quy69zd4/PxlKrdd/ez1Lh7a1y3hWbYTZnk
	zDiby1MFBJ4csJF4=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr24323356eec.14.1798339375490;
        Sat, 26 Dec 2026 18:42:55 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm41101470eec.29.2026.12.26.18.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:42:54 -0800 (PST)
Date: Sat, 26 Dec 2026 18:42:54 -0800
Message-ID: <0827382ff57dd32e377441d31c322be5@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Christos Komis <ckkomis@gmail.com>
Cc: linux-input@vger.kernel.org,
	Alexander Gollings <levirootsmanuva2@gmail.com>,
	1971701189a@gmail.com,
	johncarlo.b.austria@gmail.com,
	doublej472@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
In-Reply-To: <20261226234013.11002-1-ckkomis@gmail.com>
References: <20261226234013.11002-1-ckkomis@gmail.com>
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

Hi Christos,

On Sun, Dec 27, 2026 at 12:40:13AM +0100, Christos Komis wrote:
> The GameSir T4 Kaleid and the 2.4 GHz receiver of the GameSir G7 Pro
> share the USB ID 3537:1004. The T4 Kaleid is an Xbox 360 type pad
> (interface ff/5d/01), while the receiver uses GIP (ff/47/d0). The table
> entry for this ID hard-codes XTYPE_XBOX360, so xpad drops the input
> reports of the receiver and sends it rumble commands in the Xbox 360
> format.
>
> Check the interface protocol in xpad_probe() and treat the receiver as
> an Xbox One pad. The T4 Kaleid is still handled by its table entry.
>
> Fixes: 854d2233de0a ("Input: xpad - add GameSir T4 Kaleid Controller support")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Christos Komis <ckkomis@gmail.com>

Alexander Gollings sent an earlier patch for this same collision:

https://lore.kernel.org/r/20261115135814.34031-1-levirootsmanuva2@gmail.com

I'd prefer going with his approach since it keeps the G7 Pro in
xpad_device[] and filters on the interface protocol in
xpad_device_match() instead of adding a hardcoded VID/PID check to
xpad_probe(), and it also sets MAP_SHARE_BUTTON.

Could you and Edward please give Alexander's patch a spin on your G7 Pro
receiver and T4 Kaleid and let us know if everything works?

Thanks.

-- 
Dmitry
