Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251990;
	b=He1WbgyhPNI8WdUpJyHSoll7friwbBVAU98vf65AJems8A2SJ6dD7Jebo4nYIvnNQQoF
	 Oeu2MC9PKqtSPwcy4G6EUYyHucGMyp4liq3FgoxcPdAnrvdTkDda6pLotdSBHjYcH2jfG
	 +WMRSnImkjgIcvTuThlg4x2OwVmAWsYEdu0nZFOigXMVpoNmyIedxW/+HIeIOncBHYn4x
	 s4VR03CEj8yvWSKwZ8h8qsa1jRH/xEJVcwnIzdi80jisHBqZzONqWF1mThkjFW5avLG5q
	 Y5A5FpaGUJgIcko57EVdVTi+lMF9MPYF4guTI6/CEt42dCPDIxfkqbJNb/+UUqtRSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
	b=wDu7fOUw5q/KL9wgzSchAVfN2uTFYewCioXYwjx426JPyIorhxH9/wzMhF3B6yOquLtO
	 mhQvBv8ahYyixlOvIbFZeLz9y/tRPcXqr1ODQQpxWHjhfFAJWZLKuEC0rE8ZTYD+3k4/f
	 9YDXNgeKpFhvtFE4+gDYcF59Yea/ayR+hIHgdUHZBTGG+aSF7Ajrz1mGdVNLSPQAUToB2
	 Z6bIdJOoD+k8QZKNtois0ZriT82Nyn7eEGlT7hbGBi7nbGqTIEsBWcs76fYnPb4HfLp4A
	 EuHmCt+Un0ksZICF90TsGLigR4adpKbA1fmhxzgaiNcFQZIAet/oHY6redAH90U23CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw+7eTU0;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0CACD606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CACD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw+7eTU0
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso2009779eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251989; x=1798856789; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
        b=bw+7eTU0X3IotRWrItyZu3lORKDuyBoAbQjve7opkXjBVDnGiz28FOPMSjSgnV9TKu
         ytgoK0FGP33aRYwdijcZwGVZrBnp16MqBuHIWdCzRzJ/LooHallR3U6QH8uE/7C2Zv6B
         2apCF8CvrxpvXjatoE2qycZpLf1L5x3g2eUg352YeVMMYcak85AWq1KNOQuqPOy77uyn
         v6Kb5i5CU/5kM9SoQAAQoEhNogE4Hx1Ym7QVstuI0SlEr1PD1fss25fJkMtTRbSlNrIf
         M9EhqD+/um5YArA/1QLMahA4YfVbgdye0sZgQonCTIFfIgQ/tnAVI0ZlHw2+uRbplc8P
         8PWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251989; x=1798856789;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
        b=0o951vUTlhEL9tj2/MDD8F+5tPhAPo9ox/r6ubMtwfQ33u93IbAWrf6VXDAhiiENbC
         gvLd4DhJeLpWD8tFQZRqNDPka2mQrOns4y9AFYI4eeRIS3TRspUgGU61ry8M6H6L5VuY
         A2h/2prAkZAMcbsvXwLYtYuNQlFDK/kS/uPZo/4O7nC8mCFTZ0WAA7wt+0ulhgPT7Nyg
         WHbawuyQc6L0l7GVvIAbEOEsyDMhWWASPiUT7+XvtYeZiHYvsx26AShj1SJCpb1cqzWt
         cYajb6uL8qbZYzfYjNJUuMtYGE91DfE9tqGmY/z8s8JEf7kMdNMVoJAX1eERpNXskaT1
         Z/7g==
X-Forwarded-Encrypted: i=1; AL+hErEVcgd4A86iClL+XiG7am5aUOWkAtiAQc+P8aBTNGNLhPELSpu232RzfgVTh5wz4w6aRdqikV5JlSxscg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjenSO/6uNcz7dicRa28XAclMcCSPuVZVHB8kHyAw0FviWSYuA
	9zlVGRdOmioZ5qw+iGnsd86wRswNhpawJz+kTKPxQ6IN3IJybZUJxWFE
X-Gm-Gg: AZFdTZeQDWnM36VfZ4PVrW9MHlWnsOpeP9lhuhakFpoDZTevqHjFxqvcyJp4CcK9O69
	ioHiWqaJ8gK07Nm+bovCqxZ1JaSVvo4tlNWrma/IcHkFfi5HWl6cIaSp2+YP3JvvfWK1ZwvmDzQ
	sjSg+dVdem9vQrU1MuuUo87mGGAnvTfjRN1iUvhAX9Zk1lq0KcIe97ltbLAun5r/Iucf4hd9uXy
	26zl3OU8Xum9tll8BpR02mUw6WeNdHE6GWt8MLN5z5M5Dnp1e7Fji6ebQ6wvH5yHrcH1wDsn8WO
	5aC08Z5ej1Obq8cYwV09WMcgkxqDp0aEJHFzAM+dxa9ZspwNNpYi8ti0JWs/0btuf5wSPDfhitS
	2z7+mb0+tQg5bYqeA6a4Ks49b8taTyPbcrKhiGsNgP6Vpozh3zW8IaRDkBo4TNBXkr1rNAjw+vm
	vjgtDglnkc5RKGtJCrw/tzjnS2HsHhtlPw/G6wE8NXRQfaRbETy8YcsAn5xM5iHc3nnJM/pRb91
	OQnk94R/7hgdZQmPHun2cWN0pp7qXT9LscCkaPnhZ9oVuYXNy/fE26QrVOMMJLEK4ifK6LXH6gb
	M12KBiQD/2oWpcaLvNT5JIlHfcavr+3RHrrGyHpl7afo+51Hcy2n+0+sq2a2Jz0AAR6Y7yvP+jE
	/r/WLWWlIeA/5PM+BYl76aquuOHxWUxYu80Q=
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr20497752eec.27.1798251989025;
        Fri, 25 Dec 2026 18:26:29 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm19817085eec.2.2026.12.25.18.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:26:28 -0800 (PST)
Date: Fri, 25 Dec 2026 18:26:27 -0800
Message-ID: <2a493ecb28f462f4d8e7e9bb2e0ca192@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: input: touchscreen: hynitron,cst816x: axes and panel
In-Reply-To: <614a8ac3f9e568d6ccf4787f48b894ba8ce4b584.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <614a8ac3f9e568d6ccf4787f48b894ba8ce4b584.1791233147.git.daniel@makrotopia.org>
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

Hi Daniel,

On Mon, Oct 05, 2026 at 10:11:10PM +0100, Daniel Golle wrote:
> The chip hands out coordinates in its own frame and knows nothing of
> the panel it is glued to, so how it is oriented against that panel,
> which coordinate range the assembly reports and how noisy it is are
> properties of the board. Reference touchscreen.yaml and let its
> properties through, among them the 'panel' phandle naming the panel a
> controller is mounted on, which asks for the two to be power sequenced
> together.
>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

This has been superseded by commit 79f177c3de04 ("dt-bindings: input:
touchscreen: hynitron,cst816x: Reference touchscreen.yaml"), which
already references touchscreen.yaml and switches to
unevaluatedProperties.

Thanks.

-- 
Dmitry
